@extends('layouts.app')
@section('title', 'Dashboard')

@section('content')
<div class="page-head">
    <div>
        <h1>Dashboard</h1>
        <p>Welcome, {{ auth()->user()->name }}. Here is what is happening with your account.</p>
    </div>
    <div class="actions">
        <a class="btn" href="{{ route('contacts.import') }}"><i class="bi bi-upload"></i> Import contacts</a>
        <a class="btn primary" href="{{ route('send') }}"><i class="bi bi-send"></i> Send SMS</a>
    </div>
</div>

@if (auth()->user()->isAdmin())
    @if ($balance && !$balance['ok'])
        <div class="alert warn"><i class="bi bi-exclamation-triangle"></i> Could not read your mNotify balance: {{ $balance['error'] }}</div>
    @elseif (!$balance)
        <div class="alert"><i class="bi bi-key"></i> Add your mNotify API key in <a href="{{ route('admin.settings') }}">Settings</a> to see your balance and send live messages.</div>
    @elseif ($balance['sms'] + $balance['bonus'] < 100)
        <div class="alert warn"><i class="bi bi-exclamation-triangle"></i> Your mNotify balance is low ({{ number_format($balance['sms'] + $balance['bonus']) }} credits). Customers' messages will fail until you top it up.</div>
    @endif

    @if ($owner)
        <div class="grid cols-4" style="margin-bottom:18px">
            <a class="card stat" href="{{ route('admin.users.index') }}" style="color:inherit;text-decoration:none"><div><div class="label">Customers</div><div class="value">{{ number_format($owner['users']) }}</div></div><div class="ico"><i class="bi bi-people"></i></div></a>
            <a class="card stat" href="{{ route('admin.orders.index') }}" style="color:inherit;text-decoration:none"><div><div class="label">Revenue (GHS)</div><div class="value">{{ number_format($owner['revenue'], 2) }}</div></div><div class="ico"><i class="bi bi-cash-coin"></i></div></a>
            <a class="card stat" href="{{ route('admin.orders.index', ['status' => 'processing']) }}" style="color:inherit;text-decoration:none"><div><div class="label">Awaiting payment</div><div class="value">{{ number_format($owner['open_orders']) }}</div></div><div class="ico"><i class="bi bi-hourglass-split"></i></div></a>
            <div class="card stat"><div><div class="label">Credits held by customers</div><div class="value">{{ number_format($owner['credits_outstanding']) }}</div></div><div class="ico"><i class="bi bi-wallet2"></i></div></div>
        </div>
    @endif
@else
    <div class="card" style="margin-bottom:18px;display:flex;align-items:center;justify-content:space-between;gap:16px;flex-wrap:wrap">
        <div><div class="muted small" style="font-weight:700;letter-spacing:.06em">YOUR SMS CREDITS</div>
            <div style="font-size:32px;font-weight:700">{{ number_format(auth()->user()->credits) }}</div></div>
        <a class="btn primary lg" href="{{ route('billing') }}"><i class="bi bi-wallet2"></i> Buy credits</a>
    </div>
@endif

<div class="grid side">
    <div class="grid cols-2">
        <div class="card stat"><div><div class="label">Total SMS Campaigns</div><div class="value">{{ number_format($stats['campaigns']) }}</div></div><div class="ico"><i class="bi bi-activity"></i></div></div>
        <div class="card stat"><div><div class="label">Messages Sent</div><div class="value">{{ number_format($stats['messages']) }}</div></div><div class="ico"><i class="bi bi-chat-text"></i></div></div>
        <div class="card stat"><div><div class="label">SMS Credits Used</div><div class="value">{{ number_format($stats['credits']) }}</div></div><div class="ico"><i class="bi bi-send"></i></div></div>
        <div class="card stat"><div><div class="label">Contacts</div><div class="value">{{ number_format($stats['contacts']) }}</div></div><div class="ico"><i class="bi bi-people"></i></div></div>
    </div>

    <div class="card" style="margin-top:0">
        <div class="card-title"><h2>Summary Delivery Statistics</h2></div>
        @php $total = array_sum($delivery); @endphp
        @if ($total)
            <div class="legend" style="margin-bottom:14px">
                <span><i class="dot" style="background:#2dd4bf"></i>Delivered</span>
                <span><i class="dot" style="background:#3b82f6"></i>Submitted</span>
                <span><i class="dot" style="background:#ef4444"></i>Failed</span>
                <span><i class="dot" style="background:#f59e0b"></i>Pending</span>
            </div>
            <div class="donut-wrap">
                <canvas id="donut" width="260" height="260"></canvas>
                <div class="donut-center"><span class="muted small">Total messages</span><b>{{ number_format($total) }}</b></div>
            </div>
        @else
            <div class="empty"><i class="bi bi-pie-chart"></i><strong>No messages yet</strong>Delivery statistics appear after your first send.</div>
        @endif
    </div>
</div>

<div class="grid side" style="margin-top:18px">
    <div class="card">
        <div class="card-title"><h2>Recent campaigns</h2><a href="{{ route('campaigns.index') }}" class="btn sm">View all</a></div>
        @if ($recent->isEmpty())
            <div class="empty"><i class="bi bi-inbox"></i><strong>Nothing sent yet</strong>Your campaigns will be listed here.</div>
        @else
            <div class="table-wrap"><table>
                <thead><tr><th>Campaign</th><th>Sender</th><th class="right">Recipients</th><th>Status</th><th>When</th></tr></thead>
                <tbody>
                @foreach ($recent as $c)
                    <tr>
                        <td><a href="{{ route('campaigns.show', $c) }}"><b>{{ \Illuminate\Support\Str::limit($c->name, 38) }}</b></a>@if ($c->is_test) <span class="badge warn">test</span>@endif</td>
                        <td>{{ $c->sender_id }}</td>
                        <td class="right mono">{{ number_format($c->total_recipients) }}</td>
                        <td><span class="badge {{ \App\Models\Campaign::STATUS_CLASSES[$c->status] ?? 'muted' }}">{{ ucfirst($c->status) }}</span></td>
                        <td class="muted nowrap">{{ $c->created_at->diffForHumans() }}</td>
                    </tr>
                @endforeach
                </tbody>
            </table></div>
        @endif
    </div>

    <div class="stack">
        <div class="card" style="margin-top:0">
            <div class="card-title"><h2>Sender IDs</h2><a href="{{ route('sender-ids.index') }}" class="btn sm">Manage</a></div>
            @if ($senders->isEmpty())
                <div class="empty"><i class="bi bi-fingerprint"></i><strong>No sender ID</strong><a href="{{ route('sender-ids.index') }}">Add one</a> to start sending.</div>
            @else
                <table>
                    <thead><tr><th>Name</th><th>Status</th></tr></thead>
                    <tbody>
                    @foreach ($senders as $s)
                        <tr><td><b>{{ $s->name }}</b>@if ($s->is_default) <span class="tag">default</span>@endif</td>
                            <td><span class="badge {{ ['approved' => 'ok', 'pending' => 'warn', 'rejected' => 'bad'][$s->status] ?? 'muted' }}">{{ ucfirst($s->status) }}</span></td></tr>
                    @endforeach
                    </tbody>
                </table>
            @endif
        </div>

        <div class="card">
            <div class="card-title"><h2>Upcoming scheduled</h2></div>
            @forelse ($scheduled as $c)
                <div class="row" style="justify-content:space-between;padding:8px 0;border-bottom:1px solid var(--line)">
                    <a href="{{ route('campaigns.show', $c) }}"><b>{{ \Illuminate\Support\Str::limit($c->name, 26) }}</b></a>
                    <span class="muted small">{{ $c->scheduled_at->format('d M, H:i') }}</span>
                </div>
            @empty
                <p class="muted">Nothing scheduled.</p>
            @endforelse
        </div>
    </div>
</div>
@endsection

@if (array_sum($delivery))
@push('scripts')
<script src="https://cdnjs.cloudflare.com/ajax/libs/Chart.js/4.4.1/chart.umd.min.js"></script>
<script>
new Chart(document.getElementById('donut'), {
    type: 'doughnut',
    data: {
        labels: @json(array_keys($delivery)),
        datasets: [{ data: @json(array_values($delivery)), backgroundColor: ['#2dd4bf', '#3b82f6', '#ef4444', '#f59e0b'], borderWidth: 0 }]
    },
    options: { cutout: '72%', plugins: { legend: { display: false } } }
});
</script>
@endpush
@endif
