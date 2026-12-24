@extends('layouts.app')
@section('title', 'Orders & Payments')

@section('content')
<div class="page-head"><div><h1>Orders &amp; payments</h1><p>Credit bundle purchases made through Mobile Money.</p></div></div>

<div class="grid cols-4" style="margin-bottom:18px">
    <div class="card stat tile blue"><div><div class="label">Revenue (GHS)</div><div class="value">{{ number_format($totals['revenue'], 2) }}</div></div><div class="ico"><i class="bi bi-cash-coin"></i></div></div>
    <div class="card stat tile green"><div><div class="label">Paid orders</div><div class="value">{{ number_format($totals['paid']) }}</div></div><div class="ico"><i class="bi bi-check2-circle"></i></div></div>
    <div class="card stat tile orange"><div><div class="label">Credits sold</div><div class="value">{{ number_format($totals['credits']) }}</div></div><div class="ico"><i class="bi bi-box-seam"></i></div></div>
    <div class="card stat tile purple"><div><div class="label">Awaiting payment</div><div class="value">{{ number_format($totals['open']) }}</div></div><div class="ico"><i class="bi bi-hourglass-split"></i></div></div>
</div>

<div class="card">
    <form method="get" class="row" style="margin-bottom:16px">
        <div class="grow"><input type="search" name="q" value="{{ request('q') }}" placeholder="Search order ref, customer, phone…"></div>
        <select name="status" style="width:auto" onchange="this.form.submit()">
            <option value="">All statuses</option>
            @foreach (['pending', 'processing', 'completed', 'failed'] as $s)<option value="{{ $s }}" @selected(request('status') === $s)>{{ ucfirst($s) }}</option>@endforeach
        </select>
        <button class="btn" type="submit">Filter</button>
    </form>

    @if ($orders->isEmpty())
        <div class="empty"><i class="bi bi-receipt"></i><strong>No orders yet</strong></div>
    @else
        <div class="table-wrap"><table>
            <thead><tr><th>Order</th><th>Customer</th><th>Bundle</th><th class="right">Amount</th><th>Paid from</th><th>Status</th><th>Date</th><th></th></tr></thead>
            <tbody>
            @foreach ($orders as $o)
                <tr>
                    <td class="mono"><b>{{ $o->order_ref }}</b>@if ($o->is_test) <span class="badge warn">test</span>@endif<div class="muted small">{{ $o->speso_reference }}</div></td>
                    <td><a href="{{ route('admin.users.show', $o->user_id) }}">{{ $o->user->name ?? '—' }}</a></td>
                    <td>{{ $o->bundle_name }} <span class="muted small">· {{ number_format($o->credits) }}</span></td>
                    <td class="right mono">GHS {{ number_format($o->amount, 2) }}</td>
                    <td class="mono muted nowrap">{{ $o->mobile }} {{ $o->network }}</td>
                    <td><span class="badge {{ \App\Models\Order::STATUS_CLASSES[$o->status] ?? 'muted' }}">{{ ucfirst($o->status) }}</span>@if ($o->failure_reason)<div class="small" style="color:var(--bad);max-width:220px">{{ \Illuminate\Support\Str::limit($o->failure_reason, 70) }}</div>@endif</td>
                    <td class="muted nowrap">{{ $o->created_at->format('d M, H:i') }}</td>
                    <td class="right">@if (!$o->isFinal() && !$o->is_test)<form method="post" action="{{ route('admin.orders.verify', $o) }}" data-once>@csrf<button class="btn sm" type="submit">Verify</button></form>@endif</td>
                </tr>
            @endforeach
            </tbody>
        </table></div>
    @endif
    {{ $orders->links() }}
</div>
@endsection
