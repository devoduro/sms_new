@extends('layouts.app')
@section('title', 'SMS Graphical Report')

@section('content')
<div class="page-head">
    <div><h1>SMS Graphical Report</h1><p>Message volume per day, {{ $from->format('d M Y') }} – {{ $to->format('d M Y') }}.</p></div>
    <form method="get" class="row">
        <label style="margin:0">From</label><input type="date" name="from" value="{{ $from->toDateString() }}" style="width:auto">
        <label style="margin:0">To</label><input type="date" name="to" value="{{ $to->toDateString() }}" style="width:auto">
        <button class="btn primary" type="submit">Search</button>
    </form>
</div>

<div class="grid cols-4" style="margin-bottom:18px">
    <div class="card stat"><div><div class="label">Messages</div><div class="value">{{ number_format($totals['messages']) }}</div></div><div class="ico"><i class="bi bi-chat-text"></i></div></div>
    <div class="card stat"><div><div class="label">Delivered</div><div class="value" style="color:var(--ok)">{{ number_format($totals['delivered']) }}</div></div><div class="ico"><i class="bi bi-check2-all"></i></div></div>
    <div class="card stat"><div><div class="label">Failed</div><div class="value" style="color:var(--bad)">{{ number_format($totals['failed']) }}</div></div><div class="ico"><i class="bi bi-x-circle"></i></div></div>
    <div class="card stat"><div><div class="label">Credits used</div><div class="value">{{ number_format($totals['credits']) }}</div></div><div class="ico"><i class="bi bi-coin"></i></div></div>
</div>

<div class="card">
    <div class="card-title"><h2>Daily messages</h2></div>
    @if ($totals['messages'] === 0)
        <div class="empty"><i class="bi bi-graph-up"></i><strong>No messages in this period</strong>Pick a different date range.</div>
    @else
        <div class="chart-box"><canvas id="bars"></canvas></div>
    @endif
</div>

<div class="card">
    <div class="card-title"><h2>Campaigns in this period</h2><a class="btn sm" href="{{ route('campaigns.index') }}">All campaigns</a></div>
    @if ($campaigns->isEmpty())
        <p class="muted">No campaigns.</p>
    @else
        <div class="table-wrap"><table>
            <thead><tr><th>Campaign</th><th class="right">Recipients</th><th class="right">Delivered</th><th class="right">Failed</th><th>Date</th></tr></thead>
            <tbody>@foreach ($campaigns as $c)
                <tr><td><a href="{{ route('campaigns.show', $c) }}"><b>{{ \Illuminate\Support\Str::limit($c->name, 50) }}</b></a></td>
                    <td class="right mono">{{ number_format($c->total_recipients) }}</td><td class="right mono">{{ number_format($c->delivered_count) }}</td>
                    <td class="right mono">{{ number_format($c->failed_count) }}</td><td class="muted">{{ $c->created_at->format('d M Y, H:i') }}</td></tr>
            @endforeach</tbody>
        </table></div>
    @endif
</div>
@endsection

@if ($totals['messages'] > 0)
@push('scripts')
<script src="https://cdnjs.cloudflare.com/ajax/libs/Chart.js/4.4.1/chart.umd.min.js"></script>
<script>
new Chart(document.getElementById('bars'), {
    type: 'bar',
    data: {
        labels: @json($chart['labels']),
        datasets: [
            { label: 'Delivered', data: @json($chart['delivered']), backgroundColor: '#2dd4bf', stack: 's' },
            { label: 'Submitted', data: @json($chart['submitted']), backgroundColor: '#3b82f6', stack: 's' },
            { label: 'Failed', data: @json($chart['failed']), backgroundColor: '#ef4444', stack: 's' },
        ]
    },
    options: { maintainAspectRatio: false, scales: { x: { stacked: true, grid: { display: false } }, y: { stacked: true, beginAtZero: true, ticks: { precision: 0 } } }, plugins: { legend: { position: 'bottom' } } }
});
</script>
@endpush
@endif
