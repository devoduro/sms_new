@extends('layouts.app')
@section('title', 'Sender IDs')

@section('content')
<div class="page-head">
    <div><h1>Sender IDs</h1><p>The name your recipients see instead of a phone number. mNotify must approve each one before you can send with it.</p></div>
    <div class="actions">
        @if ($senders->where('status', '!=', 'approved')->isNotEmpty())
            <form method="post" action="{{ route('sender-ids.refresh') }}">@csrf<button class="btn" type="submit"><i class="bi bi-arrow-repeat"></i> Check pending</button></form>
        @endif
        <button class="btn primary" type="button" data-modal-open="addModal"><i class="bi bi-plus-lg"></i> Add sender ID</button>
    </div>
</div>

<div class="card">
    @if ($senders->isEmpty())
        <div class="empty"><i class="bi bi-fingerprint"></i><strong>No sender IDs yet</strong>Request a new one, or add one that is already approved on your mNotify account.</div>
    @else
        <div class="table-wrap"><table>
            <thead><tr><th>Name</th><th>Purpose</th><th>Status</th><th>Last checked</th><th></th></tr></thead>
            <tbody>
            @foreach ($senders as $s)
                <tr>
                    <td><b>{{ $s->name }}</b> @if ($s->is_default)<span class="tag">default</span>@endif</td>
                    <td class="muted">{{ \Illuminate\Support\Str::limit($s->purpose, 60) ?: '—' }}</td>
                    <td><span class="badge {{ ['approved' => 'ok', 'pending' => 'warn', 'rejected' => 'bad'][$s->status] ?? 'muted' }}">{{ ucfirst($s->status) }}</span></td>
                    <td class="muted nowrap">{{ $s->last_checked_at?->diffForHumans() ?? 'never' }}</td>
                    <td class="right nowrap">
                        @if ($s->status !== 'approved')
                            <form method="post" action="{{ route('sender-ids.refresh.one', $s) }}" style="display:inline">@csrf<button class="btn sm" type="submit"><i class="bi bi-arrow-repeat"></i> Check status</button></form>
                        @elseif (!$s->is_default)
                            <form method="post" action="{{ route('sender-ids.default', $s) }}" style="display:inline">@csrf<button class="btn sm" type="submit">Make default</button></form>
                        @endif
                        <form method="post" action="{{ route('sender-ids.destroy', $s) }}" style="display:inline" data-confirm-title="Remove sender ID" data-confirm="Remove {{ $s->name }} from this app? It stays registered at mNotify.">@csrf @method('DELETE')
                            <button class="btn sm danger" type="submit"><i class="bi bi-trash"></i></button></form>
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
            <label class="check"><input type="checkbox" name="existing" value="1" @checked(old('existing'))>
                <span>It is already registered on my mNotify account<div class="muted small" style="font-weight:400">Don't send a new request — just add it here and check its status.</div></span></label>
            <div class="foot"><button type="button" class="btn" data-close>Cancel</button><button type="submit" class="btn primary">Add</button></div>
        </form>
    </div>
</div>
@endsection
