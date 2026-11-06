<?php

namespace App\Http\Controllers;

use App\Models\Campaign;
use App\Models\Contact;
use App\Models\Message;
use App\Models\Order;
use App\Models\SenderId;
use App\Models\User;

class DashboardController extends Controller
{
    public function __invoke()
    {
        $mine = Message::whereIn('campaign_id', Campaign::select('id'));
        $delivery =(clone $mine)->selectRaw('status, COUNT(*) n')->groupBy('status')->pluck('n', 'status');

        return view('dashboard', [
            'stats' => [
                'campaigns' => Campaign::count(),
                'messages' => (clone $mine)->whereIn('status', ['submitted', 'delivered'])->count(),
                'credits' => (int) Campaign::where('origin', 'app')->where('is_test', false)->sum('total_credits'),
                'contacts' => Contact::count(),
            ],
            'delivery' => [
                'Delivered' => (int) ($delivery['delivered'] ?? 0),
                'Submitted' => (int) ($delivery['submitted'] ?? 0),
                'Failed' => (int) ($delivery['failed'] ?? 0),
                'Pending' => (int) ($delivery['pending'] ?? 0),
            ],
            'recent' => Campaign::latest()->latest('id')->limit(6)->get(),
            'senders' => SenderId::visibleTo(auth()->user())->orderByDesc('is_default')->orderBy('name')->limit(8)->get(),
            'scheduled' => Campaign::where('status', 'scheduled')->orderBy('scheduled_at')->limit(5)->get(),
            'owner' => auth()->user()->isAdmin() ? [
                'users' => User::where('role', 'user')->count(),
                'revenue' => (float) Order::where('status', 'completed')->where('is_test', false)->sum('amount'),
                'open_orders' => Order::where('status', 'processing')->count(),
                'credits_outstanding' => (int) User::where('role', 'user')->sum('credits'),
            ] : null,
        ]);
    }
}
