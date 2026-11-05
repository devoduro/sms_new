@extends('layouts.app')
@section('title', 'Contacts')

@section('content')
<div class="page-head">
    <div>
        <h1>Contacts</h1>
        <p>{{ number_format($total) }} contact(s) in your address book.</p>
    </div>
    <div class="actions">
        <a class="btn" href="{{ route('import.school') }}"><i class="bi bi-mortarboard"></i> Import school data</a>
        <a class="btn" href="{{ route('contacts.import') }}"><i class="bi bi-upload"></i> Import file</a>
        <a class="btn" href="{{ route('contacts.export', request()->query()) }}"><i class="bi bi-download"></i> Export</a>
        <button class="btn primary" type="button" data-modal-open="addModal"><i class="bi bi-plus-lg"></i> Add contact</button>
    </div>
</div>

<div class="card">
    <form method="get" class="row" style="margin-bottom:16px">
        <div class="grow"><input type="search" name="q" value="{{ request('q') }}" placeholder="Search name, number or email…"></div>
        <select name="group" style="width:auto" onchange="this.form.submit()">
            <option value="">All groups</option>
            @foreach ($groups as $g)<option value="{{ $g->id }}" @selected(request('group') == $g->id)>{{ $g->name }}</option>@endforeach
        </select>
        <select name="status" style="width:auto" onchange="this.form.submit()">
            <option value="">Any status</option>
            <option value="active" @selected(request('status') === 'active')>Active</option>
            <option value="opted_out" @selected(request('status') === 'opted_out')>Opted out</option>
        </select>
        <button class="btn" type="submit">Search</button>
        @if (request()->hasAny(['q', 'group', 'status']))<a class="btn" href="{{ route('contacts.index') }}">Clear</a>@endif
    </form>

    <form method="post" action="{{ route('contacts.bulk') }}" id="bulkForm">
        @csrf
        <div class="bulkbar hidden" id="bulkbar">
            <b><span id="bulkcount">0</span> selected</b>
            <select name="action" id="bulkAction" style="width:auto" onchange="document.getElementById('bulkGroup').classList.toggle('hidden', !['add_group','remove_group'].includes(this.value))">
                <option value="add_group">Add to group</option>
                <option value="remove_group">Remove from group</option>
                <option value="opt_out">Mark opted out</option>
                <option value="opt_in">Mark active</option>
                <option value="delete">Delete</option>
            </select>
            <select name="group_id" id="bulkGroup" style="width:auto">
                @foreach ($groups as $g)<option value="{{ $g->id }}">{{ $g->name }}</option>@endforeach
            </select>
            <button class="btn sm primary" type="submit">Apply</button>
        </div>

        @if ($contacts->isEmpty())
            <div class="empty"><i class="bi bi-person-lines-fill"></i><strong>No contacts found</strong>Add a contact, import a file or import school data.</div>
        @else
            <div class="table-wrap"><table>
                <thead><tr>
                    <th style="width:32px"><input type="checkbox" data-check-all aria-label="Select all"></th>
                    <th>Name</th><th>Phone</th><th class="hide-sm">Email</th><th>Groups</th><th>Status</th><th></th>
                </tr></thead>
                <tbody>
                @foreach ($contacts as $c)
                    <tr>
                        <td><input type="checkbox" name="ids[]" value="{{ $c->id }}"></td>
                        <td><b>{{ $c->name ?: '—' }}</b>@if ($c->custom1)<div class="muted small">{{ $c->custom1 }}@if ($c->custom2) · {{ $c->custom2 }}@endif</div>@endif</td>
                        <td class="mono nowrap">{{ $c->pretty_phone }}</td>
                        <td class="hide-sm muted">{{ $c->email }}</td>
                        <td>@foreach ($c->groups as $g)<span class="tag">{{ $g->name }}</span>@endforeach</td>
                        <td>@if ($c->is_opted_out)<span class="badge bad">Opted out</span>@else<span class="badge ok">Active</span>@endif</td>
                        <td class="right nowrap">
                            <a class="btn sm" href="{{ route('send', ['numbers' => $c->phone]) }}" title="Send SMS"><i class="bi bi-send"></i></a>
                            <button class="btn sm" type="button" title="Edit" data-edit="editModal" data-action="{{ route('contacts.update', $c) }}"
                                data-json="{{ json_encode(['name' => $c->name, 'phone' => $c->pretty_phone, 'email' => $c->email, 'custom1' => $c->custom1, 'custom2' => $c->custom2, 'group_ids' => $c->groups->pluck('id')]) }}"><i class="bi bi-pencil"></i></button>
                            <button class="btn sm danger" type="submit" form="del-{{ $c->id }}" title="Delete"><i class="bi bi-trash"></i></button>
                        </td>
                    </tr>
                @endforeach
                </tbody>
            </table></div>
        @endif
    </form>

    @foreach ($contacts as $c)
        <form id="del-{{ $c->id }}" method="post" action="{{ route('contacts.destroy', $c) }}" data-confirm="Delete {{ $c->name ?: $c->pretty_phone }}? This cannot be undone." data-confirm-title="Delete contact">@csrf @method('DELETE')</form>
    @endforeach

    {{ $contacts->links() }}
</div>

{{-- add / edit modals --}}
@foreach ([['addModal', 'Add contact', route('contacts.store'), false], ['editModal', 'Edit contact', '', true]] as [$id, $title, $action, $isEdit])
<div class="modal-backdrop {{ $errors->any() && old('_modal') === $id ? 'open' : '' }}" id="{{ $id }}">
    <div class="modal">
        <h2>{{ $title }}</h2>
        <form method="post" action="{{ $action }}">
            @csrf
            @if ($isEdit) @method('PUT') @endif
            <input type="hidden" name="_modal" value="{{ $id }}">
            <div class="field"><label>Name</label><input type="text" name="name" value="{{ old('_modal') === $id ? old('name') : '' }}"></div>
            <div class="field"><label>Phone number *</label><input type="text" name="phone" required placeholder="0241234567" value="{{ old('_modal') === $id ? old('phone') : '' }}">
                @if (old('_modal') === $id)@error('phone')<div class="error">{{ $message }}</div>@enderror @endif</div>
            <div class="field"><label>Email</label><input type="email" name="email" value="{{ old('_modal') === $id ? old('email') : '' }}"></div>
            <div class="form-grid">
                <div class="field"><label>Custom 1 <span class="muted">({custom1})</span></label><input type="text" name="custom1"></div>
                <div class="field"><label>Custom 2 <span class="muted">({custom2})</span></label><input type="text" name="custom2"></div>
            </div>
            @if ($groups->isNotEmpty())
                <div class="field"><label>Groups</label>
                    <div class="group-pick" style="max-height:150px">
                        @foreach ($groups as $g)<label><input type="checkbox" name="group_ids[]" value="{{ $g->id }}"><span>{{ $g->name }}</span></label>@endforeach
                    </div>
                </div>
            @endif
            <div class="foot"><button type="button" class="btn" data-close>Cancel</button><button type="submit" class="btn primary">Save</button></div>
        </form>
    </div>
</div>
@endforeach
@endsection
