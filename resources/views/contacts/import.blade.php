@extends('layouts.app')
@section('title', 'Import contacts')

@section('content')
<div class="page-head">
    <div>
        <h1>Import contacts</h1>
        <p>Add many contacts at once from an Excel or CSV file.</p>
    </div>
    <a class="btn" href="{{ route('contacts.index') }}"><i class="bi bi-arrow-left"></i> Back to contacts</a>
</div>

<div class="grid side">
    <div class="card">
        <form method="post" action="{{ route('contacts.import.store') }}" enctype="multipart/form-data" data-once>
            @csrf
            <div class="field">
                <label for="file">File (.xlsx, .xls or .csv, up to 10 MB)</label>
                <input id="file" type="file" name="file" accept=".xlsx,.xls,.csv,.txt" required>
                @error('file')<div class="error">{{ $message }}</div>@enderror
            </div>

            <div class="field">
                <label>Add everyone to these groups <span class="muted">(optional)</span></label>
                @if ($groups->isEmpty())
                    <p class="muted">No groups yet — create one below.</p>
                @else
                    <div class="group-pick" style="max-height:180px">
                        @foreach ($groups as $g)<label><input type="checkbox" name="group_ids[]" value="{{ $g->id }}"><span>{{ $g->name }}</span><span class="n">{{ $g->contacts()->count() }}</span></label>@endforeach
                    </div>
                @endif
            </div>
            <div class="field">
                <label for="new_group">…or create a new group</label>
                <input id="new_group" type="text" name="new_group" maxlength="100" placeholder="e.g. Customers">
            </div>
            <button class="btn primary" type="submit"><i class="bi bi-upload"></i> Import contacts</button>
        </form>
    </div>

    <div class="card" style="margin-top:0">
        <div class="card-title"><span class="step">File format</span></div>
        <p class="muted">Row 1 must be headings. Recognised columns:</p>
        <ul class="muted" style="padding-left:18px">
            <li><b>phone</b> (required) — also "mobile" or "number"</li>
            <li><b>name</b>, <b>email</b></li>
            <li><b>group</b> — group name(s); separate several with ;</li>
            <li><b>custom1</b>, <b>custom2</b> — extra details for personalised messages</li>
        </ul>
        <p class="muted">Numbers already in your contacts are updated, not duplicated. Invalid numbers are skipped.</p>
        <p style="margin-top:12px"><a class="btn sm" href="{{ route('contacts.import.sample') }}"><i class="bi bi-download"></i> Download sample file</a></p>
    </div>
</div>
@endsection
