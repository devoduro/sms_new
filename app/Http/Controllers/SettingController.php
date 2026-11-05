<?php

namespace App\Http\Controllers;

use App\Models\Setting;
use App\Services\MNotifyClient;
use Illuminate\Http\Request;
use Illuminate\Support\Facades\Cache;

class SettingController extends Controller
{
    public function edit(MNotifyClient $client)
    {
        return view('settings.edit', [
            'hasKey' => $client->hasKey(),
            'keyFromEnv' => !Setting::get('mnotify_api_key') && config('services.mnotify.api_key'),
            'keyHint' => $client->apiKey() ? '••••••••' . substr($client->apiKey(), -4) : null,
            'sandbox' => $client->isSandbox(),
            'schedulerLast' => Cache::get('scheduler.last_run'),
        ]);
    }

    public function update(Request $request)
    {
        $data = $request->validate([
            'mnotify_api_key' => ['nullable', 'string', 'max:255'],
            'clear_key' => ['nullable', 'boolean'],
            'sandbox_mode' => ['required', 'in:0,1'],
        ]);

        if ($request->boolean('clear_key')) {
            Setting::put('mnotify_api_key', null);
        } elseif (filled($data['mnotify_api_key'] ?? null)) {
            Setting::put('mnotify_api_key', trim($data['mnotify_api_key']));
        }
        Setting::put('sandbox_mode', $data['sandbox_mode']);
        Cache::forget('mnotify.balance');

        $this->flash($data['sandbox_mode'] === '1' ? 'Saved. Sandbox mode is ON: no real SMS will be sent.' : 'Saved. Live mode is ON: messages will be sent through mNotify and use credit.', $data['sandbox_mode'] === '1' ? 'success' : 'warning');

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
