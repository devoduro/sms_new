@extends('layouts.app')
@section('title', 'Order ' . $order->order_ref)

@section('content')
<div class="page-head">
    <div><a class="small" href="{{ route('billing') }}"><i class="bi bi-arrow-left"></i> Buy credits</a>
        <h1 style="margin-top:4px">Order {{ $order->order_ref }}</h1></div>
</div>

<div class="card" style="max-width:640px" id="orderCard" data-status="{{ $order->status }}">
    <div class="row" style="justify-content:space-between;margin-bottom:16px">
        <div><div class="muted small">{{ $order->bundle_id ? 'BUNDLE' : 'TOP-UP' }}</div><b style="font-size:18px">{{ $order->bundle_name }}</b> <span class="muted">· {{ number_format($order->credits) }} credits</span></div>
        <div class="right"><div class="muted small">AMOUNT</div><b style="font-size:18px">GHS {{ number_format($order->amount, 2) }}</b></div>
    </div>

    @if ($order->status === 'completed')
        <div class="alert ok"><i class="bi bi-check-circle"></i> Payment confirmed. <b>{{ number_format($order->credits) }} credits</b> were added to your account{{ $order->is_test ? ' (test payment)' : '' }}.</div>
        <a class="btn primary lg" href="{{ route('send') }}"><i class="bi bi-send"></i> Start sending</a>
    @elseif ($order->status === 'failed')
        <div class="alert bad"><i class="bi bi-x-circle"></i> {{ $order->failure_reason ?: 'The payment did not go through.' }}</div>
        <a class="btn primary" href="{{ route('billing') }}">Try again</a>
    @else
        @if ($order->is_test)
            <div class="alert warn"><i class="bi bi-shield-check"></i> Test mode: no real prompt was sent. Click below to pretend the customer approved the payment.</div>
            <form method="post" action="{{ route('orders.simulate', $order) }}">@csrf<button class="btn primary lg" type="submit"><i class="bi bi-check2-circle"></i> Simulate payment</button></form>
        @else
            <div class="alert"><i class="bi bi-phone"></i> <b>Check your phone.</b> A Mobile Money prompt was sent to {{ $order->mobile }} ({{ \App\Services\SpesoClient::NETWORKS[$order->network] ?? $order->network }}). Approve it with your PIN. This page updates by itself.</div>
            <p class="muted" id="waiting"><i class="bi bi-hourglass-split"></i> Waiting for confirmation…</p>
        @endif
    @endif
    <div class="muted small" style="margin-top:18px">Placed {{ $order->created_at->format('d M Y, H:i') }}@if ($order->speso_reference) · Payment ref {{ $order->speso_reference }}@endif</div>
</div>
@endsection

@if (in_array($order->status, ['pending', 'processing']) && !$order->is_test)
@push('scripts')
<script>
(function () {
    let tries = 0;
    async function poll() {
        tries++;
        try {
            const r = await fetch(@json(route('orders.status', $order)), { headers: { 'Accept': 'application/json' } });
            const d = await r.json();
            if (d.final) { location.reload(); return; }
        } catch (e) { /* keep waiting */ }
        if (tries < 150) setTimeout(poll, 4000);
        else document.getElementById('waiting').textContent = 'Still waiting. If you approved the payment, refresh this page in a minute or contact support with your order reference.';
    }
    setTimeout(poll, 4000);
})();
</script>
@endpush
@endif
