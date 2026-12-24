<?php

namespace App\Http\Controllers;

use App\Models\SenderId;
use App\Models\User;
use App\Services\MNotifyClient;
use Illuminate\Http\Request;
use Illuminate\Support\Facades\Cache;
use Illuminate\Support\Facades\Hash;
use Illuminate\Support\Facades\Log;
use Illuminate\Support\Str;

/** Password reset by SMS code. Answers are the same whether or not an account exists, so it can't be used to find out who has one. */
class PasswordResetController extends Controller
{
    private const TTL_MINUTES = 10;
    private const MAX_TRIES = 5;

    public function showForgot()
    {
        return view('auth.forgot-password');
    }

    public function sendCode(Request $request, MNotifyClient $client)
    {
        $data = $request->validate(['login' => ['required', 'string', 'max:255']]);
        $sandboxCode = null;

        $user = User::findByLogin($data['login'])->first(fn (User $u) => $u->is_active && \App\Support\Phone::normalize($u->phone));
        if ($user && !Cache::has($this->key($user, 'sent'))) {
            $code = (string) random_int(100000, 999999);
            $sender = SenderId::systemSender();

            if (!$sender && !$client->isSandbox()) {
                Log::warning('Password reset code not sent: no approved sender ID to send it from.');
            } else {
                Cache::put($this->key($user, 'sent'), true, 60); // at most one text a minute per account
                Cache::put($this->key($user, 'code'), ['hash' => Hash::make($code), 'tries' => 0], now()->addMinutes(self::TTL_MINUTES));
                $r = $client->sendBatches([[
                    'recipients' => [\App\Support\Phone::normalize($user->phone)],
                    'message' => config('app.name') . " password reset code: {$code}. It expires in " . self::TTL_MINUTES . ' minutes. Ignore this if you did not ask for it.',
                    'sender' => $sender ?? 'SMS',
                ]])[0] ?? ['ok' => false, 'error' => 'no response'];
                if (!$r['ok']) {
                    Log::warning('Password reset SMS failed: ' . ($r['error'] ?? 'unknown'));
                }
                // Sandbox sends nothing, so show the code on screen to let the flow be tried locally.
                $sandboxCode = $client->isSandbox() ? $code : null;
            }
        }

        return redirect()->route('password.reset', ['login' => $data['login']])
            ->with('status', 'If that account has a phone number, we have texted it a 6-digit code.')
            ->with('sandbox_code', $sandboxCode);
    }

    public function showReset(Request $request)
    {
        return view('auth.reset-password', ['login' => $request->query('login', '')]);
    }

    public function reset(Request $request)
    {
        $data = $request->validate([
            'login' => ['required', 'string', 'max:255'],
            'code' => ['required', 'digits:6'],
            'password' => ['required', 'string', 'min:8', 'confirmed'],
        ]);
        $bad = fn () => back()->withInput($request->only('login'))->withErrors(['code' => 'That code is wrong or has expired. Ask for a new one.']);

        $user = User::findByLogin($data['login'])->first(fn (User $u) => $u->is_active && Cache::has($this->key($u, 'code')));
        if (!$user) {
            return $bad();
        }
        $entry = Cache::get($this->key($user, 'code'));
        if ($entry['tries'] >= self::MAX_TRIES) {
            Cache::forget($this->key($user, 'code'));

            return $bad();
        }
        if (!Hash::check($data['code'], $entry['hash'])) {
            Cache::put($this->key($user, 'code'), ['tries' => $entry['tries'] + 1] + $entry, now()->addMinutes(self::TTL_MINUTES));

            return $bad();
        }

        $user->forceFill(['password' => $data['password'], 'remember_token' => Str::random(60)])->save();
        Cache::forget($this->key($user, 'code'));

        return redirect()->route('login')->with('status', 'Password changed. You can sign in now.');
    }

    private function key(User $user, string $what): string
    {
        return "pwreset.{$what}.{$user->id}";
    }
}
