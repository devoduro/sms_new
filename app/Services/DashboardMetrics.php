<?php

namespace App\Services;

use App\Models\Campaign;
use App\Models\Contact;
use App\Models\Message;
use App\Models\Order;
use App\Models\SenderId;
use App\Models\User;
use Illuminate\Support\Carbon;

/**
 * The dashboard's numbers for the last N days, each next to the N days before it.
 *
 * A customer gets their own activity. The owner gets the whole platform's (their own included).
 */
class DashboardMetrics
{
    public const PERIODS = [7, 30, 90];

    private Carbon $from;
    private Carbon $prevFrom;
    private Carbon $to;

    public function __construct(private User $user, private int $days)
    {
        $this->to = now();
        $this->from = now()->startOfDay()->subDays($days - 1);
        $this->prevFrom = $this->from->copy()->subDays($days);
    }

    /** Campaigns in scope: the global scope already limits a customer to their own. */
    private function campaigns()
    {
        return $this->user->isAdmin() ? Campaign::withoutGlobalScopes() : Campaign::query();
    }

    /** @return array<string,mixed> */
    public function messaging(): array
    {
        $rows = Message::whereIn('campaign_id', $this->campaigns()->select('id'))
            ->whereBetween('created_at', [$this->prevFrom, $this->to])
            ->selectRaw('DATE(created_at) d, status, COUNT(*) n')->groupBy('d', 'status')->get();

        $start = $this->from->toDateString();
        [$now, $before] = $rows->partition(fn ($r) => $r->d >= $start);
        $sum = fn ($set, string ...$status) => (int) $set->whereIn('status', $status)->sum('n');

        $chart = ['labels' => [], 'delivered' => [], 'submitted' => [], 'failed' => []];
        $byDay = $now->groupBy('d');
        for ($day = $this->from->copy(); $day->lte($this->to); $day->addDay()) {
            $r = ($byDay[$day->toDateString()] ?? collect())->pluck('n', 'status');
            $chart['labels'][] = $day->format('d M');
            foreach (['delivered', 'submitted', 'failed'] as $s) {
                $chart[$s][] = (int) ($r[$s] ?? 0);
            }
        }

        $credits = fn (Carbon $a, Carbon $b) => (int) $this->campaigns()->where('origin', 'app')->where('is_test', false)
            ->where('created_at', '>=', $a)->where('created_at', '<', $b)->sum('total_credits');
        $sent = $sum($now, 'submitted', 'delivered');
        $used = $credits($this->from, $this->to->copy()->addSecond());
        $rate = self::rate($sum($now, 'delivered'), $sum($now, 'failed'));
        $rateBefore = self::rate($sum($before, 'delivered'), $sum($before, 'failed'));

        return [
            'sent' => $sent,
            'sent_change' => self::change($sent, $sum($before, 'submitted', 'delivered')),
            'rate' => $rate,
            'rate_change' => $rate !== null && $rateBefore !== null ? round($rate - $rateBefore, 1) : null,
            'credits' => $used,
            'credits_change' => self::change($used, $credits($this->prevFrom, $this->from)),
            'delivery' => [
                'Delivered' => $sum($now, 'delivered'), 'Submitted' => $sum($now, 'submitted'),
                'Failed' => $sum($now, 'failed'), 'Pending' => $sum($now, 'pending'),
            ],
            'chart' => $chart,
        ];
    }

    /** New contacts this period; how long the customer's credits last at this period's pace (null when nothing was used). */
    public function customer(int $creditsUsed): array
    {
        return [
            'new_contacts' => Contact::where('created_at', '>=', $this->from)->count(),
            'days_left' => $creditsUsed > 0 ? (int) floor($this->user->credits / ($creditsUsed / $this->days)) : null,
        ];
    }

    /** The business side. Simulated payments never count as revenue. */
    public function owner(): array
    {
        $paid = fn () => Order::where('status', 'completed')->where('is_test', false);
        $when = 'COALESCE(paid_at, created_at)';
        $byDay = $paid()->whereRaw("$when >= ?", [$this->prevFrom->toDateTimeString()])
            ->selectRaw("DATE($when) d, SUM(amount) total, COUNT(*) n")->groupBy('d')->get()->keyBy('d');

        $start = $this->from->toDateString();
        [$now, $before] = $byDay->partition(fn ($r) => $r->d >= $start);
        $series = [];
        for ($day = $this->from->copy(); $day->lte($this->to); $day->addDay()) {
            $series[] = round((float) ($now[$day->toDateString()]->total ?? 0), 2);
        }

        $customers = fn () => User::where('role', User::ROLE_USER);
        $revenue = (float) $now->sum('total');

        return [
            'users' => $customers()->count(),
            'new_users' => $customers()->where('created_at', '>=', $this->from)->count(),
            'active_users' => Campaign::withoutGlobalScopes()->where('origin', 'app')->where('created_at', '>=', $this->from)
                ->whereIn('user_id', $customers()->select('id'))->distinct()->count('user_id'),
            'revenue' => (float) $paid()->sum('amount'),
            'period_revenue' => $revenue,
            'revenue_change' => self::change($revenue, (float) $before->sum('total')),
            'period_orders' => (int) $now->sum('n'),
            'revenue_series' => $series,
            'open_orders' => Order::where('status', 'processing')->count(),
            'credits_outstanding' => (int) $customers()->sum('credits'),
            'to_review' => SenderId::awaitingReview()->count(),
            'top' => Campaign::withoutGlobalScopes()->where('origin', 'app')->where('is_test', false)->where('created_at', '>=', $this->from)
                ->whereIn('user_id', $customers()->select('id'))
                ->selectRaw('user_id, SUM(submitted_count) sent, SUM(total_credits) used')->groupBy('user_id')
                ->havingRaw('SUM(total_credits) > 0')->orderByDesc('used')->limit(5)->with('user')->get(),
        ];
    }

    /** Percent of messages with a final report that were delivered; still-waiting ones don't count either way. */
    public static function rate(int $delivered, int $failed): ?float
    {
        return $delivered + $failed > 0 ? round($delivered / ($delivered + $failed) * 100, 1) : null;
    }

    /** Percent change, or null when there is nothing earlier to compare with. */
    public static function change(float $now, float $before): ?float
    {
        return $before > 0 ? round(($now - $before) / $before * 100, 1) : null;
    }
}
