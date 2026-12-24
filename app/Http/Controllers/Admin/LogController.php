<?php

namespace App\Http\Controllers\Admin;

use App\Http\Controllers\Controller;
use App\Models\ActivityLog;
use App\Models\User;
use App\Models\Visit;
use App\Services\DashboardMetrics;
use Illuminate\Http\Request;

/** The owner's view of who visits the portal and what they do. */
class LogController extends Controller
{
    private const PERIODS = [1 => 'Today', 7 => 'Last 7 days', 30 => 'Last 30 days', 90 => 'Last 90 days'];
    private const ONLINE_MINUTES = 5;
    private const PEOPLE = ['guest', 'customer'];

    public function visitors(Request $request)
    {
        $days = isset(self::PERIODS[(int) $request->query('days')]) ? (int) $request->query('days') : 7;
        $from = now()->startOfDay()->subDays($days - 1);
        $people = fn () => Visit::whereIn('kind', self::PEOPLE); // the owner and bots never count in the figures
        $now = fn () => $people()->where('created_at', '>=', $from);
        $before = fn () => $people()->whereBetween('created_at', [$from->copy()->subDays($days), $from->copy()->subSecond()]);
        $top = fn (string $col, int $n) => $now()->whereNotNull($col)->selectRaw("$col label, COUNT(DISTINCT visitor_id) n")->groupBy($col)->orderByDesc('n')->orderBy($col)->limit($n)->get();

        $daily = $now()->selectRaw('DATE(created_at) d, COUNT(DISTINCT visitor_id) n')->groupBy('d')->pluck('n', 'd');
        $dates = collect(range(0, $days - 1))->map(fn ($i) => $from->copy()->addDays($i));
        $visitors = $now()->distinct()->count('visitor_id');
        $views = $now()->count();

        $show = $request->query('show');
        $kinds = match ($show) { 'guests' => ['guest'], 'customers' => ['customer'], 'owner' => ['owner'], 'bots' => ['bot'], default => self::PEOPLE };
        $list = Visit::whereIn('kind', $kinds)->where('created_at', '>=', $from)
            ->selectRaw('visitor_id, MAX(id) last_id, COUNT(*) views, MIN(created_at) first_at')->groupBy('visitor_id')->orderByDesc('last_id')->paginate(20)->withQueryString();

        return view('admin.logs.visitors', [
            'periods' => self::PERIODS, 'days' => $days, 'show' => $show,
            'online' => $people()->where('created_at', '>=', now()->subMinutes(self::ONLINE_MINUTES))->distinct()->count('visitor_id'),
            'visitors' => $visitors, 'visitorsChange' => DashboardMetrics::change($visitors, $before()->distinct()->count('visitor_id')),
            'views' => $views, 'viewsChange' => DashboardMetrics::change($views, $before()->count()),
            'customers' => $now()->where('kind', 'customer')->distinct()->count('user_id'),
            'labels' => $dates->map->format('d M')->all(), 'series' => $dates->map(fn ($d) => (int) ($daily[$d->toDateString()] ?? 0))->all(),
            'tops' => ['Pages' => $top('page', 6), 'Devices' => $top('device', 4), 'Browsers' => $top('browser', 4), 'Came from' => $top('referrer', 5)],
            'list' => $list, 'last' => Visit::with('user')->whereIn('id', $list->pluck('last_id'))->get()->keyBy('id'),
        ]);
    }

    /** Every page one visitor opened. */
    public function visitor(string $visitor)
    {
        $visits = Visit::with('user')->where('visitor_id', $visitor)->orderByDesc('id')->paginate(50);
        abort_if($visits->isEmpty(), 404);

        return view('admin.logs.visitor', ['visits' => $visits, 'latest' => $visits->first()]);
    }

    public function activity(Request $request)
    {
        $q = trim((string) $request->query('q'));
        $group = isset(ActivityLog::GROUPS[$request->query('group')]) ? $request->query('group') : null;
        $failed = $request->boolean('failed');

        $logs = ActivityLog::query()
            ->when($group, fn ($w) => $w->where('group', $group))
            ->when($failed, fn ($w) => $w->where('ok', false))
            ->when($q !== '', fn ($w) => $w->where(fn ($x) => $x->where('user_name', 'like', "%{$q}%")->orWhere('action', 'like', "%{$q}%")->orWhere('details', 'like', "%{$q}%")->orWhere('ip', 'like', "%{$q}%")))
            ->orderByDesc('id')->paginate(25)->withQueryString();

        return view('admin.logs.activity', [
            'logs' => $logs, 'group' => $group, 'failed' => $failed,
            'existing' => User::whereIn('id', $logs->pluck('user_id')->filter())->pluck('id')->flip(),
            'failedSignins' => ActivityLog::where('action', 'Failed sign-in')->where('created_at', '>=', now()->subDay())->count(),
        ]);
    }
}
