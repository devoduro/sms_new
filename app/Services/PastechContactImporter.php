<?php

namespace App\Services;

use App\Models\Contact;
use App\Models\ContactGroup;
use App\Models\User;
use App\Support\Phone;
use Illuminate\Support\Facades\DB;
use Illuminate\Support\Str;

/**
 * Moves each customer's address book (groups and contacts) from the old Pastech platform into their own
 * account here.
 *
 * Input is one record per Pastech account, read from the platform while signed in as that customer:
 *   { pastech_id, name, email, phone,
 *     groups:   [ { name } ],
 *     contacts: [ { name, last_name?, email?, phone, dob?, group? } ] }
 *
 * - The customer is found here by the same rule the account import used: same phone number and the same
 *   email (or its plus-address variant when the email was shared). No match, no import: nothing is ever
 *   put into an account we can't identify with certainty.
 * - A phone number is one contact per account however many groups it was in on Pastech: it keeps every group.
 * - Numbers that can't be valid phone numbers are skipped and counted. Contacts already in the address book
 *   are updated (blank fields never erase anything), never duplicated, so running it again changes nothing.
 */
class PastechContactImporter
{
    public function __construct(private UserImporter $accounts, private ContactImporter $contacts)
    {
    }

    /** The local customer an old account belongs to, or null. */
    public function findCustomer(string $email, string $phone): ?User
    {
        $email = Str::lower(trim($email));
        $candidates = array_filter([$email, $this->accounts->variant($email, $phone)]);
        $digits = $this->accounts->digits($phone);
        if ($digits === '' || !$candidates) {
            return null;
        }

        foreach (User::where('role', User::ROLE_USER)->whereIn('email', $candidates)->get() as $user) {
            if ($this->accounts->digits($user->phone) === $digits) {
                return $user;
            }
        }

        return null;
    }

    /**
     * @param  array<string,mixed>  $account  one Pastech account (see the class comment)
     * @return array<string,mixed>
     */
    public function importAccount(array $account, bool $dryRun = false): array
    {
        $report = [
            'pastech_id' => $account['pastech_id'] ?? null, 'name' => $this->clean($account['name'] ?? ''), 'matched' => false, 'user' => null,
            'groups' => 0, 'new_groups' => 0, 'contacts_listed' => 0, 'contacts' => 0, 'created' => 0, 'updated' => 0, 'invalid' => 0, 'merged' => 0,
        ];

        $user = $this->findCustomer((string) ($account['email'] ?? ''), (string) ($account['phone'] ?? ''));
        if (!$user) {
            return $report;
        }
        $report['matched'] = true;
        $report['user'] = $user->email;

        // One entry per phone number, remembering every group it was in.
        $byPhone = [];
        $groupNames = [];
        foreach ((array) ($account['groups'] ?? []) as $g) {
            if ($n = $this->groupName($g['name'] ?? null)) {
                $groupNames[$n] = true;
            }
        }
        foreach ((array) ($account['contacts'] ?? []) as $c) {
            $report['contacts_listed']++;
            $phone = Phone::normalize($this->clean($c['phone'] ?? ''));
            if (!$phone) {
                $report['invalid']++;
                continue;
            }
            $group = $this->groupName($c['group'] ?? null);
            $group && ($groupNames[$group] = true);

            if (isset($byPhone[$phone])) {
                $report['merged']++;
            }
            $entry = $byPhone[$phone] ?? ['phone' => $phone, 'name' => '', 'email' => '', 'dob' => '', 'groups' => []];
            $entry['name'] = $entry['name'] ?: $this->fullName($c);
            $entry['email'] = $entry['email'] ?: $this->email($c['email'] ?? '');
            $entry['dob'] = $entry['dob'] ?: $this->dob($c['dob'] ?? '');
            $group && ($entry['groups'][$group] = true);
            $byPhone[$phone] = $entry;
        }

        $report['groups'] = count($groupNames);
        $report['contacts'] = count($byPhone);

        if ($dryRun) {
            $existingGroups = ContactGroup::withoutGlobalScopes()->where('user_id', $user->id)->whereIn('name', array_keys($groupNames))->pluck('name')->all();
            $report['new_groups'] = count($groupNames) - count($existingGroups);
            $have = [];
            foreach (array_chunk(array_keys($byPhone), 500) as $chunk) {
                $have = array_merge($have, Contact::withoutGlobalScopes()->where('user_id', $user->id)->whereIn('phone', $chunk)->pluck('phone')->all());
            }
            $report['updated'] = count($have);
            $report['created'] = count($byPhone) - count($have);

            return $report;
        }

        DB::transaction(function () use ($user, $groupNames, $byPhone, &$report) {
            $ids = [];
            foreach (array_keys($groupNames) as $name) {
                $group = ContactGroup::withoutGlobalScopes()->firstOrCreate(['user_id' => $user->id, 'name' => $name], ['description' => 'Imported from Pastech']);
                $ids[$name] = $group->id;
                $report['new_groups'] += $group->wasRecentlyCreated ? 1 : 0;
            }

            $records = array_map(fn ($e) => [
                'phone' => $e['phone'], 'name' => $e['name'], 'email' => $e['email'], 'custom2' => $e['dob'],
                'groups' => array_values(array_map(fn ($g) => $ids[$g], array_keys($e['groups']))),
            ], array_values($byPhone));

            $stats = $this->contacts->import($records, [], 'pastech', $user);
            $report['created'] = $stats['created'];
            $report['updated'] = $stats['updated'];
        });

        return $report;
    }

    private function clean(mixed $v): string
    {
        return trim(preg_replace('/\s+/', ' ', html_entity_decode(strip_tags((string) $v), ENT_QUOTES | ENT_HTML5)));
    }

    private function groupName(mixed $v): ?string
    {
        $n = Str::limit($this->clean($v), 100, '');

        return $n === '' || Str::lower($n) === 'null' ? null : $n;
    }

    private function fullName(array $c): string
    {
        $first = $this->clean($c['name'] ?? $c['first_name'] ?? '');
        $last = $this->clean($c['last_name'] ?? '');
        if ($last !== '' && !Str::contains(Str::lower($first), Str::lower($last))) {
            $first = trim("{$first} {$last}");
        }

        return $first;
    }

    private function email(mixed $v): string
    {
        $e = Str::lower($this->clean($v));

        return filter_var($e, FILTER_VALIDATE_EMAIL) ? $e : '';
    }

    private function dob(mixed $v): string
    {
        $d = $this->clean($v);

        return preg_match('/^\d{4}-\d{2}-\d{2}/', $d) && !str_starts_with($d, '0000') ? substr($d, 0, 10) : '';
    }
}
