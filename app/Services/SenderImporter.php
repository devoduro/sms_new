<?php

namespace App\Services;

use App\Models\SenderId;
use App\Models\User;
use Illuminate\Support\Str;

/**
 * Copies the sender IDs registered on the master BMS/mNotify account into this app and links each one to
 * the customer it belongs to.
 *
 * mNotify itself has no idea who a sender ID "belongs" to (it is all one account), so ownership comes from a
 * list of claims, e.g. the old reseller platform's "user requested sender X" records: rows of name + phone.
 * A sender is linked only when the claims are unambiguous: exactly one approved claimant, and exactly one
 * customer here with that phone number. Everything else stays with the fallback owner and is reported.
 */
class SenderImporter
{
    public function __construct(private MNotifyClient $client)
    {
    }

    /**
     * @param  array<int, array{name: string, phone: string, status?: string}>  $claims
     * @return array<string,mixed>
     */
    public function import(User $fallbackOwner, array $claims = [], bool $dryRun = false): array
    {
        $list = $this->client->senderList();
        if ($list === null) {
            throw new \RuntimeException('Could not read the sender ID list from mNotify. Check the API key and try again.');
        }

        $claimsByName = $this->claimsByName($claims);
        $customersByPhone = $this->customersByPhone();

        $report = [
            'listed' => count($list), 'created' => 0, 'updated' => 0, 'otp_variants_skipped' => 0,
            'linked' => [], 'kept_with_owner' => [], 'dry_run' => $dryRun,
        ];

        $touchedUsers = [];
        foreach ($this->onePerName($list, $report) as $row) {
            $name = trim((string) ($row['sender_name'] ?? ''));
            if ($name === '' || mb_strlen($name) > 11) {
                continue;
            }
            $status = MNotifyClient::mapSenderStatus($row['status'] ?? null) ?? 'pending';
            [$target, $why] = $this->resolveOwner($name, $claimsByName, $customersByPhone);

            $existing = SenderId::whereRaw('lower(name) = ?', [Str::lower($name)])->first();

            if ($existing) {
                $changes = ['status' => $status, 'last_checked_at' => now()];
                if (!$existing->purpose && !empty($row['purpose'])) {
                    $changes['purpose'] = Str::limit((string) $row['purpose'], 255, '');
                }
                // Only a sender still sitting with the fallback owner can be moved to its customer: never take one
                // away from a customer it was already given to.
                $owner = $existing->user_id === $fallbackOwner->id && $target ? $target : null;
                if ($owner) {
                    $changes['user_id'] = $owner->id;
                    $changes['is_default'] = false;
                }
                if (!$dryRun) {
                    $existing->forceFill($changes)->save();
                }
                $report['updated']++;
                $final = $owner ?? User::find($existing->user_id);
            } else {
                $final = $target ?? $fallbackOwner;
                if (!$dryRun) {
                    SenderId::create([
                        'user_id' => $final->id, 'name' => $name, 'purpose' => $row['purpose'] ? Str::limit((string) $row['purpose'], 255, '') : null,
                        'status' => $status, 'last_checked_at' => now(),
                    ]);
                }
                $report['created']++;
            }

            $touchedUsers[$final?->id ?? 0] = true;
            if ($target && $final && $final->id === $target->id) {
                $report['linked'][] = ['name' => $name, 'user' => $target->name, 'email' => $target->email];
            } else {
                $report['kept_with_owner'][] = ['name' => $name, 'reason' => $why ?? 'no owner on record'];
            }
        }

        if (!$dryRun) {
            foreach (array_keys($touchedUsers) as $userId) {
                SenderId::ensureDefault($userId ?: null);
            }
        }

        return $report;
    }

    /**
     * One row per sender name: when mNotify lists the same name twice (a normal and an OTP variant) the plain,
     * approved one wins, because this app has no OTP senders.
     *
     * @return array<int, array<string,mixed>>
     */
    private function onePerName(array $list, array &$report): array
    {
        $best = [];
        foreach ($list as $row) {
            $key = Str::lower(trim((string) ($row['sender_name'] ?? '')));
            if ($key === '') {
                continue;
            }
            $rank = fn ($r) => [!empty($r['is_otp']) ? 1 : 0, MNotifyClient::mapSenderStatus($r['status'] ?? null) === 'approved' ? 0 : 1, (int) ($r['_id'] ?? 0)];
            if (!isset($best[$key])) {
                $best[$key] = $row;
            } else {
                $report['otp_variants_skipped']++;
                if ($rank($row) < $rank($best[$key])) {
                    $best[$key] = $row;
                }
            }
        }

        return array_values($best);
    }

    /** name (letters and digits only, lowercase) => distinct phone keys of the approved claimants */
    private function claimsByName(array $claims): array
    {
        $out = [];
        foreach ($claims as $c) {
            $status = Str::lower(trim((string) ($c['status'] ?? 'approved')));
            if ($status !== '' && $status !== 'approved') {
                continue; // a declined request is not ownership
            }
            $phone = $this->phoneKey($c['phone'] ?? '');
            if ($phone !== '') {
                $out[$this->nameKey($c['name'] ?? '')][$phone] = true;
            }
        }

        return $out;
    }

    /** @return array<string, User[]> last nine digits => customers with that number */
    private function customersByPhone(): array
    {
        $map = [];
        foreach (User::where('role', User::ROLE_USER)->whereNotNull('phone')->get() as $u) {
            $map[$this->phoneKey($u->phone)][] = $u;
        }

        return $map;
    }

    /** @return array{0: ?User, 1: ?string} the customer to link (or null) and why not */
    private function resolveOwner(string $name, array $claimsByName, array $customersByPhone): array
    {
        $claimants = array_keys($claimsByName[$this->nameKey($name)] ?? []);
        if (!$claimants) {
            return [null, 'no owner on record'];
        }
        if (count($claimants) > 1) {
            return [null, 'claimed by ' . count($claimants) . ' different accounts, so it was not guessed'];
        }
        $users = $customersByPhone[$claimants[0]] ?? [];
        if (count($users) === 0) {
            return [null, 'its owner (…' . substr($claimants[0], -4) . ') is not a customer here'];
        }
        if (count($users) > 1) {
            return [null, 'its owner’s phone number matches several customers'];
        }

        return [$users[0], null];
    }

    private function nameKey(string $name): string
    {
        return Str::lower(preg_replace('/[^A-Za-z0-9]/', '', $name));
    }

    private function phoneKey(?string $phone): string
    {
        $d = preg_replace('/\D/', '', (string) $phone);

        return strlen($d) >= 9 ? substr($d, -9) : $d;
    }
}
