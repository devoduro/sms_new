<?php

namespace App\Services;

use App\Models\Contact;
use App\Models\User;
use App\Support\Phone;
use Illuminate\Support\Facades\DB;

/** Adds or updates a user's contacts (matched on phone number) and puts them in groups. */
class ContactImporter
{
    /**
     * @param  iterable<array{phone: ?string, name?: ?string, email?: ?string, custom1?: ?string, custom2?: ?string, groups?: int[]}>  $records
     *         Each record may carry its own `groups` (ids) in addition to $groupIds.
     * @param  User|null  $owner  whose address book to import into (default: the signed-in user)
     * @return array{created: int, updated: int, invalid: int, total: int}
     */
    public function import(iterable $records, array $groupIds = [], string $source = 'import', ?User $owner = null): array
    {
        $owner ??= auth()->user();
        $stats = ['created' => 0, 'updated' => 0, 'invalid' => 0, 'total' => 0];

        $buffer = [];
        foreach ($records as $rec) {
            $stats['total']++;
            $phone = Phone::normalize($rec['phone'] ?? null);
            if (!$phone) {
                $stats['invalid']++;
                continue;
            }
            // Last row wins when the same number appears twice in one file.
            $buffer[$phone] = ['phone' => $phone] + $rec;

            if (count($buffer) >= 500) {
                $this->flush($buffer, $groupIds, $source, $owner, $stats);
                $buffer = [];
            }
        }
        $this->flush($buffer, $groupIds, $source, $owner, $stats);

        return $stats;
    }

    private function flush(array $buffer, array $groupIds, string $source, User $owner, array &$stats): void
    {
        if (!$buffer) {
            return;
        }

        DB::transaction(function () use ($buffer, $groupIds, $source, $owner, &$stats) {
            $existing = Contact::withoutGlobalScopes()->where('user_id', $owner->id)->whereIn('phone', array_keys($buffer))->get()->keyBy('phone');

            foreach ($buffer as $phone => $rec) {
                $fields = array_filter([
                    'name' => $this->clip($rec['name'] ?? null),
                    'email' => $this->clip($rec['email'] ?? null),
                    'custom1' => $this->clip($rec['custom1'] ?? null),
                    'custom2' => $this->clip($rec['custom2'] ?? null),
                ], fn ($v) => $v !== null && $v !== '');

                if ($contact = $existing->get($phone)) {
                    $contact->update($fields);
                    $stats['updated']++;
                } else {
                    $contact = Contact::withoutGlobalScopes()->create($fields + ['phone' => $phone, 'source' => $source, 'user_id' => $owner->id]);
                    $stats['created']++;
                }

                $ids = array_unique(array_merge($groupIds, $rec['groups'] ?? []));
                if ($ids) {
                    $contact->groups()->syncWithoutDetaching($ids);
                }
            }
        });
    }

    private function clip(?string $v): ?string
    {
        $v = $v === null ? null : trim($v);

        return $v === null ? null : mb_substr($v, 0, 250);
    }
}
