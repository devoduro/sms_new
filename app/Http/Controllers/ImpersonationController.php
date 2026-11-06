<?php

namespace App\Http\Controllers;

use App\Models\User;
use Illuminate\Http\Request;
use Illuminate\Support\Facades\Auth;
use Illuminate\Support\Facades\Log;

/** The way back from "Enter Account". Lives outside the owner area because the signed-in user is the customer. */
class ImpersonationController extends Controller
{
    public function leave(Request $request)
    {
        $adminId = $request->session()->get('impersonator_id');
        $admin = $adminId ? User::find($adminId) : null;

        // Only honour a return that this session itself started, and only to an active owner.
        if (!$admin || !$admin->isAdmin() || !$admin->is_active) {
            $request->session()->forget('impersonator_id');
            abort(403, 'You are not viewing another account.');
        }

        $customerId = $request->user()?->id;
        Auth::login($admin);
        $request->session()->forget('impersonator_id');
        $request->session()->regenerate();
        Log::info('Admin left a customer account', ['admin_id' => $admin->id, 'user_id' => $customerId]);

        return $customerId ? redirect()->route('admin.users.show', $customerId) : redirect()->route('admin.users.index');
    }
}
