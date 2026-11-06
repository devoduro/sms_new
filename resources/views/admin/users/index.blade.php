@extends('layouts.app')
@section('title', 'Users')

@section('content')
<div class="page-head">
    <div><h1>Users</h1><p>{{ number_format($totals['users']) }} account(s) · customers hold {{ number_format($totals['credits']) }} credits in total.</p></div>
</div>

<div class="card">
    <form method="get" class="row" style="margin-bottom:16px">
        <div class="grow"><input type="search" name="q" value="{{ request('q') }}" placeholder="Search name, email or phone…"></div>
        <select name="status" style="width:auto" onchange="this.form.submit()">
            <option value="">All accounts</option>
            <option value="inactive" @selected(request('status') === 'inactive')>Deactivated</option>
        </select>
        <button class="btn" type="submit">Search</button>
    </form>

    @if ($users->isEmpty())
        <div class="empty"><i class="bi bi-people"></i><strong>No users found</strong></div>
    @else
        <div class="table-wrap"><table>
            <thead><tr><th>Name</th><th>Email</th><th class="hide-sm">Phone</th><th class="right">Credits</th><th>Status</th><th>Joined</th><th></th></tr></thead>
            <tbody>
            @foreach ($users as $u)
                <tr>
                    <td><a href="{{ route('admin.users.show', $u) }}"><b>{{ $u->name }}</b></a> @if ($u->isAdmin())<span class="tag">owner</span>@endif</td>
                    <td class="muted">{{ $u->email }}</td>
                    <td class="hide-sm mono muted">{{ $u->phone }}</td>
                    <td class="right mono">{{ $u->isAdmin() ? '—' : number_format($u->credits) }}</td>
                    <td>@if ($u->is_active)<span class="badge ok">Active</span>@else<span class="badge bad">Deactivated</span>@endif</td>
                    <td class="muted nowrap">{{ $u->created_at->format('d M Y') }}</td>
                    <td class="right"><a class="btn sm" href="{{ route('admin.users.show', $u) }}">Manage</a></td>
                </tr>
            @endforeach
            </tbody>
        </table></div>
    @endif
    {{ $users->links() }}
</div>
@endsection
