<!doctype html>
<html lang="en">
<head>
    <meta charset="utf-8">
    <meta name="viewport" content="width=device-width, initial-scale=1">
    <meta name="csrf-token" content="{{ csrf_token() }}">
    <title>@yield('title', 'Dashboard') · {{ config('app.name') }}</title>
    <link rel="preconnect" href="https://fonts.googleapis.com">
    <link rel="stylesheet" href="https://fonts.googleapis.com/css2?family=DM+Sans:wght@400;500;700&display=swap">
    <link rel="stylesheet" href="https://cdn.jsdelivr.net/npm/bootstrap-icons@1.11.3/font/bootstrap-icons.min.css">
    <link rel="stylesheet" href="{{ asset('css/app.css') }}?v={{ filemtime(public_path('css/app.css')) }}">
    @stack('head')
</head>
<body class="{{ session()->has('impersonator_id') ? 'impersonating' : '' }}">
@if (session()->has('impersonator_id'))
    <div class="impersonation-bar">
        <span><i class="bi bi-person-badge"></i> You are viewing as <b>{{ auth()->user()->name }}</b> ({{ auth()->user()->email }}). Anything you do here happens in their account.</span>
        <form method="post" action="{{ route('impersonate.leave') }}">@csrf<button type="submit" class="btn sm">Return to my account</button></form>
    </div>
@endif
@php
    $user = auth()->user();
    $isAdmin = $user->isAdmin();
    $nav = [
        ['dashboard', 'Dashboard', 'bi-speedometer2', 'dashboard'],
        ['label', 'Messaging'],
        ['send', 'Send SMS', 'bi-send', 'send'],
        ['file-sms', 'Excel / File SMS', 'bi-file-earmark-spreadsheet', 'file-sms*'],
        ['campaigns.index', 'Scheduled', 'bi-clock-history', 'campaigns.scheduled', ['status' => 'scheduled'], $scheduledCount ?? 0],
        ['templates.index', 'Templates', 'bi-card-text', 'templates*'],
        ['label', 'Contacts'],
        ['contacts.index', 'Contacts', 'bi-person-lines-fill', 'contacts*'],
        ['groups.index', 'Groups', 'bi-collection', 'groups*'],
        ['label', 'Account'],
        ['billing', 'Buy Credits', 'bi-wallet2', 'credits*'],
        ['sender-ids.index', 'Sender IDs', 'bi-fingerprint', 'sender-ids*', [], $pendingSenders ?? 0],
        ['campaigns.index', 'Campaign Reports', 'bi-bar-chart-line', 'campaigns*'],
        ['reports', 'SMS Graphical Report', 'bi-graph-up', 'reports'],
    ];
    if ($isAdmin) {
        $nav = array_merge($nav, [
            ['label', 'Owner'],
            ['admin.users.index', 'Users', 'bi-people', 'admin/users*'],
            ['admin.orders.index', 'Orders & Payments', 'bi-receipt', 'admin/orders*'],
            ['admin.bundles.index', 'Credit Bundles', 'bi-box-seam', 'admin/bundles*'],
            ['admin.import', 'Import from BMS', 'bi-cloud-download', 'admin/import'],
            ['admin.settings', 'Settings & API', 'bi-gear', 'admin/settings'],
        ]);
    }
    $initials = collect(preg_split('/\s+/', trim($user->name)))->take(2)->map(fn ($w) => mb_strtoupper(mb_substr($w, 0, 1)))->implode('');
@endphp

<aside class="sidebar" id="sidebar">
    <div class="brand">
        <div class="brand-badge">{{ $initials }}</div>
        <div class="brand-name">{{ config('app.name') }}</div>
    </div>
    <nav class="nav">
        @foreach ($nav as $item)
            @if ($item[0] === 'label')
                <div class="nav-label">{{ $item[1] }}</div>
                @continue
            @endif
            @php
                $isScheduled = ($item[3] ?? '') === 'campaigns.scheduled';
                $isReports = $item[0] === 'campaigns.index' && !$isScheduled;
                $active = $isScheduled
                    ? request()->routeIs('campaigns.index') && request('status') === 'scheduled'
                    : ($isReports
                        ? request()->routeIs('campaigns.*') && request('status') !== 'scheduled'
                        : request()->routeIs($item[3]) || request()->is($item[3]));
            @endphp
            <a href="{{ route($item[0], $item[4] ?? []) }}" class="{{ $active ? 'active' : '' }}">
                <i class="bi {{ $item[2] }}"></i> {{ $item[1] }}
                @if (!empty($item[5]))<span class="pill">{{ $item[5] }}</span>@endif
            </a>
        @endforeach
    </nav>
</aside>

<div class="main">
    <header class="topbar">
        <button class="icon-btn" type="button" onclick="document.getElementById('sidebar').classList.toggle('open')" aria-label="Menu"><i class="bi bi-list"></i></button>
        <div class="spacer"></div>
        @if ($sandbox)
            @if ($isAdmin)
                <a class="chip sandbox" href="{{ route('admin.settings') }}" title="No real SMS are sent and payments are simulated"><i class="bi bi-shield-check"></i> Sandbox</a>
            @else
                <span class="chip sandbox" title="Test mode: no real SMS are sent"><i class="bi bi-shield-check"></i> Test mode</span>
            @endif
        @elseif ($isAdmin)
            <span class="chip live"><i class="bi bi-broadcast"></i> Live</span>
        @endif
        @if ($isAdmin)
            <a class="chip" href="{{ route('admin.settings') }}" title="Master mNotify SMS balance (you are not charged credits)">
                <i class="bi bi-chat-dots"></i>
                @if ($balance && $balance['ok'])
                    SMS: {{ number_format($balance['sms']) }}@if ($balance['bonus']) <span class="muted">+{{ number_format($balance['bonus']) }}</span>@endif
                @else
                    SMS: —
                @endif
            </a>
        @else
            <a class="chip" href="{{ route('billing') }}" title="Your SMS credits. Click to buy more"><i class="bi bi-wallet2"></i> {{ number_format($user->credits) }} credits</a>
        @endif
        <div class="dropdown" id="userMenu">
            <button class="avatar" type="button" onclick="this.parentNode.classList.toggle('open')">{{ $initials }}</button>
            <div class="dropdown-menu">
                <div class="who"><b>{{ $user->name }}</b><div class="muted small">{{ $user->email }}</div></div>
                <a href="{{ route('profile') }}"><i class="bi bi-person"></i> Profile settings</a>
                @if ($isAdmin)<a href="{{ route('admin.settings') }}"><i class="bi bi-gear"></i> Settings &amp; API</a>@endif
                <form method="post" action="{{ route('logout') }}">@csrf<button type="submit"><i class="bi bi-box-arrow-right"></i> Sign out</button></form>
            </div>
        </div>
    </header>

    <main class="content">
        @yield('content')
    </main>
</div>

@if (session('toast'))
    <div class="toast {{ session('toast.type') }}" id="toast">
        <i class="bi {{ session('toast.type') === 'error' ? 'bi-x-circle' : (session('toast.type') === 'warning' ? 'bi-exclamation-triangle' : 'bi-check-circle') }}"></i>
        <div>{{ session('toast.message') }}</div>
        <button type="button" onclick="this.parentNode.remove()" aria-label="Close">&times;</button>
    </div>
@endif

<div class="modal-backdrop" id="confirmModal">
    <div class="modal" style="max-width:420px">
        <h2 id="confirmTitle">Are you sure?</h2>
        <p id="confirmBody" class="muted"></p>
        <div class="foot">
            <button type="button" class="btn" data-close>Cancel</button>
            <button type="button" class="btn primary" id="confirmYes">Yes, continue</button>
        </div>
    </div>
</div>

<script src="{{ asset('js/app.js') }}?v={{ filemtime(public_path('js/app.js')) }}"></script>
@stack('scripts')
</body>
</html>
