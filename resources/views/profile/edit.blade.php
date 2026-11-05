@extends('layouts.app')
@section('title', 'Profile')

@section('content')
<div class="page-head"><div><h1>Profile settings</h1><p>Your name, contact details and password.</p></div></div>

<form method="post" action="{{ route('profile.update') }}" class="card" style="max-width:640px" data-once>
    @csrf
    <div class="form-grid">
        <div class="field"><label for="name">Name</label><input id="name" type="text" name="name" value="{{ old('name', $user->name) }}" required>@error('name')<div class="error">{{ $message }}</div>@enderror</div>
        <div class="field"><label for="phone">Phone</label><input id="phone" type="text" name="phone" value="{{ old('phone', $user->phone) }}"></div>
    </div>
    <div class="field"><label for="email">Email</label><input id="email" type="email" name="email" value="{{ old('email', $user->email) }}" required>@error('email')<div class="error">{{ $message }}</div>@enderror</div>

    <h3 style="margin:22px 0 12px">Change password</h3>
    <div class="field"><label for="current_password">Current password</label><input id="current_password" type="password" name="current_password" autocomplete="current-password">@error('current_password')<div class="error">{{ $message }}</div>@enderror</div>
    <div class="form-grid">
        <div class="field"><label for="password">New password</label><input id="password" type="password" name="password" autocomplete="new-password">@error('password')<div class="error">{{ $message }}</div>@enderror</div>
        <div class="field"><label for="password_confirmation">Confirm new password</label><input id="password_confirmation" type="password" name="password_confirmation" autocomplete="new-password"></div>
    </div>
    <button class="btn primary" type="submit">Save changes</button>
</form>
@endsection
