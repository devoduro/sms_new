<?php

namespace App\Http\Controllers\Admin;

use App\Http\Controllers\Controller;
use App\Models\Order;
use App\Services\OrderService;
use Illuminate\Http\Request;

class OrderController extends Controller
{
    public function index(Request $request)
    {
        $orders = Order::query()->with('user')
            ->when($request->query('status'), fn ($q, $s) => $q->where('status', $s))
            ->when($request->query('q'), fn ($q, $t) => $q->where(fn ($w) => $w->where('order_ref', 'like', "%{$t}%")->orWhere('speso_reference', 'like', "%{$t}%")->orWhere('mobile', 'like', "%{$t}%")
                ->orWhereHas('user', fn ($u) => $u->where('name', 'like', "%{$t}%")->orWhere('email', 'like', "%{$t}%"))))
            ->latest('id')->paginate(20)->withQueryString();

        $done = Order::where('status', 'completed')->where('is_test', false);

        return view('admin.orders.index', [
            'orders' => $orders,
            'totals' => ['revenue' => (float) (clone $done)->sum('amount'), 'credits' => (int) (clone $done)->sum('credits'), 'paid' => (clone $done)->count(), 'open' => Order::where('status', 'processing')->count()],
        ]);
    }

    /** Re-check a payment with Speso (for an order whose webhook never arrived). */
    public function verify(Order $order, OrderService $orders)
    {
        $order = $orders->sync($order);
        $this->flash("Order {$order->order_ref} is {$order->status}.", $order->status === 'failed' ? 'warning' : 'success');

        return back();
    }
}
