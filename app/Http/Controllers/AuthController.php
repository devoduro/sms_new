<?php

namespace App\Http\Controllers;

use App\Models\Setting;
use App\Models\User;
use App\Services\Wallet;
use Illuminate\Http\Request;
use Illuminate\Support\Facades\Auth;
use Illuminate\Support\Facades\Hash;

class AuthController extends Controller
{
    public function showLogin()
    {
        return view('auth.login', ['registration' => Setting::get('registration_open', '1') === '1']);
    }

    public function login(Request $request)
    {
        // The "email" field takes an email address or a phone number.
        $data = $request->validate(['email' => ['required', 'string', 'max:255'], 'password' => ['required']]);

        $matches = User::findByLogin($data['email']);
        $user = $matches->first(fn (User $u) => $u->is_active && Hash::check($data['password'], $u->password));

        if (!$user) {
            $inactive = $matches->contains(fn (User $u) => !$u->is_active && Hash::check($data['password'], $u->password));

            return back()->withInput($request->only('email'))->withErrors([
                'email' => $inactive ? 'This account has been deactivated. Please contact support.' : 'These credentials do not match our records.',
            ]);
        }
        Auth::login($user, $request->boolean('remember'));

        $request->session()->regenerate();

        return redirect()->intended(route('dashboard'));
    }

    public function showRegister()
    {
        abort_unless(Setting::get('registration_open', '1') === '1', 404);

        return view('auth.register', ['bonus' => (int) Setting::get('signup_bonus', 0)]);
    }

    public function register(Request $request, Wallet $wallet)
    {
        abort_unless(Setting::get('registration_open', '1') === '1', 404);

        $data = $request->validate([
            'name' => ['required', 'string', 'max:255'],
            'email' => ['required', 'email', 'max:255', 'unique:users,email'],
            'phone' => ['nullable', 'string', 'max:30'],
            'password' => ['required', 'string', 'min:8', 'confirmed'],
        ]);

        // Role and credits are never taken from the form.
        $user = User::create($data);

        if (($bonus = (int) Setting::get('signup_bonus', 0)) > 0) {
            $wallet->credit($user, $bonus, 'bonus', 'Welcome bonus');
        }

        Auth::login($user);
        $request->session()->regenerate();
        $this->flash('Welcome! Your account is ready.');

        return redirect()->route('dashboard');
    }

    public function logout(Request $request)
    {
        Auth::logout();
        $request->session()->invalidate();
        $request->session()->regenerateToken();

        return redirect()->route('login');
    }
}
