<?php

namespace App\Services;

use App\Models\Bundle;
use App\Models\Order;
use App\Models\User;
use Illuminate\Support\Facades\DB;
use Illuminate\Support\Facades\Log;

/** Creates credit-bundle orders, talks to Speso, and grants credits exactly once per paid order. */
class OrderService
{
    public function __construct(private SpesoClient $speso, private Wallet $wallet, private MNotifyClient $mnotify)
    {
    }

    /** Create the order and send the MoMo prompt (or simulate it in sandbox mode). */
    public function start(User $user, Bundle $bundle, string $mobile, string $network): Order
    {
        $sandbox = $this->mnotify->isSandbox();

        $order = Order::create([
            'order_ref' => Order::newRef(),
            'user_id' => $user->id,
            'bundle_id' => $bundle->id,
            'bundle_name' => $bundle->name,
            'credits' => $bundle->credits,
            'amount' => $bundle->price,
            'mobile' => $mobile,
            'network' => $network,
            'status' => 'pending',
            'is_test' => $sandbox,
        ]);

        if ($sandbox) {
            $order->update(['status' => 'processing']); // approved by hand with "Simulate payment"

            return $order;
        }

        $res = $this->speso->collect($order, "{$bundle->name} SMS bundle");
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
            $this->wallet->credit($user, $locked->credits, 'purchase', "{$locked->bundle_name} bundle" . ($locked->is_test ? ' (test payment)' : ''), $locked->order_ref);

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
