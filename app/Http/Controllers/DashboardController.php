<?php

namespace App\Http\Controllers;

use App\Models\Campaign;
use App\Models\Contact;
use App\Models\Message;
use App\Models\SenderId;
use App\Services\DashboardMetrics;
use Illuminate\Http\Request;

class DashboardController extends Controller
{
    public function __invoke(Request $request)
    {
        $user = $request->user();
        $days = (int) $request->query('days', 30);
        $days = in_array($days, DashboardMetrics::PERIODS, true) ? $days : 30;

        $metrics = new DashboardMetrics($user, $days);
        $m = $metrics->messaging();

        return view('dashboard', [
            'days' => $days,
            'm' => $m,
            'delivery' => $m['delivery'],
            // All-time totals of the signed-in user's own activity.
            'stats' => [
                'campaigns' => Campaign::count(),
                'messages' => Message::whereIn('campaign_id', Campaign::select('id'))->whereIn('status', ['submitted', 'delivered'])->count(),
                'credits' => (int) Campaign::where('origin', 'app')->where('is_test', false)->sum('total_credits'),
                'contacts' => Contact::count(),
            ],
            'customer' => $user->isAdmin() ? null : $metrics->customer($m['credits']),
            'owner' => $user->isAdmin() ? $metrics->owner() : null,
            'recent' => Campaign::latest()->latest('id')->limit(6)->get(),
            'senders' => SenderId::visibleTo($user)->orderByDesc('is_default')->orderBy('name')->limit(8)->get(),
            'scheduled' => Campaign::where('status', 'scheduled')->orderBy('scheduled_at')->limit(5)->get(),
        ]);
    }
}
