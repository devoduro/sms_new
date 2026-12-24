<?php

namespace App\Services;

use App\Models\Bundle;
use App\Models\Order;
use App\Models\Setting;
use App\Models\User;
use Illuminate\Support\Facades\DB;
use Illuminate\Support\Facades\Log;

/** Creates credit-bundle orders, talks to Speso, and grants credits exactly once per paid order. */
class OrderService
{
    public function __construct(private SpesoClient $speso, private Wallet $wallet, private MNotifyClient $mnotify)
    {
    }

    public const TOPUP_MIN = 1;
    public const TOPUP_MAX = 5000;
    public const DEFAULT_TOPUP_RATE = 0.06;

    /** GHS charged per SMS credit on custom top-ups (owner setting). */
    public function topupRate(): float
    {
        $rate = (float) Setting::get('topup_rate', self::DEFAULT_TOPUP_RATE);

        return $rate > 0 ? $rate : self::DEFAULT_TOPUP_RATE;
    }

    /** Whole credits a GHS amount buys at the top-up rate (never rounds up). */
    public function creditsFor(float $amount): int
    {
        return (int) floor(round($amount, 2) / $this->topupRate() + 1e-9);
    }

    /** Create the order and send the MoMo prompt (or simulate it in sandbox mode). */
    public function start(User $user, Bundle $bundle, string $mobile, string $network): Order
    {
        return $this->place($user, $bundle->name, $bundle->credits, (float) $bundle->price, $mobile, $network, $bundle->id, "{$bundle->name} SMS bundle");
    }

    /** Pay any GHS amount by Mobile Money; the credits land in the user's main balance once Speso confirms. */
    public function startTopUp(User $user, float $amount, string $mobile, string $network): Order
    {
        $amount = round($amount, 2);
        $credits = $this->creditsFor($amount);
        abort_if($credits < 1, 422, 'Amount is too small to buy any credits.');

        return $this->place($user, 'Top-up GHS ' . number_format($amount, 2), $credits, $amount, $mobile, $network, null, 'SMS credit top-up');
    }

    private function place(User $user, string $name, int $credits, float $amount, string $mobile, string $network, ?int $bundleId, string $description): Order
    {
        $sandbox = $this->mnotify->isSandbox();

        $order = Order::create([
            'order_ref' => Order::newRef(),
            'user_id' => $user->id,
            'bundle_id' => $bundleId,
            'bundle_name' => $name,
            'credits' => $credits,
            'amount' => $amount,
            'mobile' => $mobile,
            'network' => $network,
            'status' => 'pending',
            'is_test' => $sandbox,
        ]);

        if ($sandbox) {
            $order->update(['status' => 'processing']); // approved by hand with "Simulate payment"

            return $order;
        }

        $res = $this->speso->collect($order, $description);
        $order->update($res['ok']
            ? ['status' => 'processing', 'speso_reference' => $res['reference']]
            : ['status' => 'failed', 'failure_reason' => $res['message']]);

        return $order;
    }

    /**
     * Apply a status report (webhook body or GET /collections response) to an order.
     *
     * @param  array<string,mixed>  $data
     */
    public function apply(Order $order, array $data): Order
    {
        $status = strtolower((string) ($data['status'] ?? ''));

        if (!empty($data['speso_reference']) && !$order->speso_reference) {
            $order->speso_reference = $data['speso_reference'];
        }
        if (!empty($data['provider_ref'])) {
            $order->provider_ref = (string) $data['provider_ref'];
        }

        if ($status === 'completed') {
            // Never trust the label alone: the amount collected must match the order.
            $paid = isset($data['amount']) ? round((float) $data['amount'], 2) : null;
            $currency = strtoupper((string) ($data['currency'] ?? 'GHS'));
            if ($paid === null || abs($paid - (float) $order->amount) > 0.009 || $currency !== 'GHS') {
                Log::warning('Speso payment does not match order', ['order' => $order->order_ref, 'expected' => (string) $order->amount, 'got' => $data['amount'] ?? null, 'currency' => $currency]);
                if (!$order->credited_at) {
                    $order->update(['status' => 'failed', 'failure_reason' => 'Payment amount did not match the order. Contact support with reference ' . $order->order_ref . '.']);
                }

                return $order;
            }
            $order->save();

            return $this->fulfil($order);
        }

        if ($status === 'failed' && !$order->credited_at) {
            $order->fill(['status' => 'failed', 'failure_reason' => $data['message'] ?? $data['reason'] ?? 'The payment was declined or timed out.'])->save();
        } elseif (in_array($status, ['processing', 'pending'], true) && $order->status === 'pending') {
            $order->update(['status' => 'processing']);
        } else {
            $order->save();
        }

        return $order;
    }

    /** Grant the credits, once, no matter how many times this is called (webhook + polling can race). */
    public function fulfil(Order $order): Order
    {
        return DB::transaction(function () use ($order) {
            $locked = Order::whereKey($order->id)->lockForUpdate()->firstOrFail();
            if ($locked->credited_at) {
                return $locked;
            }
            $locked->fill(['status' => 'completed', 'failure_reason' => null, 'paid_at' => now(), 'credited_at' => now()])->save();
            $user = User::findOrFail($locked->user_id);
            $this->wallet->credit($user, $locked->credits, 'purchase', (str_starts_with($locked->bundle_name, 'Top-up') ? $locked->bundle_name : "{$locked->bundle_name} bundle") . ($locked->is_test ? ' (test payment)' : ''), $locked->order_ref);

            return $locked;
        });
    }

    /** Ask Speso for the current status (used by the order page and the admin "verify" button). */
    public function sync(Order $order): Order
    {
        if ($order->isFinal() || $order->is_test) {
            return $order;
        }
        $data = $this->speso->status($order->order_ref);

        return $data ? $this->apply($order, $data) : $order;
    }

    /** Sandbox only: pretend the customer approved the prompt. */
    public function simulate(Order $order): Order
    {
        abort_unless($order->is_test && !$order->isFinal(), 422);

        return $this->fulfil($order);
    }
}
