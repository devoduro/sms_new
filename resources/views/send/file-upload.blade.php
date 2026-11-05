@extends('layouts.app')
@section('title', 'Excel / File SMS')

@section('content')
<div class="page-head">
    <div>
        <h1>Excel / File SMS</h1>
        <p>Upload a spreadsheet and send a personalised message to every row.</p>
    </div>
    <div class="tabs">
        <a href="{{ route('send') }}">Quick SMS</a>
        <a class="active" href="{{ route('file-sms') }}">Excel / File SMS</a>
    </div>
</div>

<div class="grid side">
    <div class="card">
        <div class="card-title"><span class="step">1. Upload your file</span></div>
        <form method="post" action="{{ route('file-sms.upload') }}" enctype="multipart/form-data" data-once>
            @csrf
            <div class="field">
                <label for="file">Spreadsheet (.xlsx, .xls or .csv, up to 10 MB)</label>
                <input id="file" type="file" name="file" accept=".xlsx,.xls,.csv,.txt" required>
                @error('file')<div class="error">{{ $message }}</div>@enderror
            </div>
            <button class="btn primary" type="submit"><i class="bi bi-upload"></i> Upload &amp; continue</button>
        </form>
    </div>

    <div class="card" style="margin-top:0">
        <div class="card-title"><span class="step">How it works</span></div>
        <ol class="muted" style="margin:0;padding-left:18px">
            <li>The first row must be column headings.</li>
            <li>One column holds the phone number.</li>
            <li>Either write the message in a column, or write one template using the other columns, e.g. <code>Dear {name}, you owe {balance}.</code></li>
        </ol>
        <p style="margin-top:14px"><a class="btn sm" href="{{ route('file-sms.sample') }}"><i class="bi bi-download"></i> Download sample file</a></p>
    </div>
</div>
@endsection
