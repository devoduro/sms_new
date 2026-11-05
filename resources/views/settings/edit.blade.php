@extends('layouts.app')
@section('title', 'Settings & API')

@section('content')
<div class="page-head">
    <div><h1>Settings &amp; API</h1><p>Connect your mNotify account and choose between sandbox and live sending.</p></div>
</div>

<div class="grid side">
    <div class="stack">
        <form method="post" action="{{ route('settings.update') }}" class="card" data-once>
            @csrf
            <div class="card-title"><span class="step">mNotify connection</span>
                @if ($hasKey)<span class="badge ok">API key saved</span>@else<span class="badge warn">No API key</span>@endif</div>

            <div class="field">
                <label for="key">API key</label>
                <input id="key" type="password" name="mnotify_api_key" autocomplete="off" placeholder="{{ $keyHint ? 'Saved: ' . $keyHint . ' — leave blank to keep' : 'Paste your mNotify API key' }}">
                <div class="hint">Find it in your mNotify dashboard under API. @if ($keyFromEnv) Currently read from the <code>.env</code> file (<code>MNOTIFY_API_KEY</code>); saving one here overrides it.@endif</div>
                @error('mnotify_api_key')<div class="error">{{ $message }}</div>@enderror
            </div>
            @if ($hasKey && !$keyFromEnv)
                <label class="check" style="margin-bottom:16px"><input type="checkbox" name="clear_key" value="1"> Remove the saved key</label>
            @endif

            <div class="field">
                <label>Sending mode</label>
                <label class="check" style="margin-bottom:8px"><input type="radio" name="sandbox_mode" value="1" @checked($sandbox)>
                    <span><b>Sandbox</b> — simulate sending. Nothing is sent and no credit is used. Great for trying things out.</span></label>
                <label class="check"><input type="radio" name="sandbox_mode" value="0" @checked(!$sandbox)>
                    <span><b>Live</b> — messages go through mNotify to real phones and use your SMS credit.</span></label>
            </div>
            <div class="row">
                <button class="btn primary" type="submit">Save settings</button>
            </div>
        </form>

        <div class="card">
            <div class="card-title"><span class="step">Test the connection</span></div>
            <p class="muted" style="margin-bottom:14px">Asks mNotify for your SMS balance. No message is sent and no credit is used.</p>
            <form method="post" action="{{ route('settings.test') }}" data-once>@csrf<button class="btn" type="submit" @disabled(!$hasKey)><i class="bi bi-plug"></i> Check balance</button></form>
        </div>
    </div>

    <div class="stack">
        <div class="card" style="margin-top:0">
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
