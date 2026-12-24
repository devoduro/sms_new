<?php

namespace App\Http\Controllers;

use App\Models\Bundle;
use App\Models\CreditTransaction;
use App\Models\Order;
use App\Services\MNotifyClient;
use App\Services\OrderService;
use App\Services\SpesoClient;
use App\Support\Phone;
use Illuminate\Http\Request;
use Illuminate\Validation\Rule;

/** Users buy SMS credit bundles with Mobile Money. */
class BillingController extends Controller
{
    public function index(Request $request, OrderService $orders)
    {
        $user = $request->user();

        return view('billing.index', [
            'bundles' => Bundle::where('is_active', true)->orderBy('sort')->orderBy('price')->get(),
            'orders' => Order::where('user_id', $user->id)->latest('id')->limit(10)->get(),
            'transactions' => CreditTransaction::where('user_id', $user->id)->latest('id')->paginate(10),
            'networks' => SpesoClient::NETWORKS,
            'defaultMobile' => $user->phone,
            'topupRate' => $orders->topupRate(),
            'topupMin' => OrderService::TOPUP_MIN,
            'topupMax' => OrderService::TOPUP_MAX,
        ]);
    }

    public function buy(Request $request, OrderService $orders, MNotifyClient $mnotify, SpesoClient $speso)
    {
        $data = $request->validate([
            'bundle_id' => ['required', Rule::exists('bundles', 'id')->where('is_active', true)],
            'mobile' => ['required', 'string', 'max:20'],
            'network' => ['required', Rule::in(array_keys(SpesoClient::NETWORKS))],
        ]);

        if (!Phone::normalize($data['mobile']) || !str_starts_with(Phone::normalize($data['mobile']), '233')) {
            return back()->withInput()->withErrors(['mobile' => 'Enter the Ghana Mobile Money number to pay from, e.g. 0244123456.']);
        }
        if (!$mnotify->isSandbox() && !$speso->configured()) {
            return back()->withErrors(['bundle_id' => 'Payments are not set up yet. Please contact support.']);
        }

        $order = $orders->start($request->user(), Bundle::findOrFail($data['bundle_id']), $data['mobile'], $data['network']);

        if ($order->status === 'failed') {
            $this->flash($order->failure_reason ?: 'The payment could not be started.', 'error');
        }

        return redirect()->route('orders.show', $order);
    }

    public function topup(Request $request, OrderService $orders, MNotifyClient $mnotify, SpesoClient $speso)
    {
        $data = $request->validate([
            'amount' => ['required', 'numeric', 'min:' . OrderService::TOPUP_MIN, 'max:' . OrderService::TOPUP_MAX, 'regex:/^\d+(\.\d{1,2})?$/'],
            'mobile' => ['required', 'string', 'max:20'],
            'network' => ['required', Rule::in(array_keys(SpesoClient::NETWORKS))],
        ], ['amount.regex' => 'Enter the amount in GHS with at most 2 decimal places.']);

        if (!Phone::normalize($data['mobile']) || !str_starts_with(Phone::normalize($data['mobile']), '233')) {
            return back()->withInput()->withErrors(['mobile' => 'Enter the Ghana Mobile Money number to pay from, e.g. 0244123456.']);
        }
        if (!$mnotify->isSandbox() && !$speso->configured()) {
            return back()->withErrors(['amount' => 'Payments are not set up yet. Please contact support.']);
        }
        if ($orders->creditsFor((float) $data['amount']) < 1) {
            return back()->withInput()->withErrors(['amount' => 'That amount is too small to buy any credits.']);
        }

        $order = $orders->startTopUp($request->user(), (float) $data['amount'], $data['mobile'], $data['network']);

        if ($order->status === 'failed') {
            $this->flash($order->failure_reason ?: 'The payment could not be started.', 'error');
        }

        return redirect()->route('orders.show', $order);
    }

    private function mine(Request $request, Order $order): Order
    {
        abort_unless($order->user_id === $request->user()->id || $request->user()->isAdmin(), 404);

        return $order;
    }

    public function show(Request $request, Order $order)
    {
        return view('billing.order', ['order' => $this->mine($request, $order), 'sandbox' => app(MNotifyClient::class)->isSandbox()]);
    }

    /** Polled by the order page while the customer approves the prompt on their phone. */
    public function status(Request $request, Order $order, OrderService $orders)
    {
        $order = $orders->sync($this->mine($request, $order));

        return response()->json([
            'status' => $order->status,
            'final' => $order->isFinal(),
            'reason' => $order->failure_reason,
            'credits' => $order->credits,
            'balance' => (int) $request->user()->fresh()->credits,
        ]);
    }

    public function simulate(Request $request, Order $order, OrderService $orders)
    {
        $order = $this->mine($request, $order);
        abort_unless($order->user_id === $request->user()->id, 403);
        $orders->simulate($order);
        $this->flash("Test payment approved. {$order->credits} credits added.");

        return redirect()->route('orders.show', $order);
    }
}
