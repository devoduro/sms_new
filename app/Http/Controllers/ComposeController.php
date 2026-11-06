<?php

namespace App\Http\Controllers;

use App\Models\ContactGroup;
use App\Models\SenderId;
use App\Models\SmsTemplate;
use App\Services\InsufficientCredits;
use App\Services\SenderVerifier;
use Illuminate\Validation\Rule;
use App\Services\MNotifyClient;
use App\Services\SmsDispatcher;
use App\Support\Sms;
use Illuminate\Http\Request;
use Illuminate\Support\Carbon;

class ComposeController extends Controller
{
    public function create(Request $request)
    {
        return view('send.compose', [
            'groups' => ContactGroup::withCount(['contacts' => fn ($q) => $q->where('is_opted_out', false)])->orderBy('name')->get(),
            'senders' => SenderId::approved()->visibleTo(auth()->user())->orderByDesc('is_default')->orderBy('name')->get(),
            'templates' => SmsTemplate::orderBy('title')->get(),
            'preselectGroup' => (int) $request->query('group'),
            'preselectNumbers' => (string) $request->query('numbers', ''),
        ]);
    }

    /** JSON: who would receive this message, and what it would cost. */
    public function preview(Request $request, SmsDispatcher $dispatcher)
    {
        $data = $request->validate([
            'message' => ['nullable', 'string', 'max:5000'],
            'group_ids' => ['nullable', 'array'],
            'group_ids.*' => ['integer'],
            'numbers' => ['nullable', 'string', 'max:200000'],
        ]);

        $res = $dispatcher->resolveRecipients($data['message'] ?? '', $data['group_ids'] ?? [], [], $data['numbers'] ?? '');
        $rows = $res['rows'];
        $credits = $rows->sum(fn ($r) => max(1, Sms::parts($r['body'])));

        return response()->json([
            'recipients' => $rows->count(),
            'credits' => $credits,
            'invalid' => array_slice($res['invalid'], 0, 10),
            'invalid_count' => count($res['invalid']),
            'opted_out' => $res['opted_out'],
            'duplicates' => $res['duplicates'],
            'sample' => $rows->first()['body'] ?? null,
        ]);
    }

    public function store(Request $request, SmsDispatcher $dispatcher, MNotifyClient $client, SenderVerifier $verifier)
    {
        $data = $request->validate([
            'name' => ['nullable', 'string', 'max:120'],
            'message' => ['required', 'string', 'max:5000'],
            'sender_id' => ['required', 'string'],
            'group_ids' => ['nullable', 'array'],
            'group_ids.*' => ['integer', Rule::exists('contact_groups', 'id')->where('user_id', auth()->id())],
            'numbers' => ['nullable', 'string', 'max:200000'],
            'schedule' => ['nullable', 'boolean'],
            'scheduled_at' => ['nullable', 'required_if:schedule,1', 'date'],
        ]);

        if (Sms::parts($data['message']) > Sms::MAX_PARTS) {
            return back()->withInput()->withErrors(['message' => 'That message is too long (over ' . Sms::MAX_PARTS . ' SMS parts).']);
        }
        $sender = SenderId::approved()->visibleTo($request->user())->where('name', $data['sender_id'])->first();
        if (!$sender) {
            return back()->withInput()->withErrors(['sender_id' => 'Choose one of your approved sender IDs.']);
        }
        if ($problem = $verifier->problem($sender)) {
            return back()->withInput()->withErrors(['sender_id' => $problem]);
        }

        $scheduleAt = null;
        if ($request->boolean('schedule')) {
            $scheduleAt = Carbon::parse($data['scheduled_at']);
            if ($scheduleAt->lt(now()->addMinute())) {
                return back()->withInput()->withErrors(['scheduled_at' => 'Pick a time at least a minute from now.']);
            }
        }

        $res = $dispatcher->resolveRecipients($data['message'], $data['group_ids'] ?? [], [], $data['numbers'] ?? '');
        $rows = $res['rows']->filter(fn ($r) => $r['body'] !== '')->values();

        if ($rows->isEmpty()) {
            return back()->withInput()->withErrors(['numbers' => 'No valid recipients. Pick a group or enter phone numbers.']);
        }

        $credits = $rows->sum(fn ($r) => max(1, Sms::parts($r['body'])));
        if (!$scheduleAt && !$client->isSandbox()) {
            $bal = $client->balance();
            if ($bal['ok'] && $credits > ($bal['sms'] + $bal['bonus'])) {
                return back()->withInput()->withErrors(['message' => $request->user()->isAdmin()
                    ? "Your mNotify account only has " . ($bal['sms'] + $bal['bonus']) . " credits but this needs {$credits}."
                    : 'Sending is briefly unavailable. Please try again in a little while.']);
            }
        }

        try {
            $campaign = $dispatcher->createCampaign([
                'name' => ($data['name'] ?? null) ?: 'Quick SMS ' . now()->format('d M, H:i'),
                'type' => 'quick',
                'sender_id' => $data['sender_id'],
                'message' => $data['message'],
            ], $rows, $scheduleAt);
        } catch (InsufficientCredits $e) {
            return back()->withInput()->withErrors(['message' => $e->getMessage() . ' Buy more credits and try again.']);
        }

        if ($scheduleAt) {
            $this->flash("Scheduled for {$scheduleAt->format('d M Y, H:i')} to {$rows->count()} recipient(s).");

            return redirect()->route('campaigns.show', $campaign);
        }

        $dispatcher->dispatch($campaign);
        $campaign->refresh();

        $note = $client->isSandbox() ? ' (sandbox: nothing was actually sent)' : '';
        $this->flash(
            $campaign->status === 'failed'
                ? 'Sending failed: ' . ($campaign->error ?: 'unknown error')
                : "Sent to {$campaign->submitted_count} of {$campaign->total_recipients} recipient(s){$note}.",
            $campaign->status === 'completed' ? 'success' : ($campaign->status === 'failed' ? 'error' : 'warning')
        );

        return redirect()->route('campaigns.show', $campaign);
    }
}
