<?php

namespace App\Http\Controllers;

use App\Models\Order;
use App\Services\OrderService;
use App\Services\SpesoClient;
use Illuminate\Http\Request;
use Illuminate\Support\Facades\Log;

class WebhookController extends Controller
{
    public function speso(Request $request, SpesoClient $speso, OrderService $orders)
    {
        $raw = $request->getContent();

        if (!config('services.speso.webhook_secret')) {
            Log::warning('Speso webhook received but SPESO_WEBHOOK_SECRET is not set');

            return response()->json(['ok' => false, 'error' => 'webhook secret not configured'], 503);
        }
        if (!$speso->verifySignature($raw, $request->header('X-Speso-Signature'))) {
            Log::warning('Speso webhook with a bad or stale signature', ['ip' => $request->ip()]);

            return response()->json(['ok' => false, 'error' => 'invalid signature'], 401);
        }

        $data = json_decode($raw, true);
        $ref = is_array($data) ? ($data['order_id'] ?? null) : null;
        $order = $ref ? Order::where('order_ref', $ref)->first() : null;

        // Not one of our orders (e.g. another product on the same Speso account): acknowledge and move on.
        if (!$order) {
            return response()->json(['ok' => true, 'ignored' => true]);
        }

        $orders->apply($order, $data);

        return response()->json(['ok' => true]);
    }
}
