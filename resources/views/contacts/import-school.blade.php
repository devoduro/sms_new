@extends('layouts.app')
@section('title', 'Import school data')

@section('content')
<div class="page-head">
    <div>
        <h1>Import school data</h1>
        <p>Bring phone numbers from the school portal database into your contacts and groups. The school data is only read, never changed.</p>
    </div>
    <a class="btn" href="{{ route('contacts.index') }}"><i class="bi bi-arrow-left"></i> Back to contacts</a>
</div>

<div class="card" style="margin-bottom:18px">
    <form method="get" class="row">
        <div class="grow">
            <label for="database">Source database</label>
            <input id="database" type="text" name="database" value="{{ $database }}" list="dblist" pattern="[A-Za-z0-9_]+" required>
            <datalist id="dblist">@foreach ($databases as $d)<option value="{{ $d }}">@endforeach</datalist>
            <div class="hint">MySQL databases on this server that contain a <code>students</code> table: {{ $databases ? implode(', ', $databases) : 'none found' }}.</div>
        </div>
        <button class="btn" type="submit" style="align-self:flex-start;margin-top:24px">Check database</button>
    </form>
</div>

@if ($error)
    <div class="alert bad"><i class="bi bi-x-circle"></i> {{ $error }}</div>
@else
    <form method="post" action="{{ route('import.school.run') }}" data-once data-confirm-title="Import contacts"
          data-confirm="Import the selected school contacts? Existing contacts with the same number are updated, not duplicated.">
        @csrf
        <input type="hidden" name="database" value="{{ $database }}">
        <div class="card">
            <div class="card-title"><span class="step">What to import</span></div>
            @error('sources')<div class="error" style="margin-bottom:10px">{{ $message }}</div>@enderror
            @error('database')<div class="error" style="margin-bottom:10px">{{ $message }}</div>@enderror
            <div class="table-wrap"><table>
                <thead><tr><th style="width:32px"></th><th>Contacts</th><th class="right">Records</th><th class="right">With a usable phone</th></tr></thead>
                <tbody>
                @foreach ($sources as $key => $src)
                    @php $p = $preview[$key] ?? ['rows' => 0, 'with_phone' => 0]; @endphp
                    <tr>
                        <td><input type="checkbox" name="sources[]" value="{{ $key }}" id="src-{{ $key }}" @checked(in_array($key, old('sources', $p['with_phone'] ? [$key] : [])))></td>
                        <td><label for="src-{{ $key }}" style="margin:0;cursor:pointer"><b>{{ $src['label'] }}</b><div class="muted small" style="font-weight:400">{{ $src['hint'] }}</div></label></td>
                        <td class="right mono">{{ number_format($p['rows']) }}</td>
                        <td class="right mono">@if ($p['with_phone'])<span class="badge ok">{{ number_format($p['with_phone']) }}</span>@else<span class="badge muted">0</span>@endif</td>
                    </tr>
                @endforeach
                </tbody>
            </table></div>

            @if (collect($preview)->sum('with_phone') === 0)
                <div class="alert warn" style="margin:16px 0 0"><i class="bi bi-exclamation-triangle"></i> No phone numbers were found in <b>{{ $database }}</b>. Try another database above, or add phone numbers to the school records first.</div>
            @endif

            <div class="field" style="margin-top:18px">
                <label class="check"><input type="checkbox" name="split_by_class" value="1" @checked(old('split_by_class'))>
                    <span>Create a separate group for each class<div class="muted small" style="font-weight:400">e.g. "Parents - Basic 4A". Otherwise everyone goes into one group per type ("Parents", "Teachers"…).</div></span></label>
            </div>
            <div class="alert" style="margin-bottom:0"><i class="bi bi-info-circle"></i>
                Parent contacts get the <b>parent's name</b> as <code>{name}</code>, the <b>pupil's name</b> as <code>{custom1}</code> and the <b>class</b> as <code>{custom2}</code> — e.g. “Dear {name}, {custom1} in {custom2} …”.</div>
            <div style="margin-top:18px"><button class="btn primary" type="submit"><i class="bi bi-box-arrow-in-down"></i> Import selected</button></div>
        </div>
    </form>
@endif
@endsection
