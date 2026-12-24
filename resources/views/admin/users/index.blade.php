@extends('layouts.app')
@section('title', 'Users')

@php
    $me = auth()->id();
    $tabUrl = fn ($status) => route('admin.users.index', array_filter(array_merge(request()->except(['status', 'page']), ['status' => $status])));
    $sortUrl = fn ($col) => request()->fullUrlWithQuery(['sort' => $col, 'dir' => ($sort === $col && $dir === 'asc') ? 'desc' : 'asc', 'page' => null]);
    $arrow = fn ($col) => $sort === $col ? ($dir === 'asc' ? 'bi-sort-up' : 'bi-sort-down') : 'bi-arrow-down-up';
    $status = request('status') === 'inactive' ? 'deactivated' : request('status');
@endphp

@section('content')
<div class="page-head">
    <div><h1>All Users</h1><p>Manage and monitor all registered users on the platform.</p></div>
    <a class="btn primary" href="{{ route('send', ['customers' => 'all']) }}"><i class="bi bi-megaphone"></i> Message customers</a>
</div>

@if (session('temp_password'))
    @php $tp = session('temp_password'); @endphp
    <div class="alert warn">
        <i class="bi bi-key"></i> New temporary password for <b>{{ $tp['name'] }}</b> ({{ $tp['email'] }}):
        <span class="secret">{{ $tp['password'] }}</span>
        <div class="small" style="margin-top:6px">This is shown only once. Give it to the customer and ask them to change it under Profile.</div>
    </div>
@endif

<div class="card">
    <div class="toolbar">
        <div style="display:flex;align-items:center;gap:18px;flex-wrap:wrap">
            <h2>All Users</h2>
            <div class="pill-tabs">
                <a href="{{ $tabUrl(null) }}" class="{{ !$status ? 'active' : '' }}">All <span class="count">{{ number_format($counts['all']) }}</span></a>
                <a href="{{ $tabUrl('active') }}" class="{{ $status === 'active' ? 'active' : '' }}">Active <span class="count">{{ number_format($counts['active']) }}</span></a>
                <a href="{{ $tabUrl('deactivated') }}" class="{{ $status === 'deactivated' ? 'active' : '' }}">Deactivated <span class="count">{{ number_format($counts['deactivated']) }}</span></a>
            </div>
        </div>
        <form method="get" class="row" style="gap:10px">
            @foreach (['status', 'sort', 'dir', 'per_page'] as $keep)@if (request($keep))<input type="hidden" name="{{ $keep }}" value="{{ request($keep) }}">@endif @endforeach
            <div class="search-box"><i class="bi bi-search"></i><input type="search" name="q" value="{{ request('q') }}" placeholder="Search users…"></div>
            <a class="btn" href="{{ route('admin.users.export', request()->except('page')) }}"><i class="bi bi-download"></i> Export</a>
        </form>
    </div>

    <form method="get" class="show-entries" style="margin-bottom:14px">
        @foreach (['q', 'status', 'sort', 'dir'] as $keep)@if (request($keep))<input type="hidden" name="{{ $keep }}" value="{{ request($keep) }}">@endif @endforeach
        Show
        <select name="per_page" onchange="this.form.submit()">@foreach ([10, 25, 50, 100] as $n)<option value="{{ $n }}" @selected($perPage === $n)>{{ $n }}</option>@endforeach</select>
        entries
        <span class="muted small" style="margin-left:12px">Customers hold {{ number_format($totals['credits']) }} credits in total.</span>
    </form>

    @if ($users->isEmpty())
        <div class="empty"><i class="bi bi-people"></i><strong>No users found</strong>Try a different search or filter.</div>
    @else
        <form method="get" action="{{ route('send') }}" id="messageForm" data-bulkbar class="bulkbar hidden">
            <b><span id="bulkcount">0</span> selected</b>
            <button type="submit" class="btn primary sm"><i class="bi bi-send"></i> Send SMS to selected</button>
        </form>
        <div class="table-wrap"><table>
            <thead><tr>
                <th style="width:32px"><input type="checkbox" data-check-all aria-label="Select all customers on this page"></th>
                <th><a class="sort {{ $sort === 'name' ? 'on' : '' }}" href="{{ $sortUrl('name') }}">Name <i class="bi {{ $arrow('name') }}"></i></a></th>
                <th><a class="sort {{ $sort === 'phone' ? 'on' : '' }}" href="{{ $sortUrl('phone') }}">Phone <i class="bi {{ $arrow('phone') }}"></i></a></th>
                <th><a class="sort {{ $sort === 'email' ? 'on' : '' }}" href="{{ $sortUrl('email') }}">Email <i class="bi {{ $arrow('email') }}"></i></a></th>
                <th><a class="sort {{ $sort === 'credits' ? 'on' : '' }}" href="{{ $sortUrl('credits') }}">SMS Balance <i class="bi {{ $arrow('credits') }}"></i></a></th>
                <th>Status</th>
                <th><a class="sort {{ $sort === 'joined' ? 'on' : '' }}" href="{{ $sortUrl('joined') }}">Joined <i class="bi {{ $arrow('joined') }}"></i></a></th>
                <th>Action</th>
            </tr></thead>
            <tbody>
            @foreach ($users as $u)
                @php $isOwner = $u->isAdmin(); $isMe = $u->id === $me; @endphp
                <tr>
                    <td>@if (!$isOwner && $u->is_active && $u->phone)<input type="checkbox" name="ids[]" value="{{ $u->id }}" form="messageForm" aria-label="Select {{ $u->name }}">@endif</td>
                    <td><a href="{{ route('admin.users.show', $u) }}"><b>{{ $u->name }}</b></a> @if ($isOwner)<span class="tag">owner</span>@endif</td>
                    <td class="mono muted">{{ $u->phone }}</td>
                    <td class="muted">{{ $u->email }}</td>
                    <td class="mono">{{ $isOwner ? '—' : number_format($u->credits) }}</td>
                    <td>@if ($u->is_active)<span class="badge ok">Active</span>@else<span class="badge bad">Deactivated</span>@endif</td>
                    <td class="muted nowrap">{{ $u->created_at->format('d M Y') }}</td>
                    <td>
                        <button type="button" class="kebab" data-menu aria-label="Actions for {{ $u->name }}"><i class="bi bi-three-dots-vertical"></i></button>
                        <div class="action-menu">
                            <a href="{{ route('admin.users.show', $u) }}">View details</a>
                            @unless ($isOwner || $isMe)
                                <form method="post" action="{{ route('admin.users.enter', $u) }}">@csrf<button type="submit" @disabled(!$u->is_active) title="{{ $u->is_active ? 'Sign in as this customer' : 'Reactivate the account first' }}">Enter Account</button></form>
                                <button type="button" data-edit="topupModal" data-action="{{ route('admin.users.adjust', $u) }}" data-json="{{ json_encode(['who' => $u->name . ' (' . $u->email . ')', '_topup' => route('admin.users.adjust', $u)]) }}">Top Up Account</button>
                                <form method="post" action="{{ route('admin.users.reset-password', $u) }}" data-confirm-title="Reset password" data-confirm="Give {{ $u->name }} a new temporary password? Their current password stops working immediately.">@csrf<button type="submit">Reset Password</button></form>
                                <form method="post" action="{{ route('admin.users.toggle', $u) }}" data-confirm-title="{{ $u->is_active ? 'Deactivate account' : 'Reactivate account' }}" data-confirm="{{ $u->is_active ? 'Deactivate ' . $u->name . '? They are signed out and cannot log in or send.' : 'Reactivate ' . $u->name . '?' }}">@csrf<button type="submit">{{ $u->is_active ? 'Deactivate Account' : 'Activate Account' }}</button></form>
                                <button type="button" class="danger" data-edit="deleteModal" data-action="{{ route('admin.users.destroy', $u) }}" data-json="{{ json_encode(['who' => $u->email, '_delete' => route('admin.users.destroy', $u)]) }}">Delete Account</button>
                            @endunless
                        </div>
                    </td>
                </tr>
            @endforeach
            </tbody>
        </table></div>
    @endif
    {{ $users->links() }}
</div>

{{-- Top up --}}
<div class="modal-backdrop {{ $errors->has('credits') || $errors->has('reason') || $errors->has('method') ? 'open' : '' }}" id="topupModal">
    <div class="modal">
        <h2>Top Up Account</h2>
        <form method="post" action="{{ old('_topup') }}" data-once>
            @csrf
            <input type="hidden" name="_topup" value="{{ old('_topup') }}">
            <div class="field"><label>Customer</label><input type="text" name="who" value="{{ old('who') }}" readonly></div>
            <div class="form-grid">
                <div class="field"><label>Credits to add *</label><input type="number" name="credits" min="1" value="{{ old('credits') }}" required>@error('credits')<div class="error">{{ $message }}</div>@enderror</div>
                <div class="field"><label>Received as</label>
                    <select name="method">@foreach ($methods as $key => [$label])<option value="{{ $key }}">{{ $label }}</option>@endforeach</select></div>
            </div>
            <div class="field"><label>Note <span class="muted">(optional)</span></label><input type="text" name="reason" maxlength="150" value="{{ old('reason') }}" placeholder="e.g. Paid GHS 50 in cash">@error('reason')<div class="error">{{ $message }}</div>@enderror</div>
            <div class="foot"><button type="button" class="btn" data-close>Close</button><button type="submit" class="btn primary">Top up</button></div>
        </form>
    </div>
</div>

{{-- Delete --}}
<div class="modal-backdrop {{ $errors->has('confirm_email') ? 'open' : '' }}" id="deleteModal">
    <div class="modal">
        <h2 style="color:var(--bad)">Delete account</h2>
        <p class="muted" style="margin-bottom:14px">This permanently deletes the customer and <b>all</b> their contacts, groups, templates, campaigns and credit history. It cannot be undone. A customer who has paid for credits cannot be deleted (deactivate them instead).</p>
        <form method="post" action="{{ old('_delete') }}" data-once>
            @csrf @method('DELETE')
            <input type="hidden" name="_delete" value="{{ old('_delete') }}">
            <div class="field"><label>Account</label><input type="text" name="who" value="{{ old('who') }}" readonly></div>
            <div class="field"><label>Type the email above to confirm</label><input type="text" name="confirm_email" autocomplete="off" required>@error('confirm_email')<div class="error">{{ $message }}</div>@enderror</div>
            <div class="foot"><button type="button" class="btn" data-close>Cancel</button><button type="submit" class="btn danger">Delete permanently</button></div>
        </form>
    </div>
</div>
@endsection

@push('scripts')
<script>
(function () {
    const menus = () => document.querySelectorAll('.action-menu.open');
    const closeAll = () => menus().forEach((m) => m.classList.remove('open'));
    document.addEventListener('click', (e) => {
        const btn = e.target.closest('[data-menu]');
        if (!btn) { if (!e.target.closest('.action-menu')) closeAll(); return; }
        const menu = btn.nextElementSibling;
        const wasOpen = menu.classList.contains('open');
        closeAll();
        if (wasOpen) return;
        menu.classList.add('open');
        const r = btn.getBoundingClientRect();
        const h = menu.offsetHeight, w = menu.offsetWidth;
        menu.style.left = Math.max(8, r.right - w) + 'px';
        menu.style.top = (r.bottom + h + 8 > window.innerHeight ? Math.max(8, r.top - h - 4) : r.bottom + 4) + 'px';
    });
    document.addEventListener('click', (e) => { if (e.target.closest('[data-edit]')) closeAll(); });
    window.addEventListener('scroll', closeAll, true);
    window.addEventListener('resize', closeAll);
})();
</script>
@endpush
