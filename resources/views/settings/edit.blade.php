@extends('layouts.app')
@section('title', 'Settings & API')

@section('content')
<div class="page-head">
    <div><h1>Settings &amp; API</h1><p>Your master mNotify connection, sandbox/live mode, sign-ups and payments.</p></div>
</div>

<div class="grid side">
    <div class="stack">
        <form method="post" action="{{ route('admin.settings.update') }}" class="card" data-once>
            @csrf
            <div class="card-title"><span class="step">mNotify (BMS) connection</span>
                @if ($hasKey)<span class="badge ok">API key saved</span>@else<span class="badge warn">No API key</span>@endif</div>

            <div class="field">
                <label for="key">API key</label>
                <input id="key" type="password" name="mnotify_api_key" autocomplete="off" placeholder="{{ $keyHint ? 'Saved: ' . $keyHint . ' — leave blank to keep' : 'Paste your mNotify API key' }}">
                <div class="hint">One master key serves every customer. @if ($keyFromEnv) Currently read from <code>.env</code> (<code>MNOTIFY_API_KEY</code>); saving one here overrides it.@endif</div>
                @error('mnotify_api_key')<div class="error">{{ $message }}</div>@enderror
            </div>
            @if ($hasKey && !$keyFromEnv)
                <label class="check" style="margin-bottom:16px"><input type="checkbox" name="clear_key" value="1"> Remove the saved key</label>
            @endif

            <div class="field">
                <label>Sending mode</label>
                <label class="check" style="margin-bottom:8px"><input type="radio" name="sandbox_mode" value="1" @checked($sandbox)>
                    <span><b>Sandbox</b> — nothing is sent and payments are simulated. Safe for trying things out.</span></label>
                <label class="check"><input type="radio" name="sandbox_mode" value="0" @checked(!$sandbox)>
                    <span><b>Live</b> — messages go through mNotify to real phones; customers pay with real Mobile Money.</span></label>
            </div>

            <div class="card-title" style="margin-top:24px"><span class="step">Sign-ups</span></div>
            <label class="check" style="margin-bottom:14px"><input type="checkbox" name="registration_open" value="1" @checked($registrationOpen)> Let people create their own account</label>
            <div class="field" style="max-width:260px">
                <label for="signup_bonus">Free credits for new accounts</label>
                <input id="signup_bonus" type="number" name="signup_bonus" min="0" max="10000" value="{{ old('signup_bonus', $signupBonus) }}">
                <div class="hint">0 means none. Each is a real credit you pay mNotify for.</div>
            </div>
            <div class="card-title" style="margin-top:24px"><span class="step">Sender ID approvals</span></div>
            <div class="field" style="max-width:260px">
                <label for="admin_alert_phone">Your phone for alerts</label>
                <input id="admin_alert_phone" type="text" name="admin_alert_phone" maxlength="20" value="{{ old('admin_alert_phone', $adminAlertPhone) }}" placeholder="024 000 0000">
                <div class="hint">You get an SMS here whenever a customer asks for a sender ID, with a link to approve or decline it.</div>
                @error('admin_alert_phone')<div class="error">{{ $message }}</div>@enderror
            </div>
            <div class="card-title" style="margin-top:24px"><span class="step">Top-ups</span></div>
            <div class="field" style="max-width:260px">
                <label for="topup_rate">Price per credit (GHS)</label>
                <input id="topup_rate" type="number" name="topup_rate" min="0.001" max="10" step="0.001" value="{{ old('topup_rate', $topupRate) }}">
                <div class="hint">Used when customers top up a custom amount.</div>
            </div>
            <button class="btn primary" type="submit">Save settings</button>
        </form>

        <div class="card">
            <div class="card-title"><span class="step">Test the connection</span></div>
            <p class="muted" style="margin-bottom:14px">Asks mNotify for your SMS balance. No message is sent and no credit is used.</p>
            <form method="post" action="{{ route('admin.settings.test') }}" data-once>@csrf<button class="btn" type="submit" @disabled(!$hasKey)><i class="bi bi-plug"></i> Check balance</button></form>
        </div>
    </div>

    <div class="stack">
        <div class="card" style="margin-top:0">
            <div class="card-title"><span class="step">Mobile Money payments (Speso)</span>
                @if ($spesoConfigured)<span class="badge ok">Configured</span>@else<span class="badge warn">No API key</span>@endif</div>
            <p class="muted">Keys live in <code>.env</code> (<code>SPESO_API_KEY</code>, <code>SPESO_WEBHOOK_SECRET</code>, <code>SPESO_CALLBACK_URL</code>) and are never shown here.</p>
            <ul class="muted" style="padding-left:18px">
                <li>Webhook secret: {!! $spesoSecret ? '<span class="badge ok">set</span>' : '<span class="badge bad">missing</span> — payments cannot be confirmed by webhook' !!}</li>
                <li>Webhook URL for this app: <code>{{ $webhookUrl }}</code></li>
                <li>Callback sent to Speso: <code>{{ $callbackUrl ?: 'not set' }}</code></li>
            </ul>
            @if (str_contains((string) $callbackUrl, '127.0.0.1') || str_contains((string) $callbackUrl, 'localhost'))
                <div class="alert warn" style="margin-bottom:0"><i class="bi bi-exclamation-triangle"></i> The callback points to this computer, so Speso can't reach it. Set <code>APP_URL</code> to your public https address when you deploy. Until then the app confirms payments by checking Speso directly.</div>
            @endif
        </div>

        <div class="card">
            <div class="card-title"><span class="step">Scheduled messages</span></div>
            <p class="muted">Scheduled campaigns are sent by a background task that must be running:</p>
            <pre style="background:var(--bg);padding:10px 12px;border-radius:10px;overflow-x:auto;margin:10px 0">php artisan schedule:work</pre>
            <p class="muted small">On a server, add a cron entry that runs <code>php artisan schedule:run</code> every minute instead.</p>
            <p style="margin-top:10px">
                @if ($schedulerLast)<span class="badge ok">Last run {{ \Illuminate\Support\Carbon::parse($schedulerLast)->diffForHumans() }}</span>
                @else<span class="badge warn">Scheduler has not run yet</span>@endif
            </p>
        </div>
    </div>
</div>
@endsection
