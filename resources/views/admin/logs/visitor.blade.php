@extends('layouts.app')
@section('title', 'Visitor')

@section('content')
<div class="page-head">
    <div><h1>{{ $latest->user->name ?? 'Visitor (not signed in)' }}</h1><p>{{ $latest->device }} · {{ $latest->browser }} on {{ $latest->os }} · {{ $latest->ip }}</p></div>
    <a class="btn" href="{{ route('admin.visitors') }}"><i class="bi bi-arrow-left"></i> All visitors</a>
</div>
<div class="card">
    <div class="table-wrap"><table>
        <thead><tr><th>Time</th><th>Page</th><th>Signed in as</th><th>IP address</th><th>Came from</th></tr></thead>
        <tbody>
        @foreach ($visits as $v)
            <tr><td class="muted nowrap">{{ $v->created_at->format('d M Y, H:i:s') }}</td><td class="mono">/{{ ltrim($v->page, '/') }}</td><td>{{ $v->user->name ?? '—' }}</td><td class="mono muted">{{ $v->ip }}</td><td class="muted">{{ $v->referrer ?? '—' }}</td></tr>
        @endforeach
        </tbody>
    </table></div>
    {{ $visits->links() }}
</div>
@endsection
