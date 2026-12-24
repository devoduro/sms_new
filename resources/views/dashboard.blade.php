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
        <div class="alert warn"><i class="bi bi-exclamation-triangle"></i> <div>mNotify check failed: {{ ucfirst($balance['error']) }}
            <form method="post" action="{{ route('admin.settings.test') }}" style="display:inline" data-once>@csrf<button class="btn sm" type="submit" style="margin-left:6px"><i class="bi bi-arrow-repeat"></i> Check again</button></form></div></div>
    @elseif (!$balance)
        <div class="alert"><i class="bi bi-key"></i> Add your mNotify API key in <a href="{{ route('admin.settings') }}">Settings</a> to see your balance and send live messages.</div>
    @elseif ($balance['sms'] + $balance['bonus'] < 100)
        <div class="alert warn"><i class="bi bi-exclamation-triangle"></i> Your mNotify balance is low ({{ number_format($balance['sms'] + $balance['bonus']) }} credits). Customers' messages will fail until you top it up.</div>
    @endif

    @if ($owner['to_review'])
        <div class="alert warn"><i class="bi bi-fingerprint"></i> {{ $owner['to_review'] }} sender ID {{ $owner['to_review'] === 1 ? 'request is' : 'requests are' }} waiting for your approval. <a href="{{ route('sender-ids.index') }}">Review</a></div>
    @endif
@endif

{{-- Most numbers here move with the balance, so the page reloads itself when the balance changes (js/app.js). --}}
<div class="period-bar" data-reload-on-balance>
    <nav class="pill-tabs" aria-label="Period">
        @foreach (\App\Services\DashboardMetrics::PERIODS as $p)
            <a href="{{ route('dashboard', ['days' => $p]) }}" class="{{ $p === $days ? 'active' : '' }}" @if ($p === $days) aria-current="page" @endif>Last {{ $p }} days</a>
        @endforeach
    </nav>
    <span class="muted small">Arrows compare with the {{ $days }} days before.</span>
</div>

@if ($owner)
    @php
        $bms = $balance && $balance['ok'] ? $balance['sms'] + $balance['bonus'] : null;
        $held = $owner['credits_outstanding'];
    @endphp
    <div class="grid cols-4 kpis">
        <x-kpi color="green" icon="bi-cash-coin" label="Revenue (GHS)" :value="number_format($owner['period_revenue'], 2)" :change="$owner['revenue_change']" :sub="number_format($owner['revenue'], 2) . ' all time'" :href="route('admin.orders.index')" />
        <x-kpi color="blue" icon="bi-people" label="Customers" :value="number_format($owner['users'])" :sub="number_format($owner['new_users']) . ' new, ' . number_format($owner['active_users']) . ' sent messages'" :href="route('admin.users.index')" />
        <x-kpi color="orange" icon="bi-hourglass-split" label="Awaiting payment" :value="number_format($owner['open_orders'])" :sub="number_format($owner['period_orders']) . ' paid this period'" :href="route('admin.orders.index', ['status' => 'processing'])" />
        <x-kpi :color="$bms !== null && $bms < $held ? 'red' : 'purple'" icon="bi-wallet2" label="Credits held by customers" :value="number_format($held)" :sub="$bms === null ? 'mNotify balance unknown' : 'mNotify balance ' . number_format($bms)" />
        <x-kpi color="blue" icon="bi-chat-text" label="Messages sent" :value="number_format($m['sent'])" :change="$m['sent_change']" sub="everyone's" />
        <x-kpi color="green" icon="bi-check2-all" label="Delivery rate" :value="$m['rate'] === null ? '—' : $m['rate'] . '%'" :change="$m['rate_change']" unit=" pts" sub="of confirmed messages" />
        <x-kpi color="orange" icon="bi-send" label="Credits used" :value="number_format($m['credits'])" :change="$m['credits_change']" sub="everyone's" />
        <x-kpi :color="$m['delivery']['Failed'] ? 'red' : 'slate'" icon="bi-x-circle" label="Failed messages" :value="number_format($m['delivery']['Failed'])" sub="this period" />
    </div>
@else
    <div class="card credit-card">
        <div><div class="muted small" style="font-weight:700;letter-spacing:.06em">YOUR SMS CREDITS</div>
            <div class="figure" style="font-size:32px;font-weight:700">{{ number_format(auth()->user()->credits) }}</div>
            @if ($customer['days_left'] !== null)
                <div class="muted small">{{ $customer['days_left'] < 1 ? 'Less than a day left at your current pace' : 'About ' . number_format($customer['days_left']) . ' ' . \Illuminate\Support\Str::plural('day', $customer['days_left']) . ' left at your current pace' }}</div>
            @endif
        </div>
        <a class="btn primary lg" href="{{ route('billing') }}"><i class="bi bi-wallet2"></i> Buy credits</a>
    </div>
    <div class="grid cols-4 kpis">
        <x-kpi color="blue" icon="bi-chat-text" label="Messages sent" :value="number_format($m['sent'])" :change="$m['sent_change']" :sub="number_format($stats['messages']) . ' all time'" :href="route('campaigns.index')" />
        <x-kpi color="green" icon="bi-check2-all" label="Delivery rate" :value="$m['rate'] === null ? '—' : $m['rate'] . '%'" :change="$m['rate_change']" unit=" pts" sub="of confirmed messages" />
        <x-kpi color="orange" icon="bi-send" label="Credits used" :value="number_format($m['credits'])" :change="$m['credits_change']" :sub="number_format($stats['credits']) . ' all time'" />
        <x-kpi color="slate" icon="bi-people" label="Contacts" :value="number_format($stats['contacts'])" :sub="number_format($customer['new_contacts']) . ' added this period'" :href="route('contacts.index')" />
    </div>
@endif

@php
    $total = array_sum($delivery);
    $colors = ['Delivered' => '#0f9d78', 'Submitted' => '#3b87d0', 'Failed' => '#d64545', 'Pending' => '#d18a1b'];
    $hints = ['Delivered' => 'reached the phone', 'Submitted' => 'waiting for a report', 'Failed' => 'not delivered', 'Pending' => 'not sent yet'];
@endphp
<div class="grid side">
    <div class="card">
        <div class="card-title"><h2>{{ $owner ? 'Messages per day, all customers' : 'Messages per day' }}</h2><a href="{{ route('reports') }}" class="btn sm">{{ $owner ? 'Your reports' : 'Full report' }}</a></div>
        @if ($total)
            <div class="legend" style="margin-bottom:12px">
                @foreach (['Delivered', 'Submitted', 'Failed'] as $k)<span><i class="dot" style="background:{{ $colors[$k] }}"></i>{{ $k }}</span>@endforeach
            </div>
            <div class="chart-box" style="height:260px"><canvas id="daily" role="img" aria-label="Messages per day by delivery status"></canvas></div>
            <details class="chart-table"><summary>Show as a table</summary>
                <div class="table-wrap"><table>
                    <thead><tr><th>Day</th><th class="right">Delivered</th><th class="right">Submitted</th><th class="right">Failed</th></tr></thead>
                    <tbody>
                    @foreach ($m['chart']['labels'] as $i => $label)
                        @if ($m['chart']['delivered'][$i] + $m['chart']['submitted'][$i] + $m['chart']['failed'][$i])
                            <tr><td>{{ $label }}</td><td class="right mono">{{ number_format($m['chart']['delivered'][$i]) }}</td><td class="right mono">{{ number_format($m['chart']['submitted'][$i]) }}</td><td class="right mono">{{ number_format($m['chart']['failed'][$i]) }}</td></tr>
                        @endif
                    @endforeach
                    </tbody>
                </table></div>
            </details>
        @else
            <div class="empty"><i class="bi bi-bar-chart"></i>@if ($owner || $stats['campaigns'])<strong>No messages in the last {{ $days }} days</strong>Try a longer period above.@else<strong>No messages yet</strong>Your daily activity appears after your first send.@endif</div>
        @endif
    </div>

    <div class="card" style="margin-top:0">
        <div class="card-title"><h2>Delivery breakdown</h2></div>
        @if ($total)
            <div class="split" aria-hidden="true">
                @foreach ($delivery as $k => $n)@if ($n)<span style="flex:{{ $n }};background:{{ $colors[$k] }}"></span>@endif @endforeach
            </div>
            <ul class="split-list">
                @foreach ($delivery as $k => $n)
                    <li><i class="dot" style="background:{{ $colors[$k] }}"></i><div><b>{{ $k }}</b><small>{{ $hints[$k] }}</small></div><span class="mono">{{ number_format($n) }}</span><span class="muted mono pct">{{ $n && $n / $total < 0.001 ? '<0.1' : number_format($n / $total * 100, 1) }}%</span></li>
                @endforeach
            </ul>
            <p class="muted small" style="margin-top:14px">{{ number_format($total) }} messages in the last {{ $days }} days.</p>
        @else
            <div class="empty"><i class="bi bi-pie-chart"></i>Nothing to break down for this period.</div>
        @endif
    </div>
</div>

@if ($owner)
    <div class="grid side" style="margin-top:18px">
        <div class="card">
            <div class="card-title"><h2>Revenue per day (GHS)</h2></div>
            @if ($owner['period_revenue'] > 0)
                <div class="chart-box" style="height:220px"><canvas id="revenue" role="img" aria-label="Revenue per day in Ghana cedis"></canvas></div>
                <details class="chart-table"><summary>Show as a table</summary>
                    <div class="table-wrap"><table><thead><tr><th>Day</th><th class="right">Revenue (GHS)</th></tr></thead><tbody>
                    @foreach ($owner['revenue_series'] as $i => $v)@if ($v)<tr><td>{{ $m['chart']['labels'][$i] }}</td><td class="right mono">{{ number_format($v, 2) }}</td></tr>@endif @endforeach
                    </tbody></table></div>
                </details>
            @else
                <div class="empty"><i class="bi bi-cash-coin"></i><strong>No paid orders in the last {{ $days }} days</strong>Simulated payments are not counted.</div>
            @endif
        </div>
        <div class="card" style="margin-top:0">
            <div class="card-title"><h2>Top customers</h2></div>
            @if ($owner['top']->isEmpty())
                <div class="empty"><i class="bi bi-trophy"></i>No customer has sent messages in this period.</div>
            @else
                <div class="table-wrap"><table>
                    <thead><tr><th>Customer</th><th class="right">Sent</th><th class="right">Credits used</th></tr></thead>
                    <tbody>
                    @foreach ($owner['top'] as $t)
                        <tr><td><a href="{{ route('admin.users.show', $t->user_id) }}"><b>{{ $t->user->name }}</b></a></td><td class="right mono">{{ number_format($t->sent) }}</td><td class="right mono">{{ number_format($t->used) }}</td></tr>
                    @endforeach
                    </tbody>
                </table></div>
            @endif
        </div>
    </div>
@endif

<div class="grid side" style="margin-top:18px">
    <div class="card">
        <div class="card-title"><h2>{{ $owner ? 'Your recent campaigns' : 'Recent campaigns' }}</h2><a href="{{ route('campaigns.index') }}" class="btn sm">View all</a></div>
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
                            <td><span class="badge {{ $s->status_class }}">{{ $s->status_label }}</span></td></tr>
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

@if ($total || ($owner['period_revenue'] ?? 0) > 0)
@push('scripts')
<script src="https://cdnjs.cloudflare.com/ajax/libs/Chart.js/4.4.1/chart.umd.min.js"></script>
<script>
(function () {
    Chart.defaults.font.family = 'Inter, system-ui, sans-serif';
    Chart.defaults.color = '#64748b';
    const labels = @json($m['chart']['labels']);
    const options = (stacked, extra) => ({
        maintainAspectRatio: false,
        interaction: { mode: 'index', intersect: false },
        scales: {
            x: { stacked, grid: { display: false }, ticks: { maxRotation: 0, autoSkipPadding: 18 } },
            y: { stacked, beginAtZero: true, border: { display: false }, grid: { color: '#e2e8f0' }, ticks: { precision: 0, maxTicksLimit: 6 } },
        },
        plugins: { legend: { display: false }, tooltip: extra || {} },
    });
    const bar = (label, data, color) => ({ label, data, backgroundColor: color, maxBarThickness: 22, borderRadius: 3 });

    const daily = document.getElementById('daily');
    if (daily) new Chart(daily, { type: 'bar', data: { labels, datasets: [
        bar('Delivered', @json($m['chart']['delivered']), '{{ $colors['Delivered'] }}'),
        bar('Submitted', @json($m['chart']['submitted']), '{{ $colors['Submitted'] }}'),
        bar('Failed', @json($m['chart']['failed']), '{{ $colors['Failed'] }}'),
    ] }, options: options(true) });

    const revenue = document.getElementById('revenue');
    if (revenue) new Chart(revenue, { type: 'bar', data: { labels, datasets: [bar('Revenue', @json($owner['revenue_series'] ?? []), '#3b87d0')] },
        options: options(false, { callbacks: { label: c => 'GHS ' + c.parsed.y.toLocaleString(undefined, { minimumFractionDigits: 2 }) } }) });
})();
</script>
@endpush
@endif
