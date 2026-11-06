@extends('layouts.app')
@section('title', 'Sender IDs')

@section('content')
<div class="page-head">
    <div><h1>Sender IDs</h1><p>The name your recipients see instead of a phone number. mNotify must approve each one before you can send with it.</p></div>
    <div class="actions">
        @if ($senders->isNotEmpty())
            <form method="post" action="{{ route('sender-ids.refresh') }}" data-once>@csrf<button class="btn" type="submit"><i class="bi bi-patch-check"></i> Verify with mNotify</button></form>
        @endif
        <button class="btn primary" type="button" data-modal-open="addModal"><i class="bi bi-plus-lg"></i> Add sender ID</button>
    </div>
</div>

<div class="card">
    @if ($senders->isEmpty())
        <div class="empty"><i class="bi bi-fingerprint"></i><strong>No sender IDs yet</strong>Request one, then wait for approval (usually within a working day).</div>
    @else
        <div class="table-wrap"><table>
            <thead><tr><th>Name</th>@if ($isAdmin)<th>Owner</th>@endif<th>Purpose</th><th>Status</th><th>Last checked</th><th></th></tr></thead>
            <tbody>
            @foreach ($senders as $s)
                @php $mine = $s->user_id === auth()->id(); @endphp
                <tr>
                    <td><b>{{ $s->name }}</b> @if ($s->is_default && $mine)<span class="tag">default</span>@endif @if ($s->is_shared)<span class="tag" style="background:var(--ok-bg);color:var(--ok)">shared</span>@endif</td>
                    @if ($isAdmin)<td class="muted">{{ $s->owner->name ?? '—' }}</td>@endif
                    <td class="muted">{{ \Illuminate\Support\Str::limit($s->purpose, 50) ?: '—' }}</td>
                    <td><span class="badge {{ $s->status_class }}">{{ $s->status_label }}</span>@if ($s->status === 'approved' && $s->last_checked_at)<div class="muted small"><i class="bi bi-patch-check-fill" style="color:var(--ok)"></i> active</div>@endif</td>
                    <td class="muted nowrap">{{ $s->last_checked_at?->diffForHumans() ?? 'never' }}</td>
                    <td class="right nowrap">
                        @if ($isAdmin || $mine)
                            <form method="post" action="{{ route('sender-ids.refresh.one', $s) }}" style="display:inline">@csrf<button class="btn sm" type="submit"><i class="bi bi-arrow-repeat"></i> Verify</button></form>
                            @if ($s->status === 'approved' && !$s->is_default && $mine)
                                <form method="post" action="{{ route('sender-ids.default', $s) }}" style="display:inline">@csrf<button class="btn sm" type="submit">Make default</button></form>
                            @endif
                        @endif
                        @if ($isAdmin && $s->status === 'approved')
                            <form method="post" action="{{ route('admin.sender-ids.share', $s) }}" style="display:inline">@csrf<button class="btn sm" type="submit" title="Let every user send with this sender ID">{{ $s->is_shared ? 'Unshare' : 'Share with all' }}</button></form>
                        @endif
                        @if ($isAdmin || $mine)
                            <form method="post" action="{{ route('sender-ids.destroy', $s) }}" style="display:inline" data-confirm-title="Remove sender ID" data-confirm="Remove {{ $s->name }} from this app? It stays registered at mNotify.">@csrf @method('DELETE')
                                <button class="btn sm danger" type="submit"><i class="bi bi-trash"></i></button></form>
                        @endif
                    </td>
                </tr>
            @endforeach
            </tbody>
        </table></div>
    @endif
</div>

<div class="modal-backdrop {{ $errors->any() ? 'open' : '' }}" id="addModal">
    <div class="modal">
        <h2>Add sender ID</h2>
        <form method="post" action="{{ route('sender-ids.store') }}" data-once>
            @csrf
            <div class="field">
                <label for="sname">Sender ID *</label>
                <input id="sname" type="text" name="name" required maxlength="11" value="{{ old('name') }}" placeholder="MyBrand">
                <div class="hint">3–11 characters: letters, numbers, spaces, dash, underscore.</div>
                @error('name')<div class="error">{{ $message }}</div>@enderror
            </div>
            <div class="field">
                <label for="purpose">What will you use it for?</label>
                <input id="purpose" type="text" name="purpose" maxlength="255" value="{{ old('purpose') }}" placeholder="e.g. Notices to parents and staff">
                @error('purpose')<div class="error">{{ $message }}</div>@enderror
            </div>
            @if ($isAdmin)
                <label class="check"><input type="checkbox" name="existing" value="1" @checked(old('existing'))>
                    <span>It is already registered on the mNotify account<div class="muted small" style="font-weight:400">Don't send a new request — just add it here and check its status.</div></span></label>
            @endif
            <div class="foot"><button type="button" class="btn" data-close>Cancel</button><button type="submit" class="btn primary">Add</button></div>
        </form>
    </div>
</div>
@endsection
