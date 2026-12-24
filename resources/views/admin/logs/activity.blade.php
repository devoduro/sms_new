@extends('layouts.app')
@section('title', 'Activity log')

@section('content')
<div class="page-head">
    <div><h1>Activity log</h1><p>What you and your customers did: sign-ins, sends, credits, account changes.</p></div>
    <a class="btn" href="{{ route('admin.visitors') }}"><i class="bi bi-people"></i> Visitors</a>
</div>

@if ($failedSignins >= 10)
    <div class="alert warn"><i class="bi bi-shield-exclamation"></i> {{ number_format($failedSignins) }} failed sign-ins in the last 24 hours. <a href="{{ route('admin.activity', ['group' => 'signin', 'failed' => 1]) }}">See them</a></div>
@endif

<div class="card">
    <form method="get" class="row" style="margin-bottom:16px">
        <div class="grow"><input type="search" name="q" value="{{ request('q') }}" placeholder="Search name, action, details or IP…" aria-label="Search the log"></div>
        <select name="group" aria-label="Type of activity" style="width:auto" onchange="this.form.submit()">
            <option value="">All activity</option>
            @foreach (\App\Models\ActivityLog::GROUPS as $key => $label)<option value="{{ $key }}" @selected($group === $key)>{{ $label }}</option>@endforeach
        </select>
        <label class="check"><input type="checkbox" name="failed" value="1" @checked($failed) onchange="this.form.submit()"> Failed only</label>
        <button class="btn" type="submit">Filter</button>
    </form>

    @if ($logs->isEmpty())
        <div class="empty"><i class="bi bi-journal-text"></i><strong>Nothing here yet</strong>Activity is recorded from now on.</div>
    @else
        <div class="table-wrap"><table>
            <thead><tr><th>Time</th><th>Who</th><th>Action</th><th>Details</th><th>Result</th><th>IP / device</th></tr></thead>
            <tbody>
            @foreach ($logs as $l)
                <tr>
                    <td class="muted nowrap" title="{{ $l->created_at->diffForHumans() }}">{{ $l->created_at->format('d M, H:i') }}</td>
                    <td>@if ($l->user_id && isset($existing[$l->user_id]))<a href="{{ route('admin.users.show', $l->user_id) }}"><b>{{ $l->user_name }}</b></a>@else{{ $l->user_name ?? 'Unknown' }}@endif
                        @if ($l->acting_admin_id)<div><span class="badge warn">done by owner</span></div>@endif</td>
                    <td>{{ $l->action }}</td>
                    <td class="muted" style="max-width:360px;overflow-wrap:anywhere">{{ $l->details ?? '—' }}</td>
                    <td><span class="badge {{ $l->ok ? 'ok' : 'bad' }}">{{ $l->ok ? 'Done' : 'Failed' }}</span></td>
                    <td class="muted small"><span class="mono">{{ $l->ip }}</span><br>{{ $l->device }}</td>
                </tr>
            @endforeach
            </tbody>
        </table></div>
    @endif
    {{ $logs->links() }}
</div>
<p class="muted small">Passwords and message texts are not stored here. Records are deleted after {{ \App\Models\ActivityLog::KEEP_DAYS }} days.</p>
@endsection
