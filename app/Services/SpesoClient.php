<?php

namespace App\Services;

use App\Models\Order;
use App\Support\Phone;
use Illuminate\Support\Facades\Http;
use Illuminate\Support\Facades\Log;
use Illuminate\Support\Str;
use Throwable;

/**
 * Speso Mobile Money collections: https://docs.speso.co
 *
 *   POST /collections           send a MoMo payment prompt to the customer's phone
 *   GET  /collections/{id}      status of a collection (by our order_id)
 *   webhook (callback_url)      signed with X-Speso-Signature: t=<ts>,v1=HMAC-SHA256("<ts>.<raw body>", secret)
 */
class SpesoClient
{
    public const NETWORKS = ['MTN' => 'MTN MoMo', 'VOD' => 'Vodafone Cash', 'ATL' => 'AirtelTigo Money'];

    public function configured(): bool
    {
        return (bool) config('services.speso.api_key');
    }

    private function http()
    {
        return Http::withToken((string) config('services.speso.api_key'))->acceptJson()->timeout(30);
    }

    private function url(string $path): string
    {
        return rtrim((string) (config('services.speso.base_url') ?: 'https://business.speso.co/api/v1'), '/') . '/' . ltrim($path, '/');
    }

    /** @return array{ok: bool, status: ?string, reference: ?string, message: ?string} */
    public function collect(Order $order, string $description): array
    {
        if (!$this->configured()) {
            return ['ok' => false, 'status' => null, 'reference' => null, 'message' => 'Payments are not configured yet. Please contact support.'];
        }

        $mobile = Phone::normalize($order->mobile);
        $payload = array_filter([
            'order_id' => $order->order_ref,
            'mobile' => $mobile ? '0' . substr($mobile, 3) : $order->mobile,
            'network' => $order->network,
            'amount' => round((float) $order->amount, 2),
            'description' => Str::limit($description, 60, ''),
            'callback_url' => config('services.speso.callback_url') ?: null,
        ], fn ($v) => $v !== null);

        try {
            $r = $this->http()->asJson()->post($this->url('collections'), $payload);
            $j = $r->json() ?? [];

            if ($r->successful() && ($j['success'] ?? false) !== false) {
                return ['ok' => true, 'status' => $j['status'] ?? 'processing', 'reference' => $j['speso_reference'] ?? null, 'message' => $j['message'] ?? null];
            }
            Log::warning('Speso collection refused', ['http' => $r->status(), 'order' => $order->order_ref, 'body' => Str::limit($r->body(), 400)]);

            return ['ok' => false, 'status' => null, 'reference' => null, 'message' => $j['message'] ?? $j['error'] ?? "Payment provider replied HTTP {$r->status()}"];
        } catch (Throwable $e) {
            Log::error('Speso collection error', ['order' => $order->order_ref, 'error' => $e->getMessage()]);

            return ['ok' => false, 'status' => null, 'reference' => null, 'message' => 'Could not reach the payment provider. Please try again.'];
        }
    }

    /** @return array<string,mixed>|null the collection (status, amount, ...) or null when it can't be read */
    public function status(string $orderRef): ?array
    {
        if (!$this->configured()) {
            return null;
        }
        try {
            $r = $this->http()->get($this->url('collections/' . urlencode($orderRef)));
            if (!$r->successful()) {
                return null;
            }
            $j = $r->json() ?? [];
            $data = isset($j['data']) && is_array($j['data']) ? $j['data'] : $j;

            return isset($data['status']) ? $data : null;
        } catch (Throwable) {
            return null;
        }
    }

    /** Check an X-Speso-Signature header against the raw request body. Rejects stale (>5 min) requests. */
    public function verifySignature(string $rawBody, ?string $header, int $tolerance = 300): bool
    {
        $secret = (string) config('services.speso.webhook_secret');
        if ($secret === '' || !$header) {
            return false;
        }

        $parts = [];
        foreach (explode(',', $header) as $piece) {
            [$k, $v] = array_pad(explode('=', trim($piece), 2), 2, null);
            $parts[$k] = $v;
        }
        $t = $parts['t'] ?? null;
        $v1 = $parts['v1'] ?? null;
        if (!$t || !$v1) {
            return false;
        }
        $ts = ctype_digit((string) $t) ? (int) $t : (int) strtotime((string) $t);
        if ($ts === 0 || abs(time() - $ts) > $tolerance) {
            return false;
        }

        return hash_equals(hash_hmac('sha256', $t . '.' . $rawBody, $secret), (string) $v1);
    }
}
