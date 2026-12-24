<?php

namespace App\Http\Controllers;

use App\Models\Setting;
use App\Services\MNotifyClient;
use App\Services\SenderVerifier;
use App\Services\SpesoClient;
use Illuminate\Http\Request;
use Illuminate\Support\Facades\Cache;

/** Owner-only: the master mNotify connection, sandbox/live mode, sign-up rules, payment status. */
class SettingController extends Controller
{
    public function edit(MNotifyClient $client, SpesoClient $speso)
    {
        return view('settings.edit', [
            'hasKey' => $client->hasKey(),
            'keyFromEnv' => !Setting::get('mnotify_api_key') && config('services.mnotify.api_key'),
            'keyHint' => $client->apiKey() ? '••••••••' . substr($client->apiKey(), -4) : null,
            'sandbox' => $client->isSandbox(),
            'schedulerLast' => Cache::get('scheduler.last_run'),
            'registrationOpen' => Setting::get('registration_open', '1') === '1',
            'signupBonus' => (int) Setting::get('signup_bonus', 0),
            'adminAlertPhone' => Setting::get('admin_alert_phone'),
            'topupRate' => app(\App\Services\OrderService::class)->topupRate(),
            'spesoConfigured' => $speso->configured(),
            'spesoSecret' => (bool) config('services.speso.webhook_secret'),
            'webhookUrl' => url('/api/webhooks/speso'),
            'callbackUrl' => config('services.speso.callback_url'),
        ]);
    }

    public function update(Request $request, SenderVerifier $verifier)
    {
        $data = $request->validate([
            'mnotify_api_key' => ['nullable', 'string', 'max:255'],
            'clear_key' => ['nullable', 'boolean'],
            'sandbox_mode' => ['required', 'in:0,1'],
            'registration_open' => ['nullable', 'boolean'],
            'signup_bonus' => ['nullable', 'integer', 'min:0', 'max:10000'],
            'topup_rate' => ['nullable', 'numeric', 'min:0.001', 'max:10'],
            'admin_alert_phone' => ['nullable', 'string', 'max:20', function ($a, $v, $fail) { if (filled($v) && !\App\Support\Phone::normalize($v)) { $fail('Enter a valid phone number.'); } }],
        ]);

        if ($request->boolean('clear_key')) {
            Setting::put('mnotify_api_key', null);
        } elseif (filled($data['mnotify_api_key'] ?? null)) {
            Setting::put('mnotify_api_key', trim($data['mnotify_api_key']));
        }
        Setting::put('sandbox_mode', $data['sandbox_mode']);
        Setting::put('registration_open', $request->boolean('registration_open') ? '1' : '0');
        Setting::put('admin_alert_phone', filled($data['admin_alert_phone'] ?? null) ? \App\Support\Phone::normalize($data['admin_alert_phone']) : null);
        Setting::put('signup_bonus', (string) ($data['signup_bonus'] ?? 0));
        if (filled($data['topup_rate'] ?? null)) {
            Setting::put('topup_rate', (string) $data['topup_rate']);
        }
        Cache::forget('mnotify.balance');

        // Going live: sender IDs saved while testing may never have existed at mNotify, so check them all now.
        if ($data['sandbox_mode'] === '0') {
            $r = $verifier->verifyAll();
            if ($r['checked'] > 0) {
                $this->flash("Live mode is ON. Verified {$r['checked']} sender ID(s) with mNotify: {$r['approved']} approved" . ($r['checked'] > $r['approved'] ? '; the rest cannot be used until mNotify approves them (see Sender IDs).' : '.'), $r['checked'] > $r['approved'] ? 'warning' : 'success');

                return back();
            }
        }

        $this->flash($data['sandbox_mode'] === '1'
            ? 'Saved. Sandbox mode is ON: no real SMS are sent and payments are simulated.'
            : 'Saved. Live mode is ON: messages go through mNotify and payments use real Mobile Money.', $data['sandbox_mode'] === '1' ? 'success' : 'warning');

        return back();
    }

    /** Checks the saved key by asking mNotify for the balance. Sends nothing. */
    public function test(MNotifyClient $client)
    {
        $bal = $client->balance(true);
        $bal['ok']
            ? $this->flash("Connected to mNotify. SMS balance: {$bal['sms']}" . ($bal['bonus'] ? " (+{$bal['bonus']} bonus)" : '') . '.')
            : $this->flash('mNotify check failed: ' . $bal['error'], 'error');

        return back();
    }
}
