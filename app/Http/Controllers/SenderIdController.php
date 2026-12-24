<?php

namespace App\Http\Controllers;

use App\Models\SenderId;
use App\Services\MNotifyClient;
use App\Services\SenderReviewNotifier;
use App\Services\SenderVerifier;
use Illuminate\Http\Request;

class SenderIdController extends Controller
{
    public function index(Request $request)
    {
        $user = $request->user();
        $senders = SenderId::with('owner')
            ->when(!$user->isAdmin(), fn ($q) => $q->visibleTo($user))
            ->orderByDesc('is_shared')->orderByDesc('is_default')->orderBy('name')->get();

        return view('sender-ids.index', [
            'senders' => $senders,
            'isAdmin' => $user->isAdmin(),
            'toReview' => $user->isAdmin() ? $senders->where('review_status', 'pending')->values() : collect(),
            'alertPhone' => (bool) \App\Models\Setting::get('admin_alert_phone'),
        ]);
    }

    private function own(Request $request, SenderId $sender): SenderId
    {
        abort_unless($request->user()->isAdmin() || $sender->user_id === $request->user()->id, 404);

        return $sender;
    }

    public function store(Request $request, MNotifyClient $client, SenderVerifier $verifier, SenderReviewNotifier $notifier)
    {
        $user = $request->user();
        // "Already registered" is an owner-only shortcut; for everyone else it is simply ignored (a purpose is then required).
        if (!($user->isAdmin() && $request->boolean('existing'))) {
            $request->request->remove('existing'); // (a present-but-false flag would also switch off the purpose rule)
        }
        $data = $request->validate([
            'name' => ['required', 'string', 'min:3', 'max:11', 'regex:/^[A-Za-z0-9 _\-]+$/', 'unique:sender_ids,name'],
            'purpose' => ['nullable', 'required_without:existing', 'string', 'max:255'],
            'existing' => ['nullable', 'boolean'],
        ], [
            'name.regex' => 'Sender IDs can only contain letters, numbers, spaces, dashes and underscores.',
            'name.max' => 'A sender ID can be at most 11 characters.',
            'name.unique' => 'That sender ID is already taken. Please choose another.',
            'purpose.required_without' => 'Say what the sender ID will be used for.',
        ]);

        // Only the account owner can claim a name that is already registered on the master mNotify account.
        if ($request->boolean('existing') && $user->isAdmin()) {
            $probe = $client->senderStatus($data['name']);
            if ($probe['ok'] && $probe['status'] === 'not_found') {
                return back()->withInput()->withErrors(['name' => "mNotify has no sender ID called “{$data['name']}”. Untick “already registered” to request it."]);
            }
            $sender = SenderId::create(['user_id' => $user->id, 'name' => $data['name'], 'purpose' => $data['purpose'] ?? null, 'status' => $probe['status'] ?? 'pending', 'last_checked_at' => $probe['ok'] ? now() : null]);
            $this->flash($probe['ok'] ? "{$sender->name} added: {$sender->status_label} at mNotify." : "Added {$sender->name}, but its status could not be checked: {$probe['error']}", $probe['ok'] ? 'success' : 'warning');
        } else {
            $res = $client->registerSender($data['name'], $data['purpose'] ?? '');
            if (!$res['ok']) {
                return back()->withInput()->withErrors(['name' => $res['error']]);
            }
            // A customer's request waits for the owner's sign-off; the owner's own are trusted.
            $sender = SenderId::create(['user_id' => $user->id, 'name' => $data['name'], 'purpose' => $data['purpose'] ?? null, 'status' => 'pending', 'review_status' => $user->isAdmin() ? 'approved' : 'pending']);
            if (!$user->isAdmin()) {
                $notifier->notify($sender->setRelation('owner', $user));
            }
            if ($client->isSandbox()) {
                $this->flash('Sandbox: the request was simulated and nothing was sent to mNotify. Switch to Live to register for real.', 'warning');
            } else {
                $verifier->verify($sender, true); // registered a moment ago: pick up the real status right away
                $this->flash($user->isAdmin()
                    ? 'Sender ID requested. mNotify usually approves within a working day. Use “Verify with mNotify” to check.'
                    : 'Sender ID submitted. The administrator has been alerted and must approve it before you can send with it.');
            }
        }

        SenderId::ensureDefault($user->id);

        return back();
    }

    public function refresh(Request $request, SenderId $senderId, SenderVerifier $verifier)
    {
        $this->report($this->own($request, $senderId), $verifier->verify($senderId, true));

        return back();
    }

    /** Check all of the user's sender IDs (the owner: everyone's) with mNotify. */
    public function refreshAll(Request $request, SenderVerifier $verifier)
    {
        $user = $request->user();
        $senders = SenderId::query()->when(!$user->isAdmin(), fn ($q) => $q->where('user_id', $user->id))->get();

        $problems = [];
        $approved = 0;
        foreach ($senders as $sender) {
            $r = $verifier->verify($sender, true);
            $r['ok'] ? ($approved += $r['status'] === 'approved' ? 1 : 0) : ($problems[] = "{$sender->name}: {$r['error']}");
            if ($r['ok'] && $r['status'] !== 'approved') {
                $problems[] = "{$sender->name} is {$sender->fresh()->status_label}";
            }
        }
        $this->flash("Checked {$senders->count()} sender ID(s) with mNotify: {$approved} approved." . ($problems ? ' ' . implode('; ', array_slice($problems, 0, 3)) . '.' : ''), $problems ? 'warning' : 'success');

        return back();
    }

    private function report(SenderId $sender, array $r): void
    {
        if (!$r['ok']) {
            $this->flash("Could not check {$sender->name}: {$r['error']}", 'error');

            return;
        }
        $label = $sender->fresh()->status_label;
        $this->flash($r['status'] === 'approved' ? "{$sender->name} is approved and active at mNotify." : "{$sender->name}: {$label}.", $r['status'] === 'approved' ? 'success' : 'warning');
    }

    public function makeDefault(Request $request, SenderId $senderId)
    {
        $senderId = $this->own($request, $senderId);
        if ($senderId->status !== 'approved') {
            $this->flash('Only an approved sender ID can be the default.', 'error');

            return back();
        }
        SenderId::where('user_id', $senderId->user_id)->update(['is_default' => false]);
        $senderId->update(['is_default' => true]);
        $this->flash("{$senderId->name} is now the default sender ID.");

        return back();
    }

    /** Admin: let every user send with this sender ID (or stop sharing it). */
    public function share(SenderId $senderId)
    {
        abort_unless($senderId->status === 'approved', 422);
        $senderId->update(['is_shared' => !$senderId->is_shared]);
        $this->flash($senderId->is_shared ? "{$senderId->name} is now available to all users." : "{$senderId->name} is no longer shared.");

        return back();
    }

    /** Admin: sign off a customer's sender ID so they can send with it (once mNotify has approved it too). */
    public function approve(SenderId $senderId)
    {
        $senderId->update(['review_status' => 'approved', 'reviewed_at' => now(), 'review_note' => null]);
        SenderId::ensureDefault($senderId->user_id);
        $this->flash("{$senderId->name} approved.");

        return back();
    }

    /** Admin: turn a sender ID down (or take back an approval). It can no longer be used for sending. */
    public function decline(Request $request, SenderId $senderId)
    {
        $data = $request->validate(['note' => ['nullable', 'string', 'max:200']]);
        $senderId->update(['review_status' => 'declined', 'reviewed_at' => now(), 'review_note' => $data['note'] ?? null, 'is_default' => false, 'is_shared' => false]);
        SenderId::ensureDefault($senderId->user_id);
        $this->flash("{$senderId->name} declined.");

        return back();
    }

    public function destroy(Request $request, SenderId $senderId)
    {
        $senderId = $this->own($request, $senderId);
        $senderId->delete();
        SenderId::ensureDefault($senderId->user_id);
        $this->flash('Sender ID removed from this app (it is not deleted at mNotify).');

        return back();
    }
}
