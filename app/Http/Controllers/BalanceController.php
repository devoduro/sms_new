<?php

namespace App\Http\Controllers;

use App\Services\MNotifyClient;
use Illuminate\Http\Request;
use Illuminate\Support\Facades\Cache;

/** Polled by open pages (public/js/app.js) so the balance in the top bar keeps itself up to date. */
class BalanceController extends Controller
{
    /** However many tabs are open, mNotify is asked at most this often. */
    private const ASK_EVERY_SECONDS = 15;

    public function __invoke(Request $request, MNotifyClient $client)
    {
        $user = $request->user();
        $balance = null;
        if ($user->isAdmin() && $client->hasKey()) {
            $balance = $client->balance(Cache::add('mnotify.balance.asked', 1, self::ASK_EVERY_SECONDS));
        }

        return response()->json([
            'signature' => self::signature($user, $balance),
            'credits' => $user->isAdmin() ? null : number_format($user->credits),
            'chip' => view('partials.balance-chip', ['user' => $user, 'balance' => $balance])->render(),
        ])->header('Cache-Control', 'no-store');
    }

    /** Changes exactly when what the page shows would change. */
    public static function signature($user, ?array $balance): string
    {
        return match (true) {
            !$user->isAdmin() => 'credits:' . $user->credits,
            !$balance => 'none',
            !$balance['ok'] => 'failed',
            default => "sms:{$balance['sms']}+{$balance['bonus']}",
        };
    }
}
