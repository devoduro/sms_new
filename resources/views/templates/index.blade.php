@extends('layouts.app')
@section('title', 'Templates')

@section('content')
<div class="page-head">
    <div><h1>Message templates</h1><p>Save messages you send often. Use {name}, {first_name}, {custom1}… to personalise.</p></div>
    <button class="btn primary" type="button" data-modal-open="addModal"><i class="bi bi-plus-lg"></i> New template</button>
</div>

<div class="pill-tabs" style="margin-bottom:16px">
    <a href="{{ route('templates.index') }}" class="{{ !$tab ? 'active' : '' }}">My templates <span class="count">{{ $templates->count() }}</span></a>
    @foreach ($library as $key => $cat)
        <a href="{{ route('templates.index', ['tab' => $key]) }}" class="{{ $tab === $key ? 'active' : '' }}">{{ $cat['label'] }} <span class="count">{{ count($cat['items']) }}</span></a>
    @endforeach
</div>

@if ($tab)
    <p class="muted" style="margin-bottom:14px">Ready-made messages, each one SMS long. <b>[BUSINESS]</b> becomes the sender ID you choose; fill in any other [BLANK] yourself before sending.@if ($tab === 'owner') {credits} is filled in only when you send to your portal customers.@endif</p>
    <div class="library">
        @foreach ($library[$tab]['items'] as $key => $t)
            <div class="card">
                <h2>{{ $t['title'] }}</h2>
                <p>{{ $t['body'] }}</p>
                <div class="foot">
                    <a class="btn primary sm" href="{{ route('send', ['template' => $key] + ($tab === 'owner' ? ['customers' => 'all'] : [])) }}"><i class="bi bi-send"></i> Use</a>
                    <form method="post" action="{{ route('templates.store') }}" data-once>@csrf
                        <input type="hidden" name="title" value="{{ $t['title'] }}"><input type="hidden" name="body" value="{{ $t['body'] }}">
                        <button class="btn sm" type="submit"><i class="bi bi-bookmark-plus"></i> Save to my templates</button></form>
                </div>
            </div>
        @endforeach
    </div>
@else
<div class="card">
    @if ($templates->isEmpty())
        <div class="empty"><i class="bi bi-card-text"></i><strong>No templates yet</strong>Create one, or pick a ready-made message from the tabs above.</div>
    @else
        <div class="table-wrap"><table>
            <thead><tr><th>Title</th><th>Message</th><th class="right">Parts</th><th></th></tr></thead>
            <tbody>
            @foreach ($templates as $t)
                <tr>
                    <td><b>{{ $t->title }}</b></td>
                    <td class="muted">{{ \Illuminate\Support\Str::limit($t->body, 110) }}</td>
                    <td class="right mono">{{ \App\Support\Sms::parts($t->body) }}</td>
                    <td class="right nowrap">
                        <a class="btn sm" href="{{ route('send', ['template' => $t->id]) }}" title="Use this template" aria-label="Use {{ $t->title }}"><i class="bi bi-send"></i></a>
                        <button class="btn sm" type="button" data-edit="editModal" data-action="{{ route('templates.update', $t) }}" data-json="{{ json_encode(['title' => $t->title, 'body' => $t->body]) }}"><i class="bi bi-pencil"></i></button>
                        <form method="post" action="{{ route('templates.destroy', $t) }}" style="display:inline" data-confirm-title="Delete template" data-confirm="Delete “{{ $t->title }}”?">@csrf @method('DELETE')
                            <button class="btn sm danger" type="submit"><i class="bi bi-trash"></i></button></form>
                    </td>
                </tr>
            @endforeach
            </tbody>
        </table></div>
    @endif
</div>
@endif

@foreach ([['addModal', 'New template', route('templates.store'), false], ['editModal', 'Edit template', '', true]] as [$id, $title, $action, $isEdit])
<div class="modal-backdrop {{ $errors->any() && old('_modal') === $id ? 'open' : '' }}" id="{{ $id }}">
    <div class="modal">
        <h2>{{ $title }}</h2>
        <form method="post" action="{{ $action }}">
            @csrf @if ($isEdit) @method('PUT') @endif
            <input type="hidden" name="_modal" value="{{ $id }}">
            <div class="field"><label>Title *</label><input type="text" name="title" required maxlength="120" value="{{ old('_modal') === $id ? old('title') : '' }}"></div>
            <div class="field"><label>Message *</label><textarea name="body" id="body-{{ $id }}" required maxlength="2000" data-counter="counter-{{ $id }}">{{ old('_modal') === $id ? old('body') : '' }}</textarea>
                <div class="counter" id="counter-{{ $id }}">
                    <span class="chip">LENGTH <b data-k="len">0</b></span><span class="chip">PER MESSAGE <b data-k="per">160</b></span>
                    <span class="chip">REMAINING <b data-k="rem">160</b></span><span class="chip">PARTS <b data-k="parts">0</b></span><span class="chip">ENCODING <b data-k="enc">GSM</b></span>
                </div>
                @if (old('_modal') === $id)@error('body')<div class="error">{{ $message }}</div>@enderror @endif
            </div>
            <div class="foot"><button type="button" class="btn" data-close>Cancel</button><button type="submit" class="btn primary">Save</button></div>
        </form>
    </div>
</div>
@endforeach
@endsection
