@extends('layouts.app')
@section('title', 'Visitors')

@section('content')
<div class="page-head">
    <div><h1>Visitors</h1><p>Who is using the portal. Your own visits and search-engine bots are not counted.</p></div>
    <a class="btn" href="{{ route('admin.activity') }}"><i class="bi bi-journal-text"></i> Activity log</a>
</div>

<nav class="pill-tabs" aria-label="Period" style="margin-bottom:16px">
    @foreach ($periods as $n => $label)<a href="{{ route('admin.visitors', ['days' => $n]) }}" class="{{ $days === $n ? 'active' : '' }}">{{ $label }}</a>@endforeach
</nav>

<div class="grid cols-4 kpis">
    <x-kpi color="green" icon="bi-broadcast" label="Online now" :value="number_format($online)" sub="last 5 minutes" />
    <x-kpi color="blue" icon="bi-people" label="Visitors" :value="number_format($visitors)" :change="$visitorsChange" />
    <x-kpi color="orange" icon="bi-window" label="Pages opened" :value="number_format($views)" :change="$viewsChange" />
    <x-kpi color="red" icon="bi-person-check" label="Customers seen" :value="number_format($customers)" sub="signed in" />
</div>

@if ($days > 1)
<div class="card" style="margin-bottom:18px">
    <div class="card-title"><h2>Visitors per day</h2></div>
    @if ($visitors)
        <div style="height:220px"><canvas id="perDay" role="img" aria-label="Visitors per day, {{ collect($labels)->combine($series)->map(fn ($n, $d) => "$d: $n")->implode(', ') }}"></canvas></div>
    @else
        <div class="empty"><i class="bi bi-people"></i><strong>No visitors yet</strong>Visits are recorded from now on.</div>
    @endif
</div>
@endif

@if ($visitors)
<div class="grid cols-4 kpis">
    @foreach ($tops as $title => $rows)
        <div class="card" style="margin:0">
            <div class="card-title"><h2>{{ $title }}</h2></div>
            @forelse ($rows as $r)
                <div class="topline"><span>{{ $title === 'Pages' ? '/' . ltrim($r->label, '/') : $r->label }}</span><b>{{ number_format($r->n) }}</b></div>
                <div class="progress" style="height:5px;margin-bottom:9px"><span style="width:{{ round(100 * $r->n / $visitors) }}%;background:var(--btn)"></span></div>
            @empty
                <p class="muted small">{{ $title === 'Came from' ? 'Nobody has followed a link from another website.' : 'Nothing yet.' }}</p>
            @endforelse
        </div>
    @endforeach
</div>
@endif

<div class="card">
    <div class="toolbar">
        <h2>Recent visitors</h2>
        <div class="pill-tabs">
            @foreach (['' => 'All', 'guests' => 'Not signed in', 'customers' => 'Customers', 'owner' => 'You', 'bots' => 'Bots'] as $key => $label)
                <a href="{{ route('admin.visitors', array_filter(['days' => $days, 'show' => $key])) }}" class="{{ (string) $show === $key ? 'active' : '' }}">{{ $label }}</a>
            @endforeach
        </div>
    </div>
    @if ($list->isEmpty())
        <div class="empty"><i class="bi bi-people"></i><strong>Nobody in this list yet</strong></div>
    @else
        <div class="table-wrap"><table>
            <thead><tr><th>Visitor</th><th>Last page</th><th class="right">Pages</th><th>Device</th><th>IP address</th><th>Last seen</th><th></th></tr></thead>
            <tbody>
            @foreach ($list as $row)
                @php $v = $last[$row->last_id]; @endphp
                <tr>
                    <td>@if ($v->user)<a href="{{ route('admin.users.show', $v->user) }}"><b>{{ $v->user->name }}</b></a>@else<span class="muted">{{ $v->kind === 'bot' ? 'Bot' : 'Not signed in' }}</span>@endif</td>
                    <td class="mono">/{{ ltrim($v->page, '/') }}</td>
                    <td class="right mono">{{ number_format($row->views) }}</td>
                    <td class="muted">{{ $v->device }} · {{ $v->browser }} on {{ $v->os }}</td>
                    <td class="mono muted">{{ $v->ip }}</td>
                    <td class="muted nowrap" title="{{ $v->created_at->format('d M Y, H:i') }}">{{ $v->created_at->diffForHumans() }}</td>
                    <td class="right"><a class="btn sm" href="{{ route('admin.visitors.show', $row->visitor_id) }}">Pages opened</a></td>
                </tr>
            @endforeach
            </tbody>
        </table></div>
    @endif
    {{ $list->links() }}
</div>
<p class="muted small">Each browser counts as one visitor. Records are deleted after {{ \App\Models\Visit::KEEP_DAYS }} days.</p>
@endsection

@if ($days > 1 && $visitors)
@push('scripts')
<script src="https://cdnjs.cloudflare.com/ajax/libs/Chart.js/4.4.1/chart.umd.min.js"></script>
<script>
Chart.defaults.font.family = 'Inter, system-ui, sans-serif';
Chart.defaults.color = '#64748b';
new Chart(document.getElementById('perDay'), {
    type: 'bar',
    data: { labels: @json($labels), datasets: [{ label: 'Visitors', data: @json($series), backgroundColor: '#28409e', maxBarThickness: 22, borderRadius: 4 }] },
    options: {
        maintainAspectRatio: false, interaction: { mode: 'index', intersect: false }, plugins: { legend: { display: false } },
        scales: { x: { grid: { display: false }, ticks: { maxRotation: 0, autoSkipPadding: 18 } }, y: { beginAtZero: true, border: { display: false }, grid: { color: '#e2e8f0' }, ticks: { precision: 0, maxTicksLimit: 6 } } },
    },
});
</script>
@endpush
@endif
