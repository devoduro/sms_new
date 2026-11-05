@extends('layouts.app')
@section('title', 'Groups')

@section('content')
<div class="page-head">
    <div><h1>Groups</h1><p>Organise contacts into groups and message a whole group at once.</p></div>
    <button class="btn primary" type="button" data-modal-open="addModal"><i class="bi bi-plus-lg"></i> New group</button>
</div>

<div class="card">
    @if ($groups->isEmpty())
        <div class="empty"><i class="bi bi-collection"></i><strong>No groups yet</strong>Create a group, or import contacts into a new one.</div>
    @else
        <div class="table-wrap"><table>
            <thead><tr><th>Group</th><th>Description</th><th class="right">Contacts</th><th></th></tr></thead>
            <tbody>
            @foreach ($groups as $g)
                <tr>
                    <td><a href="{{ route('contacts.index', ['group' => $g->id]) }}"><b>{{ $g->name }}</b></a></td>
                    <td class="muted">{{ $g->description }}</td>
                    <td class="right mono">{{ number_format($g->contacts_count) }}</td>
                    <td class="right nowrap">
                        <a class="btn sm primary" href="{{ route('send', ['group' => $g->id]) }}"><i class="bi bi-send"></i> Message</a>
                        <button class="btn sm" type="button" data-edit="editModal" data-action="{{ route('groups.update', $g) }}" data-json="{{ json_encode(['name' => $g->name, 'description' => $g->description]) }}"><i class="bi bi-pencil"></i></button>
                        <form method="post" action="{{ route('groups.destroy', $g) }}" style="display:inline" data-confirm-title="Delete group" data-confirm="Delete “{{ $g->name }}”? Its {{ $g->contacts_count }} contact(s) are kept.">@csrf @method('DELETE')
                            <button class="btn sm danger" type="submit"><i class="bi bi-trash"></i></button></form>
                    </td>
                </tr>
            @endforeach
            </tbody>
        </table></div>
    @endif
</div>

@foreach ([['addModal', 'New group', route('groups.store'), false], ['editModal', 'Edit group', '', true]] as [$id, $title, $action, $isEdit])
<div class="modal-backdrop {{ $errors->any() && old('_modal') === $id ? 'open' : '' }}" id="{{ $id }}">
    <div class="modal">
        <h2>{{ $title }}</h2>
        <form method="post" action="{{ $action }}">
            @csrf @if ($isEdit) @method('PUT') @endif
            <input type="hidden" name="_modal" value="{{ $id }}">
            <div class="field"><label>Name *</label><input type="text" name="name" required maxlength="100" value="{{ old('_modal') === $id ? old('name') : '' }}">
                @if (old('_modal') === $id)@error('name')<div class="error">{{ $message }}</div>@enderror @endif</div>
            <div class="field"><label>Description</label><input type="text" name="description" maxlength="255"></div>
            <div class="foot"><button type="button" class="btn" data-close>Cancel</button><button type="submit" class="btn primary">Save</button></div>
        </form>
    </div>
</div>
@endforeach
@endsection
