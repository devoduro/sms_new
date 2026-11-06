@extends('layouts.app')
@section('title', 'Credit Bundles')

@section('content')
<div class="page-head">
    <div><h1>Credit bundles</h1><p>What customers can buy. 1 credit = 1 SMS (a long message uses 2 or more). The price is in GHS.</p></div>
    <button class="btn primary" type="button" data-modal-open="addModal"><i class="bi bi-plus-lg"></i> New bundle</button>
</div>

<div class="card">
    @if ($bundles->isEmpty())
        <div class="empty"><i class="bi bi-box-seam"></i><strong>No bundles yet</strong>Create one so customers can buy credits.</div>
    @else
        <div class="table-wrap"><table>
            <thead><tr><th>Name</th><th class="right">Credits</th><th class="right">Price (GHS)</th><th class="right">Per SMS</th><th class="right">Order</th><th>Status</th><th></th></tr></thead>
            <tbody>
            @foreach ($bundles as $b)
                <tr>
                    <td><b>{{ $b->name }}</b></td>
                    <td class="right mono">{{ number_format($b->credits) }}</td>
                    <td class="right mono">{{ number_format($b->price, 2) }}</td>
                    <td class="right mono muted">{{ rtrim(rtrim(number_format($b->rate, 4), '0'), '.') }}</td>
                    <td class="right mono muted">{{ $b->sort }}</td>
                    <td>@if ($b->is_active)<span class="badge ok">On sale</span>@else<span class="badge muted">Hidden</span>@endif</td>
                    <td class="right nowrap">
                        <button class="btn sm" type="button" data-edit="editModal" data-action="{{ route('admin.bundles.update', $b) }}" data-json="{{ json_encode(['name' => $b->name, 'credits' => $b->credits, 'price' => $b->price, 'sort' => $b->sort, 'is_active' => $b->is_active ? '1' : '0']) }}"><i class="bi bi-pencil"></i></button>
                        <form method="post" action="{{ route('admin.bundles.destroy', $b) }}" style="display:inline" data-confirm-title="Delete bundle" data-confirm="Delete “{{ $b->name }}”? If customers already bought it, it is only hidden.">@csrf @method('DELETE')<button class="btn sm danger" type="submit"><i class="bi bi-trash"></i></button></form>
                    </td>
                </tr>
            @endforeach
            </tbody>
        </table></div>
    @endif
</div>

@foreach ([['addModal', 'New bundle', route('admin.bundles.store'), false], ['editModal', 'Edit bundle', '', true]] as [$id, $title, $action, $isEdit])
<div class="modal-backdrop {{ $errors->any() && old('_modal') === $id ? 'open' : '' }}" id="{{ $id }}">
    <div class="modal">
        <h2>{{ $title }}</h2>
        <form method="post" action="{{ $action }}">
            @csrf @if ($isEdit) @method('PUT') @endif
            <input type="hidden" name="_modal" value="{{ $id }}">
            <div class="field"><label>Name *</label><input type="text" name="name" required maxlength="80" value="{{ old('_modal') === $id ? old('name') : '' }}">@if (old('_modal') === $id)@error('name')<div class="error">{{ $message }}</div>@enderror @endif</div>
            <div class="form-grid">
                <div class="field"><label>Credits *</label><input type="number" name="credits" required min="1" value="{{ old('_modal') === $id ? old('credits') : '' }}">@if (old('_modal') === $id)@error('credits')<div class="error">{{ $message }}</div>@enderror @endif</div>
                <div class="field"><label>Price (GHS) *</label><input type="number" name="price" required min="0.1" step="0.01" value="{{ old('_modal') === $id ? old('price') : '' }}">@if (old('_modal') === $id)@error('price')<div class="error">{{ $message }}</div>@enderror @endif</div>
            </div>
            <div class="form-grid">
                <div class="field"><label>Display order</label><input type="number" name="sort" min="0" value="{{ old('_modal') === $id ? old('sort', 0) : 0 }}"></div>
                <div class="field"><label>On sale</label><select name="is_active"><option value="1">Yes</option><option value="0">Hidden</option></select></div>
            </div>
            <div class="foot"><button type="button" class="btn" data-close>Cancel</button><button type="submit" class="btn primary">Save</button></div>
        </form>
    </div>
</div>
@endforeach
@endsection
