@extends('layouts.app')
@section('title', 'Import from BMS')

@section('content')
<div class="page-head">
    <div><h1>Import from BMS</h1><p>Copy what is already on your BMS / mNotify account into this app: groups and contacts, message templates, sender IDs and past messages. Nothing is sent and nothing on mNotify is changed.</p></div>
</div>

@if (!$hasKey)
    <div class="alert bad"><i class="bi bi-key"></i> No mNotify API key found. Add <code>MNOTIFY_API_KEY</code> to <code>.env</code> or save one in <a href="{{ route('admin.settings') }}">Settings</a>.</div>
@elseif ($balance)
    <div class="alert ok"><i class="bi bi-plug"></i> Connected to mNotify. SMS balance: <b>{{ number_format($balance['sms']) }}</b>@if ($balance['bonus']) (+{{ number_format($balance['bonus']) }} bonus)@endif.</div>
@else
    <div class="alert warn"><i class="bi bi-exclamation-triangle"></i> Could not reach mNotify with the saved key. Check the key in Settings.</div>
@endif

<div class="grid side">
    <form method="post" action="{{ route('admin.import.run') }}" class="card" data-once data-confirm-title="Start import" data-confirm="Import from your BMS account now? Contacts that already exist here are updated, not duplicated. Large accounts can take a few minutes, so please keep this page open.">
        @csrf
        @error('contacts')<div class="alert bad">{{ $message }}</div>@enderror
        <div class="card-title"><span class="step">What to import</span></div>

        <label class="check" style="margin-bottom:12px"><input type="checkbox" name="contacts" value="1" checked>
            <span><b>Groups and contacts</b><div class="muted small" style="font-weight:400">Every group with its contacts (name, phone, email). {{ number_format($known['contacts']) }} contacts here now.</div></span></label>
        <label class="check" style="margin-bottom:12px"><input type="checkbox" name="templates" value="1" checked>
            <span><b>Message templates</b></span></label>
        <label class="check" style="margin-bottom:16px"><input type="checkbox" name="senders" value="1" checked>
            <span><b>Sender IDs</b><div class="muted small" style="font-weight:400">mNotify can't list them, so each name seen in the message history (and any you add below) is looked up and its status saved.</div></span></label>

        <div class="field">
            <label for="extra_senders">Other sender IDs to look up <span class="muted">(optional, one per line)</span></label>
            <textarea id="extra_senders" name="extra_senders" style="min-height:70px" placeholder="MyBrand">{{ old('extra_senders') }}</textarea>
        </div>
        <div class="field">
            <label for="history_days">Message history</label>
            <select id="history_days" name="history_days" style="max-width:260px">
                @foreach ([0 => 'Do not import history', 30 => 'Last 30 days', 90 => 'Last 90 days', 180 => 'Last 6 months', 365 => 'Last 12 months'] as $d => $l)<option value="{{ $d }}" @selected((int) old('history_days', 30) === $d)>{{ $l }}</option>@endforeach
            </select>
            <div class="hint">Past messages appear in Campaign Reports as “Imported” campaigns. They cost no credits here. This can be thousands of rows.</div>
        </div>
        <button class="btn primary lg" type="submit"><i class="bi bi-cloud-download"></i> Import now</button>
    </form>

    <div class="stack">
        @if ($log)
            <div class="card" style="margin-top:0">
                <div class="card-title"><span class="step">Last import</span></div>
                <div style="max-height:380px;overflow:auto;font-size:13px">
                    @foreach ($log as $line)<div class="muted" style="padding:2px 0;border-bottom:1px solid var(--line)">{{ $line }}</div>@endforeach
                </div>
            </div>
        @endif
        <div class="card" @if (!$log) style="margin-top:0" @endif>
            <div class="card-title"><span class="step">Good to know</span></div>
            <ul class="muted" style="margin:0;padding-left:18px">
                <li>Imported data goes into <b>your owner account</b>. Customers have their own separate address books.</li>
                <li>It is safe to run again: matching contacts and templates are updated, imported messages are not duplicated.</li>
                <li>Command line: <code>php artisan bms:import --history=90</code></li>
            </ul>
        </div>
    </div>
</div>
@endsection
