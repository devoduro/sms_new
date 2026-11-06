<?php

namespace App\Http\Controllers\Admin;

use App\Http\Controllers\Controller;
use App\Models\Campaign;
use App\Models\CreditTransaction;
use App\Models\Order;
use App\Models\User;
use App\Services\InsufficientCredits;
use App\Services\Wallet;
use Illuminate\Http\Request;

class UserController extends Controller
{
    public function index(Request $request)
    {
        $users = User::query()
            ->when($request->query('q'), fn ($q, $t) => $q->where(fn ($w) => $w->where('name', 'like', "%{$t}%")->orWhere('email', 'like', "%{$t}%")->orWhere('phone', 'like', "%{$t}%")))
            ->when($request->query('status') === 'inactive', fn ($q) => $q->where('is_active', false))
            ->orderByDesc('id')
            ->paginate(20)
            ->withQueryString();

        return view('admin.users.index', [
            'users' => $users,
            'totals' => ['users' => User::count(), 'credits' => (int) User::where('role', 'user')->sum('credits')],
        ]);
    }

    public function show(User $user)
    {
        return view('admin.users.show', [
            'user' => $user,
            'transactions' => CreditTransaction::where('user_id', $user->id)->latest('id')->paginate(10),
            'orders' => Order::where('user_id', $user->id)->latest('id')->limit(10)->get(),
            'campaigns' => Campaign::withoutGlobalScopes()->where('user_id', $user->id)->latest('id')->limit(8)->get(),
        ]);
    }

    /** Add or remove credits by hand (cash payment, correction, goodwill...). */
    public function adjust(Request $request, User $user, Wallet $wallet)
    {
        $data = $request->validate([
            'credits' => ['required', 'integer', 'not_in:0', 'between:-1000000,1000000'],
            'reason' => ['required', 'string', 'max:150'],
        ]);

        try {
            $data['credits'] > 0
                ? $wallet->credit($user, $data['credits'], 'adjustment', $data['reason'], null, $request->user()->id)
                : $wallet->debit($user, abs($data['credits']), 'adjustment', $data['reason'], null, $request->user()->id);
        } catch (InsufficientCredits $e) {
            return back()->withErrors(['credits' => "They only have {$e->available} credits."]);
        }
        $this->flash(($data['credits'] > 0 ? 'Added ' : 'Removed ') . abs($data['credits']) . " credits for {$user->name}.");

        return back();
    }

    public function toggle(Request $request, User $user)
    {
        if ($user->id === $request->user()->id) {
            $this->flash('You cannot deactivate your own account.', 'error');

            return back();
        }
        $user->forceFill(["is_active" => !$user->is_active])->save();
        $this->flash($user->is_active ? "{$user->name} was reactivated." : "{$user->name} was deactivated and signed out.");

        return back();
    }
}
