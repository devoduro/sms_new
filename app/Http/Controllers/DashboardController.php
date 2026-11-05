<?php

namespace App\Http\Controllers;

use App\Models\Campaign;
use App\Models\Contact;
use App\Models\Message;
use App\Models\SenderId;

class DashboardController extends Controller
{
    public function __invoke()
    {
        $delivery = Message::selectRaw('status, COUNT(*) n')->groupBy('status')->pluck('n', 'status');

        return view('dashboard', [
            'stats' => [
                'campaigns' => Campaign::count(),
                'messages' => Message::whereIn('status', ['submitted', 'delivered'])->count(),
                'credits' => (int) Campaign::where('is_test', false)->sum('total_credits'),
                'contacts' => Contact::count(),
            ],
            'delivery' => [
                'Delivered' => (int) ($delivery['delivered'] ?? 0),
                'Submitted' => (int) ($delivery['submitted'] ?? 0),
                'Failed' => (int) ($delivery['failed'] ?? 0),
                'Pending' => (int) ($delivery['pending'] ?? 0),
            ],
            'recent' => Campaign::latest()->limit(6)->get(),
            'senders' => SenderId::orderByDesc('is_default')->orderBy('name')->limit(8)->get(),
            'scheduled' => Campaign::where('status', 'scheduled')->orderBy('scheduled_at')->limit(5)->get(),
        ]);
    }
}
