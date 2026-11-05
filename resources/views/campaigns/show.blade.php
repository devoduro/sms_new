@extends('layouts.app')
@section('title', $campaign->name)

@section('content')
@php
    $total = max(1, $campaign->total_recipients);
    $pending = $campaign->messages()->where('status', 'pending')->count();
    $awaiting = max(0, $campaign->submitted_count - $campaign->delivered_count);
@endphp
<div class="page-head">
    <div>
        <a class="small" href="{{ route('campaigns.index') }}"><i class="bi bi-arrow-left"></i> Campaign reports</a>
        <h1 style="margin-top:4px">{{ $campaign->name }}
            <span class="badge {{ \App\Models\Campaign::STATUS_CLASSES[$campaign->status] ?? 'muted' }}" style="vertical-align:middle">{{ ucfirst($campaign->status) }}</span>
            @if ($campaign->is_test)<span class="badge warn" style="vertical-align:middle">sandbox test</span>@endif
        </h1>
        <p>Sender <b>{{ $campaign->sender_id }}</b> · created {{ $campaign->created_at->format('d M Y, H:i') }}
            @if ($campaign->status === 'scheduled') · sends <b>{{ $campaign->scheduled_at->format('d M Y, H:i') }}</b>@elseif ($campaign->sent_at) · sent {{ $campaign->sent_at->format('d M Y, H:i') }}@endif</p>
    </div>
    <div class="actions">
        @if ($campaign->status === 'scheduled')
            <form method="post" action="{{ route('campaigns.send-now', $campaign) }}" data-confirm-title="Send now" data-confirm="Send this campaign right now instead of waiting?">@csrf<button class="btn primary" type="submit"><i class="bi bi-send"></i> Send now</button></form>
            <form method="post" action="{{ route('campaigns.cancel', $campaign) }}" data-confirm-title="Cancel schedule" data-confirm="Cancel this scheduled campaign?">@csrf<button class="btn danger" type="submit">Cancel</button></form>
        @else
            @if ($awaiting > 0)
                <form method="post" action="{{ route('campaigns.refresh', $campaign) }}" data-once>@csrf<button class="btn" type="submit"><i class="bi bi-arrow-repeat"></i> Update delivery status</button></form>
            @endif
            @if ($campaign->failed_count > 0 && $campaign->status !== 'cancelled')
                <form method="post" action="{{ route('campaigns.retry', $campaign) }}" data-confirm-title="Retry failed" data-confirm="Re-send the {{ $campaign->failed_count }} failed message(s)? This uses credit again.">@csrf<button class="btn" type="submit"><i class="bi bi-arrow-clockwise"></i> Retry failed</button></form>
            @endif
            <a class="btn" href="{{ route('campaigns.export', $campaign) }}"><i class="bi bi-download"></i> Export CSV</a>
        @endif
        @if ($campaign->status !== 'sending')
            <form method="post" action="{{ route('campaigns.destroy', $campaign) }}" data-confirm-title="Delete campaign" data-confirm="Delete this campaign and its message log? This cannot be undone.">@csrf @method('DELETE')<button class="btn danger" type="submit"><i class="bi bi-trash"></i></button></form>
        @endif
    </div>
</div>

@if ($campaign->error && in_array($campaign->status, ['failed', 'partial']))
    <div class="alert bad"><i class="bi bi-exclamation-octagon"></i> {{ $campaign->error }}</div>
@endif

<div class="grid cols-4">
    <div class="card stat"><div><div class="label">Recipients</div><div class="value">{{ number_format($campaign->total_recipients) }}</div></div><div class="ico"><i class="bi bi-people"></i></div></div>
    <div class="card stat"><div><div class="label">Delivered</div><div class="value" style="color:var(--ok)">{{ number_format($campaign->delivered_count) }}</div></div><div class="ico"><i class="bi bi-check2-all"></i></div></div>
    <div class="card stat"><div><div class="label">Failed</div><div class="value" style="color:var(--bad)">{{ number_format($campaign->failed_count) }}</div></div><div class="ico"><i class="bi bi-x-circle"></i></div></div>
    <div class="card stat"><div><div class="label">Credits</div><div class="value">{{ number_format($campaign->total_credits) }}</div></div><div class="ico"><i class="bi bi-coin"></i></div></div>
</div>

<div class="card" style="margin-top:18px">
    <div class="progress" title="Delivered / awaiting report / failed">
        <span style="width:{{ $campaign->delivered_count / $total * 100 }}%;background:#2dd4bf"></span>
        <span style="width:{{ $awaiting / $total * 100 }}%;background:#3b82f6"></span>
        <span style="width:{{ $campaign->failed_count / $total * 100 }}%;background:#ef4444"></span>
        <span style="width:{{ $pending / $total * 100 }}%;background:#f59e0b"></span>
    </div>
    <div class="legend" style="margin-top:10px">
        <span><i class="dot" style="background:#2dd4bf"></i>Delivered {{ $campaign->delivered_count }}</span>
        <span><i class="dot" style="background:#3b82f6"></i>Submitted, awaiting report {{ $awaiting }}</span>
        <span><i class="dot" style="background:#ef4444"></i>Failed {{ $campaign->failed_count }}</span>
        @if ($pending)<span><i class="dot" style="background:#f59e0b"></i>Pending {{ $pending }}</span>@endif
    </div>
    @if ($campaign->message)
        <div style="margin-top:18px"><label>Message</label><div class="phone-preview">{{ $campaign->message }}</div></div>
    @endif
</div>

<div class="card">
    <div class="card-title"><h2>Messages</h2></div>
    <form method="get" class="row" style="margin-bottom:14px">
        <div class="grow"><input type="search" name="q" value="{{ request('q') }}" placeholder="Search name or number…"></div>
        <select name="status" style="width:auto" onchange="this.form.submit()">
            <option value="">All statuses</option>
            @foreach (['pending', 'submitted', 'delivered', 'failed'] as $s)<option value="{{ $s }}" @selected(request('status') === $s)>{{ ucfirst($s) }}</option>@endforeach
        </select>
        <button class="btn" type="submit">Filter</button>
    </form>
    @if ($messages->isEmpty())
        <div class="empty"><i class="bi bi-chat-dots"></i><strong>No messages match</strong></div>
    @else
        <div class="table-wrap"><table>
            <thead><tr><th>Recipient</th><th>Phone</th><th>Message</th><th class="right">Parts</th><th>Status</th></tr></thead>
            <tbody>
            @foreach ($messages as $m)
                <tr>
                    <td>{{ $m->name ?: '—' }}</td>
                    <td class="mono nowrap">{{ \App\Support\Phone::pretty($m->phone) }}</td>
                    <td class="muted" style="max-width:380px">{{ \Illuminate\Support\Str::limit($m->body, 90) }}</td>
                    <td class="right mono">{{ $m->parts }}</td>
                    <td><span class="badge {{ ['delivered' => 'ok', 'submitted' => 'info', 'failed' => 'bad', 'pending' => 'warn'][$m->status] ?? 'muted' }}">{{ ucfirst($m->status) }}</span>
                        @if ($m->error)<div class="small" style="color:var(--bad)">{{ $m->error }}</div>@endif</td>
                </tr>
            @endforeach
            </tbody>
        </table></div>
    @endif
    {{ $messages->links() }}
</div>
@endsection
