<?php

namespace App\Http\Controllers;

use App\Models\SenderId;
use App\Services\MNotifyClient;
use Illuminate\Http\Request;

class SenderIdController extends Controller
{
    public function index(Request $request)
    {
        $user = $request->user();
        $senders = SenderId::with('owner')
            ->when(!$user->isAdmin(), fn ($q) => $q->visibleTo($user))
            ->orderByDesc('is_shared')->orderByDesc('is_default')->orderBy('name')->get();

        return view('sender-ids.index', ['senders' => $senders, 'isAdmin' => $user->isAdmin()]);
    }

    private function own(Request $request, SenderId $sender): SenderId
    {
        abort_unless($request->user()->isAdmin() || $sender->user_id === $request->user()->id, 404);

        return $sender;
    }

    public function store(Request $request, MNotifyClient $client)
    {
        $user = $request->user();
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
            $res = $client->senderStatus($data['name'], true);
            $sender = SenderId::create(['user_id' => $user->id, 'name' => $data['name'], 'purpose' => $data['purpose'] ?? null, 'status' => $res['status'] ?? 'pending', 'last_checked_at' => now()]);
            $this->flash($res['ok'] ? "{$sender->name} added ({$sender->status})." : "Added {$sender->name}, but its status could not be checked: {$res['error']}", $res['ok'] ? 'success' : 'warning');
        } else {
            $res = $client->registerSender($data['name'], $data['purpose'] ?? '');
            if (!$res['ok']) {
                return back()->withInput()->withErrors(['name' => $res['error']]);
            }
            SenderId::create(['user_id' => $user->id, 'name' => $data['name'], 'purpose' => $data['purpose'], 'status' => 'pending']);
            $this->flash('Sender ID requested. mNotify usually approves within a working day. Use Check status to see.');
        }

        $this->ensureDefault($user->id);

        return back();
    }

    public function refresh(Request $request, SenderId $senderId, MNotifyClient $client)
    {
        $this->check($this->own($request, $senderId), $client);
        $this->ensureDefault($senderId->user_id);

        return back();
    }

    public function refreshAll(Request $request, MNotifyClient $client)
    {
        $query = SenderId::where('status', '!=', 'approved');
        if (!$request->user()->isAdmin()) {
            $query->where('user_id', $request->user()->id);
        }
        foreach ($query->get() as $sender) {
            $this->check($sender, $client);
            $this->ensureDefault($sender->user_id);
        }

        return back();
    }

    private function check(SenderId $sender, MNotifyClient $client): void
    {
        $res = $client->senderStatus($sender->name);
        if ($res['ok']) {
            $sender->update(['status' => $res['status'], 'last_checked_at' => now()]);
            $this->flash("{$sender->name} is {$res['status']}.", $res['status'] === 'rejected' ? 'warning' : 'success');
        } else {
            $this->flash("Could not check {$sender->name}: {$res['error']}", 'error');
        }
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

    public function destroy(Request $request, SenderId $senderId)
    {
        $senderId = $this->own($request, $senderId);
        $senderId->delete();
        $this->ensureDefault($senderId->user_id);
        $this->flash('Sender ID removed from this app (it is not deleted at mNotify).');

        return back();
    }

    private function ensureDefault(?int $userId): void
    {
        if (!$userId || SenderId::where('user_id', $userId)->where('is_default', true)->where('status', 'approved')->exists()) {
            return;
        }
        SenderId::where('user_id', $userId)->update(['is_default' => false]);
        SenderId::where('user_id', $userId)->approved()->orderBy('id')->first()?->update(['is_default' => true]);
    }
}
