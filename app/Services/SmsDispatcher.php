<?php

namespace App\Services;

use App\Models\Campaign;
use App\Models\Contact;
use App\Models\Message;
use App\Models\SenderId;
use App\Models\User;
use App\Support\Phone;
use App\Support\Sms;
use Illuminate\Support\Collection;
use Illuminate\Support\Facades\DB;
use Illuminate\Support\Str;

/**
 * Turns a list of recipients into a campaign and pushes it through mNotify.
 * Identical message texts are sent as one bulk request (up to 500 numbers each).
 */
class SmsDispatcher
{
    private const BATCH_SIZE = 500;

    public function __construct(private MNotifyClient $client, private Wallet $wallet, private SenderVerifier $senders)
    {
    }

    /**
     * Create the campaign and its message rows, taking the credits up front (the owner is never charged).
     *
     * @param  Collection<int, array{phone: string, name: ?string, body: string, contact_id: ?int}>  $rows
     * @throws InsufficientCredits
     */
    public function createCampaign(array $attrs, Collection $rows, ?\DateTimeInterface $scheduleAt = null): Campaign
    {
        $user = auth()->user() ?? User::find($attrs['user_id'] ?? null);
        $charge = $user && $this->wallet->charges($user);

        return DB::transaction(function () use ($attrs, $rows, $scheduleAt, $user, $charge) {
            $campaign = Campaign::create($attrs + [
                'status' => $scheduleAt ? 'scheduled' : 'draft',
                'scheduled_at' => $scheduleAt,
                'is_test' => $this->client->isSandbox(),
                'user_id' => $user?->id,
            ]);

            $total = 0;
            foreach ($rows->chunk(500) as $chunk) {
                Message::insert($chunk->map(function ($r) use ($campaign, $charge, &$total) {
                    $parts = max(1, Sms::parts($r['body']));
                    $total += $parts;

                    return [
                        'campaign_id' => $campaign->id,
                        'contact_id' => $r['contact_id'] ?? null,
                        'name' => $r['name'] ?? null,
                        'phone' => $r['phone'],
                        'body' => $r['body'],
                        'parts' => $parts,
                        'charged' => $charge,
                        'status' => 'pending',
                        'created_at' => now(),
                        'updated_at' => now(),
                    ];
                })->all());
            }

            if ($charge && $total > 0) {
                $this->wallet->debit($user, $total, 'send', "Campaign: {$campaign->name}", 'campaign:' . $campaign->id);
            }
            $campaign->refreshCounts();

            return $campaign;
        });
    }

    /**
     * Re-send failed messages: charges them again, then dispatches.
     *
     * @throws InsufficientCredits
     */
    public function retryFailed(Campaign $campaign): int
    {
        $user = User::find($campaign->user_id);
        $failed = $campaign->messages()->where('status', 'failed')->get();
        if ($failed->isEmpty()) {
            return 0;
        }

        DB::transaction(function () use ($campaign, $failed, $user) {
            $charge = $user && $this->wallet->charges($user);
            if ($charge) {
                $this->wallet->debit($user, (int) $failed->sum('parts'), 'send', "Retry: {$campaign->name}", 'campaign:' . $campaign->id);
            }
            $campaign->messages()->whereIn('id', $failed->pluck('id'))->update(['status' => 'pending', 'error' => null, 'charged' => $charge]);
        });
        $this->dispatch($campaign);

        return $failed->count();
    }

    /** Give back the credits of messages that never left (cancelled schedule). */
    public function refundPending(Campaign $campaign, string $reason): void
    {
        $this->refund($campaign, $campaign->messages()->where('status', 'pending')->where('charged', true)->get(), $reason);
    }

    private function refund(Campaign $campaign, Collection $messages, string $reason): void
    {
        $user = User::find($campaign->user_id);
        $credits = (int) $messages->sum('parts');
        if (!$user || $credits <= 0) {
            return;
        }
        $this->wallet->credit($user, $credits, 'refund', $reason . ": {$campaign->name}", 'campaign:' . $campaign->id);
        $campaign->messages()->whereIn('id', $messages->pluck('id'))->update(['charged' => false]);
    }

    public function dispatch(Campaign $campaign): Campaign
    {
        set_time_limit(0);

        $campaign->update(['status' => 'sending', 'is_test' => $this->client->isSandbox(), 'error' => null]);
        $pending = $campaign->messages()->where('status', 'pending')->get();

        // One batch per distinct message text.
        $batches = [];
        $owners = [];
        foreach ($pending->groupBy('body') as $body => $group) {
            foreach ($group->chunk(self::BATCH_SIZE) as $chunk) {
                $batches[] = ['recipients' => $chunk->pluck('phone')->all(), 'message' => (string) $body, 'sender' => (string) $campaign->sender_id];
                $owners[] = $chunk;
            }
        }

        // A sender ID can be withdrawn after a campaign was queued: check right before sending.
        $senderProblem = ($pending->isNotEmpty() && ($sender = SenderId::where('name', $campaign->sender_id)->first())) ? $this->senders->problem($sender) : null;
        if ($senderProblem) {
            $campaign->messages()->whereIn('id', $pending->pluck('id'))->update(['status' => 'failed', 'error' => $senderProblem]);
            $batches = [];
            $owners = [];
        }

        $results = $batches ? $this->client->sendBatches($batches) : [];

        foreach ($results as $i => $res) {
            foreach ($owners[$i] as $msg) {
                $accepted = $res['ok'] && ($res['accepted'] === null || in_array($msg->phone, $res['accepted'], true));
                $msg->update($accepted
                    ? ['status' => 'submitted', 'provider_ref' => $res['ref'], 'sent_at' => now(), 'error' => null]
                    : ['status' => 'failed', 'error' => $res['ok'] ? 'Rejected by mNotify (invalid number?)' : $res['error']]);
            }
        }

        // Messages mNotify refused never used credit: give them back.
        $this->refund($campaign, $campaign->messages()->whereIn('id', $pending->pluck('id'))->where('status', 'failed')->where('charged', true)->get(), 'Refund for unsent messages');

        $campaign->refreshCounts();
        $campaign->refresh();

        $firstError = $campaign->messages()->where('status', 'failed')->value('error');
        $campaign->update([
            'sent_at' => now(),
            'status' => match (true) {
                $campaign->failed_count === 0 => 'completed',
                $campaign->submitted_count === 0 => 'failed',
                default => 'partial',
            },
            'error' => $firstError ? Str::limit($firstError, 250) : null,
        ]);

        return $campaign;
    }

    /** Pull delivery results from mNotify into the message rows. */
    public function refreshDelivery(Campaign $campaign): ?string
    {
        $error = null;
        $refs = $campaign->messages()->whereIn('status', ['submitted'])->whereNotNull('provider_ref')->distinct()->pluck('provider_ref');

        foreach ($refs as $ref) {
            $phones = $campaign->messages()->where('provider_ref', $ref)->where('status', 'submitted')->pluck('phone')->all();
            $report = $this->client->deliveryReport($ref, $phones);
            if (!$report['ok']) {
                $error = $report['error'];
                continue;
            }
            foreach ($report['statuses'] as $phone => $status) {
                if ($status === 'pending') {
                    continue;
                }
                $campaign->messages()->where('provider_ref', $ref)->where('phone', $phone)->where('status', 'submitted')->update(
                    $status === 'delivered'
                        ? ['status' => 'delivered', 'delivered_at' => now()]
                        : ['status' => 'failed', 'error' => 'Not delivered (network report)']
                );
            }
        }
        $campaign->refreshCounts();

        return $error;
    }

    /** Send campaigns whose scheduled time has arrived. Returns how many were started. */
    public function runDue(): int
    {
        $due = Campaign::where('status', 'scheduled')->where('scheduled_at', '<=', now())->get();
        foreach ($due as $campaign) {
            $this->dispatch($campaign);
        }

        return $due->count();
    }

    /**
     * Resolve recipients: contacts from groups, individual contacts and pasted numbers, de-duplicated by phone.
     * $people are extra recipients with their own placeholders (the owner's portal customers); opt-outs in Contacts still apply.
     *
     * @param  array<int, array{phone: string, name: ?string, placeholders: array}>  $people
     * @return array{rows: Collection, invalid: string[], opted_out: int, duplicates: int}
     */
    public function resolveRecipients(string $template, array $groupIds, array $contactIds, string $numbers, array $people = []): array
    {
        $byPhone = collect();
        $optedOut = []; // phone => true, so one person reached two ways is counted once
        $duplicates = 0;
        $invalid = [];

        $blocked = $people ? Contact::where('is_opted_out', true)->pluck('phone')->flip() : collect();
        foreach ($people as $p) {
            if (!Phone::normalize($p['phone'])) {
                $invalid[] = $p['phone'];
            } elseif ($blocked->has($p['phone'])) {
                $optedOut[$p['phone']] = true;
            } elseif ($byPhone->has($p['phone'])) {
                $duplicates++;
            } else {
                $byPhone[$p['phone']] = ['phone' => $p['phone'], 'name' => $p['name'], 'contact_id' => null, 'body' => Sms::render($template, $p['placeholders'])];
            }
        }

        $contacts = Contact::query()
            ->where(function ($q) use ($groupIds, $contactIds) {
                if ($groupIds) {
                    $q->whereHas('groups', fn ($g) => $g->whereIn('contact_groups.id', $groupIds));
                }
                if ($contactIds) {
                    $q->orWhereIn('id', $contactIds);
                }
            })
            ->get();

        if ($groupIds || $contactIds) {
            foreach ($contacts as $c) {
                if ($c->is_opted_out) {
                    $optedOut[$c->phone] = true;
                    continue;
                }
                if ($byPhone->has($c->phone)) {
                    $duplicates++;
                    continue;
                }
                $byPhone[$c->phone] = [
                    'phone' => $c->phone, 'name' => $c->name, 'contact_id' => $c->id,
                    'body' => Sms::render($template, $c->placeholders()),
                ];
            }
        }

        foreach (preg_split('/[\s,;]+/', trim($numbers), -1, PREG_SPLIT_NO_EMPTY) as $raw) {
            $phone = Phone::normalize($raw);
            if (!$phone) {
                $invalid[] = $raw;
                continue;
            }
            if ($byPhone->has($phone)) {
                $duplicates++;
                continue;
            }
            $known = Contact::where('phone', $phone)->first();
            if ($known?->is_opted_out) {
                $optedOut[$phone] = true;
                continue;
            }
            $placeholders = $known ? $known->placeholders() : ['phone' => Phone::pretty($phone)];
            $byPhone[$phone] = [
                'phone' => $phone, 'name' => $known?->name, 'contact_id' => $known?->id,
                'body' => Sms::render($template, $placeholders),
            ];
        }

        return ['rows' => $byPhone->values(), 'invalid' => $invalid, 'opted_out' => count($optedOut), 'duplicates' => $duplicates];
    }
}
