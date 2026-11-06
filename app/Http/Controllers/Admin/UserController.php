<?php

namespace App\Http\Controllers\Admin;

use App\Http\Controllers\Controller;
use App\Models\Campaign;
use App\Models\ContactGroup;
use App\Models\CreditTransaction;
use App\Models\Message;
use App\Models\Order;
use App\Models\SenderId;
use App\Models\SmsTemplate;
use App\Models\User;
use App\Services\InsufficientCredits;
use App\Services\Wallet;
use Illuminate\Http\Request;
use Illuminate\Support\Facades\Auth;
use Illuminate\Support\Facades\DB;
use Illuminate\Support\Facades\Log;
use Illuminate\Support\Str;

class UserController extends Controller
{
    /** Columns the list can be sorted by (query value => database column). */
    private const SORTS = ['name' => 'name', 'phone' => 'phone', 'email' => 'email', 'credits' => 'credits', 'joined' => 'created_at'];

    private const PER_PAGE = [10, 25, 50, 100];

    /** How an admin top-up is recorded: label shown in the menu => ledger type. */
    public const TOPUP_METHODS = [
        'cash' => ['Cash', 'adjustment'], 'momo' => ['Mobile Money', 'adjustment'], 'bank' => ['Bank transfer', 'adjustment'],
        'bonus' => ['Bonus (free)', 'bonus'], 'refund' => ['Refund', 'refund'],
    ];

    private function filtered(Request $request)
    {
        $status = $request->query('status');

        return User::query()
            ->when($request->query('q'), fn ($q, $t) => $q->where(fn ($w) => $w->where('name', 'like', "%{$t}%")->orWhere('email', 'like', "%{$t}%")->orWhere('phone', 'like', "%{$t}%")))
            ->when($status === 'active', fn ($q) => $q->where('is_active', true))
            ->when(in_array($status, ['deactivated', 'inactive'], true), fn ($q) => $q->where('is_active', false));
    }

    private function sorted($query, Request $request)
    {
        $col = self::SORTS[$request->query('sort')] ?? null;
        if (!$col) {
            return $query->orderByDesc('id');
        }

        return $query->orderBy($col, $request->query('dir') === 'desc' ? 'desc' : 'asc')->orderBy('id');
    }

    public function index(Request $request)
    {
        $perPage = in_array((int) $request->query('per_page'), self::PER_PAGE, true) ? (int) $request->query('per_page') : 10;

        return view('admin.users.index', [
            'users' => $this->sorted($this->filtered($request), $request)->paginate($perPage)->withQueryString(),
            'totals' => ['users' => User::count(), 'credits' => (int) User::where('role', 'user')->sum('credits')],
            'counts' => ['all' => User::count(), 'active' => User::where('is_active', true)->count(), 'deactivated' => User::where('is_active', false)->count()],
            'perPage' => $perPage,
            'sort' => isset(self::SORTS[$request->query('sort')]) ? $request->query('sort') : null,
            'dir' => $request->query('dir') === 'desc' ? 'desc' : 'asc',
            'methods' => self::TOPUP_METHODS,
        ]);
    }

    public function export(Request $request)
    {
        $query = $this->sorted($this->filtered($request), $request);

        return response()->streamDownload(function () use ($query) {
            $out = fopen('php://output', 'w');
            fputcsv($out, ['name', 'email', 'phone', 'role', 'credits', 'status', 'joined']);
            $query->chunk(500, function ($chunk) use ($out) {
                foreach ($chunk as $u) {
                    fputcsv($out, [$u->name, $u->email, $u->phone, $u->role, $u->credits, $u->is_active ? 'active' : 'deactivated', $u->created_at?->format('Y-m-d')]);
                }
            });
            fclose($out);
        }, 'users-' . now()->format('Ymd') . '.csv', ['Content-Type' => 'text/csv']);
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

    /** Top up (or deduct) credits by hand: cash received, a correction, a gift... */
    public function adjust(Request $request, User $user, Wallet $wallet)
    {
        $data = $request->validate([
            'credits' => ['required', 'integer', 'not_in:0', 'between:-1000000,1000000'],
            'method' => ['nullable', 'in:' . implode(',', array_keys(self::TOPUP_METHODS))],
            'reason' => ['nullable', 'string', 'max:150', 'required_without:method'],
        ]);

        [$label, $type] = self::TOPUP_METHODS[$data['method'] ?? ''] ?? [null, 'adjustment'];
        $reason = $data['reason'] ?? "Top-up ({$label})";
        if (!empty($data['reason']) && $label) {
            $reason = "{$label}: {$data['reason']}";
        }

        try {
            $data['credits'] > 0
                ? $wallet->credit($user, $data['credits'], $type, $reason, null, $request->user()->id)
                : $wallet->debit($user, abs($data['credits']), 'adjustment', $reason, null, $request->user()->id);
        } catch (InsufficientCredits $e) {
            return back()->withInput()->withErrors(['credits' => "They only have {$e->available} credits."]);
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
        $user->forceFill(['is_active' => !$user->is_active])->save();
        $this->flash($user->is_active ? "{$user->name} was reactivated." : "{$user->name} was deactivated and signed out.");

        return back();
    }

    /** Sign in as the customer ("Enter Account"). The way back is kept in the session. */
    public function enter(Request $request, User $user)
    {
        $admin = $request->user();

        if ($user->isAdmin() || $user->id === $admin->id) {
            $this->flash('You can only enter a customer account.', 'error');

            return back();
        }
        if (!$user->is_active) {
            $this->flash('This account is deactivated. Reactivate it first.', 'error');

            return back();
        }

        Log::info('Admin entered a customer account', ['admin_id' => $admin->id, 'user_id' => $user->id, 'ip' => $request->ip()]);

        Auth::login($user);
        $request->session()->regenerate();
        $request->session()->put('impersonator_id', $admin->id);

        return redirect()->route('dashboard');
    }

    /** Give the customer a new temporary password; shown to the admin once. */
    public function resetPassword(Request $request, User $user)
    {
        if ($user->isAdmin()) {
            $this->flash("An owner's password can only be changed from their own Profile page.", 'error');

            return back();
        }

        $temporary = Str::random(10);
        $user->forceFill(['password' => $temporary, 'remember_token' => Str::random(60)])->save();
        Log::info('Admin reset a customer password', ['admin_id' => $request->user()->id, 'user_id' => $user->id]);

        return back()->with('temp_password', ['name' => $user->name, 'email' => $user->email, 'password' => $temporary]);
    }

    /**
     * Permanently delete a customer and everything they own. Refused for the owner, yourself, and anyone who
     * has paid for credits (those financial records are kept: deactivate them instead).
     */
    public function destroy(Request $request, User $user)
    {
        $request->validate(['confirm_email' => ['required', 'string']]);

        if ($user->isAdmin() || $user->id === $request->user()->id) {
            $this->flash('Owner accounts and your own account cannot be deleted.', 'error');

            return back();
        }
        if (strcasecmp(trim($request->input('confirm_email')), $user->email) !== 0) {
            return back()->withInput()->withErrors(['confirm_email' => 'Type the account email exactly to confirm.']);
        }
        if (Order::where('user_id', $user->id)->where('status', 'completed')->where('is_test', false)->exists()) {
            $this->flash('This customer has paid orders, so their records must be kept. Deactivate the account instead.', 'error');

            return back();
        }

        $name = $user->name;
        DB::transaction(function () use ($user, $request) {
            $id = $user->id;
            $campaigns = Campaign::withoutGlobalScopes()->where('user_id', $id)->pluck('id');
            Message::whereIn('campaign_id', $campaigns)->delete();
            Campaign::withoutGlobalScopes()->where('user_id', $id)->delete();

            DB::table('contact_contact_group')->whereIn('contact_id', fn ($q) => $q->select('id')->from('contacts')->where('user_id', $id))->delete();
            \App\Models\Contact::withoutGlobalScopes()->where('user_id', $id)->delete();
            ContactGroup::withoutGlobalScopes()->where('user_id', $id)->delete();
            SmsTemplate::withoutGlobalScopes()->where('user_id', $id)->delete();

            // A sender ID the owner shared with everyone stays available: it moves to the owner. The rest go.
            SenderId::where('user_id', $id)->where('is_shared', true)->update(['user_id' => $request->user()->id, 'is_default' => false]);
            SenderId::where('user_id', $id)->delete();

            CreditTransaction::where('user_id', $id)->delete();
            Order::where('user_id', $id)->delete();
            $user->delete();
        });
        Log::info('Admin deleted a customer account', ['admin_id' => $request->user()->id, 'deleted_user_id' => $user->id, 'email' => $user->email]);

        $this->flash("{$name}'s account and data were deleted.");

        return redirect()->route('admin.users.index');
    }
}
