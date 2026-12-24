<?php

namespace App\Services;

use App\Models\Campaign;
use App\Models\User;
use App\Support\Phone;
use Illuminate\Database\Eloquent\Builder;

/** The portal's own customers as an SMS audience, for the owner only. Deactivated accounts are never included. */
class CustomerAudience
{
    public const QUIET_DAYS = 90;

    public const OPTIONS = [
        'all' => 'All customers',
        'credits' => 'Customers with credits',
        'no_credits' => 'Customers with no credits',
        'quiet' => 'No messages sent in ' . self::QUIET_DAYS . ' days',
    ];

    private function query(string $audience): Builder
    {
        $q = User::where('role', User::ROLE_USER)->where('is_active', true)->whereNotNull('phone')->where('phone', '!=', '');

        return match ($audience) {
            'credits' => $q->where('credits', '>', 0),
            'no_credits' => $q->where('credits', '<=', 0),
            'quiet' => $q->whereNotIn('id', Campaign::withoutGlobalScopes()->whereNotNull('user_id')->where('created_at', '>=', now()->subDays(self::QUIET_DAYS))->select('user_id')),
            default => $q,
        };
    }

    /** @return array<string, array{label: string, count: int}> */
    public function options(): array
    {
        return collect(self::OPTIONS)->map(fn ($label, $key) => ['label' => $label, 'count' => $this->query($key)->count()])->all();
    }

    /** @return \Illuminate\Support\Collection<int, User> */
    public function selected(array $ids)
    {
        return $ids ? $this->query('all')->whereIn('id', $ids)->orderBy('name')->get() : collect();
    }

    /** @return array<int, array{phone: string, name: ?string, placeholders: array}> People for SmsDispatcher::resolveRecipients(). */
    public function people(?string $audience, array $ids = []): array
    {
        $users = $audience ? $this->query($audience)->orderBy('id')->get() : collect();

        return $users->concat($this->selected($ids))->unique('id')->map(fn (User $u) => [
            'phone' => Phone::normalize($u->phone) ?? (string) $u->phone, // an unusable number is reported as invalid later
            'name' => $u->name,
            'placeholders' => [
                'name' => $u->name,
                'first_name' => preg_split('/\s+/', trim((string) $u->name))[0] ?? '',
                'phone' => Phone::pretty(Phone::normalize($u->phone)),
                'email' => $u->email,
                'credits' => number_format($u->credits),
            ],
        ])->values()->all();
    }
}
