<?php

namespace App\Http\Controllers;

use App\Models\SenderId;
use App\Services\MNotifyClient;
use Illuminate\Http\Request;

class SenderIdController extends Controller
{
    public function index()
    {
        return view('sender-ids.index', ['senders' => SenderId::orderByDesc('is_default')->orderBy('name')->get()]);
    }

    public function store(Request $request, MNotifyClient $client)
    {
        $data = $request->validate([
            'name' => ['required', 'string', 'min:3', 'max:11', 'regex:/^[A-Za-z0-9 _\-]+$/', 'unique:sender_ids,name'],
            'purpose' => ['nullable', 'required_without:existing', 'string', 'max:255'],
            'existing' => ['nullable', 'boolean'],
        ], [
            'name.regex' => 'Sender IDs can only contain letters, numbers, spaces, dashes and underscores.',
            'name.max' => 'A sender ID can be at most 11 characters.',
            'purpose.required_without' => 'Say what the sender ID will be used for.',
        ]);

        if ($request->boolean('existing')) {
            // Already registered on mNotify: just check its status.
            $res = $client->senderStatus($data['name']);
            $sender = SenderId::create(['name' => $data['name'], 'purpose' => $data['purpose'] ?? null, 'status' => $res['status'] ?? 'pending', 'last_checked_at' => now()]);
            $this->flash($res['ok'] ? "{$sender->name} added ({$sender->status})." : "Added {$sender->name}, but its status could not be checked: {$res['error']}", $res['ok'] ? 'success' : 'warning');
        } else {
            $res = $client->registerSender($data['name'], $data['purpose']);
            if (!$res['ok']) {
                return back()->withInput()->withErrors(['name' => $res['error']]);
            }
            SenderId::create(['name' => $data['name'], 'purpose' => $data['purpose'], 'status' => 'pending']);
            $this->flash('Sender ID requested. mNotify usually approves within a working day. Use Refresh to check.');
        }

        $this->ensureDefault();

        return back();
    }

    public function refresh(SenderId $senderId, MNotifyClient $client)
    {
        $this->check($senderId, $client);
        $this->ensureDefault();

        return back();
    }

    public function refreshAll(MNotifyClient $client)
    {
        foreach (SenderId::where('status', '!=', 'approved')->get() as $sender) {
            $this->check($sender, $client);
        }
        $this->ensureDefault();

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

    public function makeDefault(SenderId $senderId)
    {
        if ($senderId->status !== 'approved') {
            $this->flash('Only an approved sender ID can be the default.', 'error');

            return back();
        }
        SenderId::query()->update(['is_default' => false]);
        $senderId->update(['is_default' => true]);
        $this->flash("{$senderId->name} is now the default sender ID.");

        return back();
    }

    public function destroy(SenderId $senderId)
    {
        $senderId->delete();
        $this->ensureDefault();
        $this->flash('Sender ID removed from this app (it is not deleted at mNotify).');

        return back();
    }

    private function ensureDefault(): void
    {
        if (!SenderId::where('is_default', true)->where('status', 'approved')->exists()) {
            SenderId::query()->update(['is_default' => false]);
            SenderId::approved()->orderBy('id')->first()?->update(['is_default' => true]);
        }
    }
}
