@extends('layouts.app')
@section('title', 'Buy Credits')

@section('content')
<div class="page-head">
    <div><h1>Buy SMS credits</h1><p>Pick a bundle or top up any amount, and pay with Mobile Money. Credits are added as soon as your payment is confirmed.</p></div>
    <div class="chip" style="font-size:15px;padding:8px 16px"><i class="bi bi-wallet2"></i> Balance: <b data-credits>{{ number_format(auth()->user()->credits) }}</b> credits</div>
</div>

@if ($sandbox)
    <div class="alert warn"><i class="bi bi-shield-check"></i> Test mode: payments are simulated, no Mobile Money prompt is sent and no money is charged.</div>
@endif
@error('bundle_id')<div class="alert bad">{{ $message }}</div>@enderror
@error('amount')<div class="alert bad">{{ $message }}</div>@enderror

<div class="card" style="margin-top:0;margin-bottom:18px">
    <div class="card-title"><h2>Top up your balance</h2></div>
    <form method="post" action="{{ route('billing.topup') }}" data-once class="row" style="gap:12px;align-items:flex-end;flex-wrap:wrap">
        @csrf
        <div class="field" style="margin:0;min-width:160px">
            <label for="topAmount">Amount (GHS)</label>
            <input id="topAmount" type="number" name="amount" min="{{ $topupMin }}" max="{{ $topupMax }}" step="0.01" required value="{{ old('amount') }}" placeholder="e.g. 20">
        </div>
        <div class="field" style="margin:0;min-width:180px">
            <label for="topMobile">Mobile Money number</label>
            <input id="topMobile" type="text" name="mobile" required value="{{ old('mobile', $defaultMobile) }}" placeholder="0244123456" inputmode="tel">
        </div>
        <div class="field" style="margin:0">
            <label for="topNetwork">Network</label>
            <select id="topNetwork" name="network" required>
                @foreach ($networks as $code => $label)<option value="{{ $code }}" @selected(old('network') === $code)>{{ $label }}</option>@endforeach
            </select>
        </div>
        <button class="btn primary" type="submit"><i class="bi bi-phone"></i> Top up</button>
    </form>
    <p class="hint" style="margin-top:10px">GHS {{ rtrim(rtrim(number_format($topupRate, 4), '0'), '.') }} per SMS. <b id="topPreview">Enter an amount</b> go straight into your main balance once payment is confirmed. GHS {{ $topupMin }} to {{ number_format($topupMax) }} per top-up.</p>
</div>

@if ($bundles->isEmpty())
    <div class="card"><div class="empty"><i class="bi bi-box-seam"></i><strong>No bundles available</strong>Please check back soon.</div></div>
@else
<div class="grid cols-3">
    @foreach ($bundles as $b)
        <div class="card" style="margin-top:0;display:flex;flex-direction:column;gap:6px">
            <div class="muted" style="font-weight:700;letter-spacing:.06em;text-transform:uppercase;font-size:12px">{{ $b->name }}</div>
            <div class="figure" style="font-size:34px;font-weight:700;line-height:1.1">{{ number_format($b->credits) }}<span class="muted" style="font-size:15px;font-weight:500"> credits</span></div>
            <div style="font-size:20px;font-weight:700;color:var(--navy)">GHS {{ number_format($b->price, 2) }}</div>
            <div class="muted small" style="margin-bottom:10px">GHS {{ rtrim(rtrim(number_format($b->rate, 4), '0'), '.') }} per SMS</div>
            <button class="btn primary" style="margin-top:auto" type="button" data-modal-open="buyModal" data-bundle="{{ $b->id }}" data-label="{{ $b->name }} · {{ number_format($b->credits) }} credits · GHS {{ number_format($b->price, 2) }}"><i class="bi bi-phone"></i> Buy</button>
        </div>
    @endforeach
</div>
@endif

<div class="grid side" style="margin-top:18px">
    <div class="card">
        <div class="card-title"><h2>Credit history</h2></div>
        @if ($transactions->isEmpty())
            <div class="empty"><i class="bi bi-receipt"></i><strong>No activity yet</strong>Purchases and sends will show up here.</div>
        @else
            <div class="table-wrap"><table>
                <thead><tr><th>Date</th><th>Type</th><th>Details</th><th class="right">Credits</th><th class="right">Balance</th></tr></thead>
                <tbody>
                @foreach ($transactions as $t)
                    <tr>
                        <td class="muted nowrap">{{ $t->created_at->format('d M, H:i') }}</td>
                        <td><span class="badge {{ $t->credits > 0 ? 'ok' : 'muted' }}">{{ \App\Models\CreditTransaction::TYPE_LABELS[$t->type] ?? $t->type }}</span></td>
                        <td class="muted">{{ \Illuminate\Support\Str::limit($t->description, 46) }}</td>
                        <td class="right mono" style="color:{{ $t->credits > 0 ? 'var(--ok)' : 'var(--bad)' }}">{{ $t->credits > 0 ? '+' : '' }}{{ number_format($t->credits) }}</td>
                        <td class="right mono">{{ number_format($t->balance_after) }}</td>
                    </tr>
                @endforeach
                </tbody>
            </table></div>
            {{ $transactions->links() }}
        @endif
    </div>

    <div class="card" style="margin-top:0">
        <div class="card-title"><h2>Recent orders</h2></div>
        @forelse ($orders as $o)
            <a href="{{ route('orders.show', $o) }}" class="row" style="justify-content:space-between;padding:10px 0;border-bottom:1px solid var(--line);color:inherit;text-decoration:none">
                <div><b>{{ $o->bundle_name }}</b><div class="muted small">{{ $o->created_at->format('d M Y, H:i') }} · GHS {{ number_format($o->amount, 2) }}</div></div>
                <span class="badge {{ \App\Models\Order::STATUS_CLASSES[$o->status] ?? 'muted' }}">{{ ucfirst($o->status) }}</span>
            </a>
        @empty
            <p class="muted">No orders yet.</p>
        @endforelse
    </div>
</div>

<div class="modal-backdrop {{ $errors->has('mobile') || $errors->has('network') ? 'open' : '' }}" id="buyModal">
    <div class="modal">
        <h2>Pay with Mobile Money</h2>
        <form method="post" action="{{ route('billing.buy') }}" data-once>
            @csrf
            <input type="hidden" name="bundle_id" id="buyBundle" value="{{ old('bundle_id') }}">
            <p class="muted" id="buyLabel" style="margin-bottom:16px"></p>
            <div class="field">
                <label for="mobile">Mobile Money number</label>
                <input id="mobile" type="text" name="mobile" required value="{{ old('mobile', $defaultMobile) }}" placeholder="0244123456" inputmode="tel">
                @error('mobile')<div class="error">{{ $message }}</div>@enderror
            </div>
            <div class="field">
                <label for="network">Network</label>
                <select id="network" name="network" required>
                    @foreach ($networks as $code => $label)<option value="{{ $code }}" @selected(old('network') === $code)>{{ $label }}</option>@endforeach
                </select>
                @error('network')<div class="error">{{ $message }}</div>@enderror
            </div>
            <p class="hint">You will get a prompt on this phone to approve the payment{{ $sandbox ? ' (simulated in test mode)' : '' }}.</p>
            <div class="foot"><button type="button" class="btn" data-close>Cancel</button><button type="submit" class="btn primary"><i class="bi bi-lock"></i> Pay now</button></div>
        </form>
    </div>
</div>
@endsection

@push('scripts')
<script>
(function () {
    const prefixes = { MTN: ['024', '054', '055', '059', '025'], VOD: ['020', '050'], ATL: ['026', '056', '027', '057'] };
    const mobile = document.getElementById('mobile'), network = document.getElementById('network');
    function guess() {
        const digits = mobile.value.replace(/\D/g, '').replace(/^233/, '0');
        const p = digits.slice(0, 3);
        for (const [code, list] of Object.entries(prefixes)) if (list.includes(p)) { network.value = code; break; }
    }
    mobile.addEventListener('input', guess);
    const rate = {{ json_encode((float) $topupRate) }}, amt = document.getElementById('topAmount'), prev = document.getElementById('topPreview');
    amt.addEventListener('input', () => { const n = Math.floor(parseFloat(amt.value) / rate + 1e-9); prev.textContent = n > 0 ? n.toLocaleString() + ' credits' : 'Enter an amount'; });
    document.querySelectorAll('[data-bundle]').forEach((b) => b.addEventListener('click', () => {
        document.getElementById('buyBundle').value = b.dataset.bundle;
        document.getElementById('buyLabel').textContent = b.dataset.label;
        guess();
    }));
    const old = document.getElementById('buyBundle').value;
    if (old) { const b = document.querySelector('[data-bundle="' + old + '"]'); if (b) document.getElementById('buyLabel').textContent = b.dataset.label; }
})();
</script>
@endpush
