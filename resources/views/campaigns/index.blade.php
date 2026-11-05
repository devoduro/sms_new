@extends('layouts.app')
@section('title', request('status') === 'scheduled' ? 'Scheduled' : 'Campaign Reports')

@section('content')
@php $scheduledView = request('status') === 'scheduled'; @endphp
<div class="page-head">
    <div>
        <h1>{{ $scheduledView ? 'Scheduled messages' : 'Campaign reports' }}</h1>
        <p>{{ $scheduledView ? 'Campaigns waiting for their send time.' : 'Every message you have sent, with delivery status.' }}</p>
    </div>
    <a class="btn primary" href="{{ route('send') }}"><i class="bi bi-send"></i> Send SMS</a>
</div>

<div class="card">
    <form method="get" class="row" style="margin-bottom:16px">
        <div class="grow"><input type="search" name="q" value="{{ request('q') }}" placeholder="Search campaign name or message…"></div>
        @unless ($scheduledView)
            <select name="status" style="width:auto">
                <option value="">All statuses</option>
                @foreach (['scheduled', 'sending', 'completed', 'partial', 'failed', 'cancelled'] as $s)<option value="{{ $s }}" @selected(request('status') === $s)>{{ ucfirst($s) }}</option>@endforeach
            </select>
        @else
            <input type="hidden" name="status" value="scheduled">
        @endunless
        <input type="date" name="from" value="{{ request('from') }}" style="width:auto" title="From">
        <input type="date" name="to" value="{{ request('to') }}" style="width:auto" title="To">
        <button class="btn" type="submit">Filter</button>
        @if (request()->hasAny(['q', 'from', 'to']) || (!$scheduledView && request('status')))<a class="btn" href="{{ route('campaigns.index', $scheduledView ? ['status' => 'scheduled'] : []) }}">Clear</a>@endif
    </form>

    @if ($campaigns->isEmpty())
        <div class="empty"><i class="bi bi-inbox"></i><strong>{{ $scheduledView ? 'Nothing scheduled' : 'No campaigns found' }}</strong>{{ $scheduledView ? 'Schedule a message from the Send SMS page.' : 'Messages you send will show up here.' }}</div>
    @else
        <div class="table-wrap"><table>
            <thead><tr><th>Campaign</th><th>Sender</th><th class="right">Recipients</th><th class="right">Delivered</th><th class="right">Failed</th><th class="right">Credits</th><th>Status</th><th>{{ $scheduledView ? 'Sends at' : 'Date' }}</th></tr></thead>
            <tbody>
            @foreach ($campaigns as $c)
                <tr>
                    <td><a href="{{ route('campaigns.show', $c) }}"><b>{{ \Illuminate\Support\Str::limit($c->name, 40) }}</b></a>
                        @if ($c->is_test)<span class="badge warn" title="Sent in sandbox mode">test</span>@endif
                        <div class="muted small">{{ \Illuminate\Support\Str::limit($c->message ?: 'Personalised per row', 60) }}</div></td>
                    <td>{{ $c->sender_id }}</td>
                    <td class="right mono">{{ number_format($c->total_recipients) }}</td>
                    <td class="right mono">{{ number_format($c->delivered_count) }}</td>
                    <td class="right mono">{{ number_format($c->failed_count) }}</td>
                    <td class="right mono">{{ number_format($c->total_credits) }}</td>
                    <td><span class="badge {{ \App\Models\Campaign::STATUS_CLASSES[$c->status] ?? 'muted' }}">{{ ucfirst($c->status) }}</span></td>
                    <td class="muted nowrap">{{ ($scheduledView ? $c->scheduled_at : $c->created_at)?->format('d M Y, H:i') }}</td>
                </tr>
            @endforeach
            </tbody>
        </table></div>
    @endif
    {{ $campaigns->links() }}
</div>
@endsection
