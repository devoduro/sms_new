<?php

namespace App\Http\Controllers;

use App\Models\Campaign;
use App\Models\Message;
use Illuminate\Http\Request;
use Illuminate\Support\Carbon;

/** "SMS Graphical Report": daily volume and the last campaigns. */
class ReportController extends Controller
{
    public function __invoke(Request $request)
    {
        $to = $request->filled('to') ? Carbon::parse($request->query('to'))->endOfDay() : now()->endOfDay();
        $from = $request->filled('from') ? Carbon::parse($request->query('from'))->startOfDay() : $to->copy()->subDays(13)->startOfDay();
        if ($from->gt($to) || $from->diffInDays($to) > 366) {
            $from = $to->copy()->subDays(13)->startOfDay();
        }

        $rows = Message::query()
            ->whereIn('campaign_id', Campaign::select('id'))
            ->whereBetween('created_at', [$from, $to])
            ->selectRaw('DATE(created_at) d, status, COUNT(*) n')
            ->groupBy('d', 'status')
            ->get()
            ->groupBy('d');

        $labels = $delivered = $submitted = $failed = [];
        for ($day = $from->copy(); $day->lte($to); $day->addDay()) {
            $key = $day->toDateString();
            $labels[] = $day->format('d M');
            $r = ($rows[$key] ?? collect())->pluck('n', 'status');
            $delivered[] = (int) ($r['delivered'] ?? 0);
            $submitted[] = (int) ($r['submitted'] ?? 0);
            $failed[] = (int) ($r['failed'] ?? 0);
        }

        return view('reports.index', [
            'from' => $from,
            'to' => $to,
            'chart' => compact('labels', 'delivered', 'submitted', 'failed'),
            'campaigns' => Campaign::whereBetween('created_at', [$from, $to])->latest()->limit(10)->get(),
            'totals' => [
                'messages' => array_sum($delivered) + array_sum($submitted) + array_sum($failed),
                'delivered' => array_sum($delivered),
                'failed' => array_sum($failed),
                'credits' => (int) Campaign::whereBetween('created_at', [$from, $to])->where('is_test', false)->where('origin', 'app')->sum('total_credits'),
            ],
        ]);
    }
}
