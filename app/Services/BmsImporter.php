<?php

namespace App\Services;

use App\Models\Campaign;
use App\Models\ContactGroup;
use App\Models\Message;
use App\Models\SenderId;
use App\Models\SmsTemplate;
use App\Models\User;
use App\Support\Phone;
use App\Support\Sms;
use Illuminate\Support\Carbon;
use Illuminate\Support\Str;

/**
 * Copies what lives on the master BMS/mNotify account into the owner's account here:
 * groups + contacts, message templates, sender IDs, and (optionally) the message history.
 * Everything is read-only against mNotify and safe to run again (matching rows are updated, not duplicated).
 */
class BmsImporter
{
    public function __construct(private MNotifyClient $client, private ContactImporter $contacts)
    {
    }

    /**
     * @param  array{contacts?: bool, templates?: bool, senders?: bool, history_days?: int, extra_senders?: string[]}  $what
     * @param  callable(string): void|null  $log
     * @return array<string,int|string>
     */
    public function run(User $owner, array $what, ?callable $log = null): array
    {
        set_time_limit(0);
        $log ??= fn () => null;
        $stats = [];

        if ($what['contacts'] ?? true) {
            $stats += $this->importContacts($owner, $log);
        }
        if ($what['templates'] ?? true) {
            $stats += $this->importTemplates($owner, $log);
        }

        $senderNames = collect($what['extra_senders'] ?? []);
        if (($what['history_days'] ?? 0) > 0) {
            [$hist, $seen] = $this->importHistory($owner, (int) $what['history_days'], $log);
            $stats += $hist;
            $senderNames = $senderNames->merge($seen);
        }
        if ($what['senders'] ?? true) {
            $stats += $this->importSenders($owner, $senderNames->filter()->unique()->values()->all(), $log);
        }

        return $stats;
    }

    private function importContacts(User $owner, callable $log): array
    {
        $groups = $this->client->groups();
        if ($groups === null) {
            throw new \RuntimeException('Could not read the group list from mNotify. Check the API key.');
        }
        $log('Found ' . count($groups) . ' groups on mNotify');

        $totals = ['groups' => 0, 'contacts_created' => 0, 'contacts_updated' => 0, 'contacts_skipped' => 0];
        foreach ($groups as $g) {
            $name = trim((string) ($g['group_name'] ?? ''));
            if ($name === '') {
                continue;
            }
            $group = ContactGroup::withoutGlobalScopes()->firstOrCreate(
                ['user_id' => $owner->id, 'name' => Str::limit($name, 100, '')],
                ['description' => 'Imported from mNotify']
            );
            $totals['groups']++;

            if ((int) ($g['total_contacts'] ?? 0) === 0) {
                continue;
            }
            $records = (function () use ($g) {
                foreach ($this->client->paginate('contact/group/' . $g['_id'], 'contacts_list') as $c) {
                    yield [
                        'phone' => $c['phone'] ?? null,
                        'name' => trim(($c['firstname'] ?? '') . ' ' . ($c['lastname'] ?? '')),
                        'email' => $c['email'] ?? null,
                        'custom1' => $c['title'] ?? null,
                        'custom2' => $c['date_of_birth'] ?? $c['dob'] ?? null,
                    ];
                }
            })();
            $s = $this->contacts->import($records, [$group->id], 'bms', $owner);
            $totals['contacts_created'] += $s['created'];
            $totals['contacts_updated'] += $s['updated'];
            $totals['contacts_skipped'] += $s['invalid'];
            $log("  {$name}: {$s['created']} new, {$s['updated']} updated" . ($s['invalid'] ? ", {$s['invalid']} skipped" : ''));
        }

        return $totals;
    }

    private function importTemplates(User $owner, callable $log): array
    {
        $templates = $this->client->templates();
        if ($templates === null) {
            throw new \RuntimeException('Could not read the templates from mNotify.');
        }
        $n = 0;
        foreach ($templates as $t) {
            $title = trim((string) ($t['title'] ?? ''));
            $body = trim((string) ($t['content'] ?? $t['body'] ?? ''));
            if ($title === '' || $body === '') {
                continue;
            }
            $tpl = SmsTemplate::withoutGlobalScopes()->firstOrCreate(['user_id' => $owner->id, 'title' => Str::limit($title, 120, '')], ['body' => $body]);
            $n += $tpl->wasRecentlyCreated ? 1 : 0;
        }
        $log("Templates: {$n} new of " . count($templates));

        return ['templates' => $n];
    }

    /**
     * mNotify has no "list sender IDs" call, so we check each name we know of: the ones seen in the
     * message history plus any the admin typed in.
     */
    private function importSenders(User $owner, array $names, callable $log): array
    {
        $added = 0;
        $unknown = [];

        // The account's own list is the best source: every sender ID, with its real status, in one call.
        try {
            $r = app(SenderImporter::class)->import($owner);
            $added = $r['created'];
            $log("Sender IDs: {$r['created']} added, {$r['updated']} already here ({$r['listed']} on mNotify)");
        } catch (\RuntimeException) {
            // list not available: fall back to looking up the names we know about, one by one
        }

        foreach ($names as $name) {
            $name = trim($name);
            if ($name === '' || mb_strlen($name) > 11) {
                continue;
            }
            $res = $this->client->senderStatus($name);
            if (!$res['ok'] || $res['status'] === 'not_found') {
                $unknown[] = $name;
                continue;
            }
            $sender = SenderId::where('name', $name)->first();
            if (!$sender) {
                SenderId::create(['user_id' => $owner->id, 'name' => $name, 'status' => $res['status'], 'last_checked_at' => now()]);
                $added++;
            } else {
                $sender->update(['status' => $res['status'], 'last_checked_at' => now()]);
            }
        }
        if (!SenderId::where('user_id', $owner->id)->where('is_default', true)->exists()) {
            SenderId::where('user_id', $owner->id)->approved()->orderBy('id')->first()?->update(['is_default' => true]);
        }
        $log("Sender IDs: {$added} added" . ($unknown ? '; not found on mNotify: ' . implode(', ', $unknown) : ''));

        return ['senders' => $added];
    }

    /**
     * Past messages from the delivery report, grouped by mNotify campaign id into campaigns.
     * No credits are charged for these: they were sent before the import.
     *
     * @return array{0: array<string,int>, 1: string[]}  [stats, sender names seen]
     */
    private function importHistory(User $owner, int $days, callable $log): array
    {
        $to = now();
        $from = now()->subDays($days);
        $senders = [];
        $campaigns = 0;
        $messages = 0;

        // 15-day windows keep every request small.
        for ($start = $from->copy(); $start->lt($to); $start->addDays(15)) {
            $end = $start->copy()->addDays(15)->min($to);
            $byCampaign = [];
            foreach ($this->client->paginate('report', 'report', ['from' => $start->toDateString(), 'to' => $end->toDateString()], 1000) as $row) {
                $byCampaign[$row['campaign_id'] ?? 'unknown'][] = $row;
            }

            foreach ($byCampaign as $cid => $rows) {
                $cid = (string) $cid;

                // Drop rows already imported (a campaign can run across several windows, and runs can repeat).
                $known = Message::whereIn('external_id', collect($rows)->pluck('_id')->map(fn ($v) => (string) $v)->all())->pluck('external_id')->flip();
                $rows = array_values(array_filter($rows, fn ($r) => !isset($known[(string) ($r['_id'] ?? '')])));
                if (!$rows) {
                    continue;
                }

                $first = $rows[0];
                $sender = (string) ($first['sender'] ?? '');
                $sender !== '' && $senders[$sender] = true;

                $existingId = Message::where('provider_ref', Str::limit($cid, 250, ''))->value('campaign_id');
                $campaign = $existingId ? Campaign::withoutGlobalScopes()->find($existingId) : null;
                if (!$campaign) {
                    $when = Carbon::parse(collect($rows)->min('date_sent') ?? now());
                    $campaign = Campaign::withoutGlobalScopes()->create([
                        'user_id' => $owner->id, 'origin' => 'imported', 'type' => 'quick', 'status' => 'completed',
                        'name' => 'Imported ' . $when->format('d M Y H:i') . ($sender ? " - {$sender}" : ''),
                        'sender_id' => Str::limit($sender, 11, ''), 'message' => $first['message'] ?? null, 'is_test' => false,
                        'sent_at' => $when,
                    ]);
                    $campaign->forceFill(['created_at' => $when, 'updated_at' => $when])->saveQuietly();
                    $campaigns++;
                }

                foreach (array_chunk($rows, 500) as $chunk) {
                    Message::insert(array_map(function ($r) use ($campaign, $cid) {
                        $body = (string) ($r['message'] ?? '');
                        $at = $r['date_sent'] ?? null;

                        return [
                            'campaign_id' => $campaign->id,
                            'phone' => Phone::normalize($r['recipient'] ?? null) ?? Str::limit(preg_replace('/\D/', '', (string) ($r['recipient'] ?? '')), 20, ''),
                            'body' => $body,
                            'parts' => max(1, Sms::parts($body)),
                            'charged' => false,
                            'status' => $this->mapStatus((string) ($r['status'] ?? '')),
                            'provider_ref' => Str::limit($cid, 250, ''),
                            'external_id' => isset($r['_id']) ? Str::limit((string) $r['_id'], 40, '') : null,
                            'sent_at' => $at,
                            'created_at' => $at ?? now(),
                            'updated_at' => $at ?? now(),
                        ];
                    }, $chunk));
                }
                $campaign->refreshCounts();
                $messages += count($rows);
            }
            $log("History {$start->toDateString()} → {$end->toDateString()}: {$campaigns} campaigns so far");
        }

        return [['history_campaigns' => $campaigns, 'history_messages' => $messages], array_keys($senders)];
    }

    private function mapStatus(string $s): string
    {
        $s = strtoupper($s);

        return match (true) {
            str_contains($s, 'NOT') || str_contains($s, 'UNDELIV') || str_contains($s, 'FAIL') || str_contains($s, 'REJECT') || str_contains($s, 'EXPIRE') => 'failed',
            str_contains($s, 'DELIVER') => 'delivered',
            default => 'submitted',
        };
    }
}
