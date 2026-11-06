@extends('layouts.app')
@section('title', $user->name)

@section('content')
<div class="page-head">
    <div><a class="small" href="{{ route('admin.users.index') }}"><i class="bi bi-arrow-left"></i> Users</a>
        <h1 style="margin-top:4px">{{ $user->name }} @if (!$user->is_active)<span class="badge bad" style="vertical-align:middle">Deactivated</span>@endif</h1>
        <p>{{ $user->email }}@if ($user->phone) · {{ $user->phone }}@endif · joined {{ $user->created_at->format('d M Y') }}</p></div>
    @if ($user->id !== auth()->id())
      <div class="actions">
        @if (!$user->isAdmin() && $user->is_active)
            <form method="post" action="{{ route('admin.users.enter', $user) }}">@csrf<button class="btn primary" type="submit"><i class="bi bi-box-arrow-in-right"></i> Enter account</button></form>
        @endif
        <form method="post" action="{{ route('admin.users.toggle', $user) }}" data-confirm-title="{{ $user->is_active ? 'Deactivate account' : 'Reactivate account' }}"
              data-confirm="{{ $user->is_active ? 'Deactivate ' . $user->name . '? They are signed out and cannot log in or send.' : 'Reactivate ' . $user->name . '?' }}">
            @csrf<button class="btn {{ $user->is_active ? 'danger' : 'primary' }}" type="submit">{{ $user->is_active ? 'Deactivate' : 'Reactivate' }}</button></form>
      </div>
    @endif
</div>

<div class="grid side">
    <div class="stack">
        <div class="card" style="margin-top:0">
            <div class="card-title"><h2>Credit history</h2><span class="chip"><i class="bi bi-wallet2"></i> {{ number_format($user->credits) }} credits</span></div>
            @if ($transactions->isEmpty())
                <p class="muted">No credit activity yet.</p>
            @else
                <div class="table-wrap"><table>
                    <thead><tr><th>Date</th><th>Type</th><th>Details</th><th class="right">Credits</th><th class="right">Balance</th></tr></thead>
                    <tbody>@foreach ($transactions as $t)
                        <tr><td class="muted nowrap">{{ $t->created_at->format('d M, H:i') }}</td>
                            <td><span class="badge {{ $t->credits > 0 ? 'ok' : 'muted' }}">{{ \App\Models\CreditTransaction::TYPE_LABELS[$t->type] ?? $t->type }}</span></td>
                            <td class="muted">{{ \Illuminate\Support\Str::limit($t->description, 50) }}</td>
                            <td class="right mono">{{ $t->credits > 0 ? '+' : '' }}{{ number_format($t->credits) }}</td>
                            <td class="right mono">{{ number_format($t->balance_after) }}</td></tr>
                    @endforeach</tbody>
                </table></div>
                {{ $transactions->links() }}
            @endif
        </div>

        <div class="card">
            <div class="card-title"><h2>Recent campaigns</h2></div>
            @forelse ($campaigns as $c)
                <div class="row" style="justify-content:space-between;padding:8px 0;border-bottom:1px solid var(--line)">
                    <span><b>{{ \Illuminate\Support\Str::limit($c->name, 40) }}</b> <span class="muted small">· {{ number_format($c->total_recipients) }} recipients</span></span>
                    <span class="muted small">{{ $c->created_at->format('d M, H:i') }}</span>
                </div>
            @empty
                <p class="muted">No campaigns.</p>
            @endforelse
        </div>
    </div>

    <div class="stack">
        @unless ($user->isAdmin())
            <form method="post" action="{{ route('admin.users.adjust', $user) }}" class="card" style="margin-top:0" data-once>
                @csrf
                <div class="card-title"><h2>Adjust credits</h2></div>
                <div class="field"><label for="credits">Credits (negative removes)</label><input id="credits" type="number" name="credits" required placeholder="e.g. 100 or -50">@error('credits')<div class="error">{{ $message }}</div>@enderror</div>
                <div class="field"><label for="reason">Reason</label><input id="reason" type="text" name="reason" required maxlength="150" placeholder="e.g. Cash payment received">@error('reason')<div class="error">{{ $message }}</div>@enderror</div>
                <button class="btn primary" type="submit">Apply</button>
            </form>
        @endunless

        <div class="card">
            <div class="card-title"><h2>Orders</h2></div>
            @forelse ($orders as $o)
                <div class="row" style="justify-content:space-between;padding:8px 0;border-bottom:1px solid var(--line)">
                    <span><b>{{ $o->bundle_name }}</b><div class="muted small">{{ $o->created_at->format('d M, H:i') }} · GHS {{ number_format($o->amount, 2) }}</div></span>
                    <span class="badge {{ \App\Models\Order::STATUS_CLASSES[$o->status] ?? 'muted' }}">{{ ucfirst($o->status) }}</span>
                </div>
            @empty
                <p class="muted">No orders.</p>
            @endforelse
        </div>
    </div>
</div>
@endsection
