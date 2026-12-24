<!doctype html>
<html lang="en">
<head>
    <meta charset="utf-8">
    <meta name="viewport" content="width=device-width, initial-scale=1">
    <title>Reset password · {{ config('app.name') }}</title>
    @include('partials.fonts')
    <link rel="stylesheet" href="https://cdn.jsdelivr.net/npm/bootstrap-icons@1.11.3/font/bootstrap-icons.min.css">
    <link rel="stylesheet" href="{{ asset('css/app.css') }}?v={{ filemtime(public_path('css/app.css')) }}">
</head>
<body>
<div class="auth">
    @include('partials.auth-art', ['title' => 'Back into your account,', 'highlight' => 'Made Simple', 'lead' => 'Enter the 6-digit code we texted you and choose a new password.'])
    <section class="auth-form">
        <form class="box" method="post" action="{{ url('reset-password') }}" data-once>
            @csrf
            <h1>Choose a new password</h1>
            @if (session('status'))<div class="alert" style="margin-top:12px"><i class="bi bi-chat-text"></i> {{ session('status') }}</div>@endif
            @if (session('sandbox_code'))<div class="alert warn"><i class="bi bi-bug"></i> Sandbox mode: no SMS was sent. Your code is <b>{{ session('sandbox_code') }}</b>.</div>@endif
            <div class="field" style="margin-top:18px">
                <label for="login">Email or phone number</label>
                <input id="login" type="text" name="login" value="{{ old('login', $login) }}" required autocomplete="username">
                @error('login')<div class="error">{{ $message }}</div>@enderror
            </div>
            <div class="field">
                <label for="code">6-digit code</label>
                <input id="code" type="text" name="code" inputmode="numeric" maxlength="6" required autofocus autocomplete="one-time-code">
                @error('code')<div class="error">{{ $message }}</div>@enderror
            </div>
            <div class="field"><label for="password">New password</label><input id="password" type="password" name="password" required autocomplete="new-password">@error('password')<div class="error">{{ $message }}</div>@enderror</div>
            <div class="field"><label for="password_confirmation">Confirm new password</label><input id="password_confirmation" type="password" name="password_confirmation" required autocomplete="new-password"></div>
            <button class="btn primary lg" style="width:100%" type="submit">Change password</button>
            <p class="muted" style="margin-top:18px;text-align:center"><a href="{{ route('password.forgot') }}">Send a new code</a> · <a href="{{ route('login') }}">Back to sign in</a></p>
        </form>
        @include('partials.auth-trust')
    </section>
</div>
<script src="{{ asset('js/app.js') }}"></script>
</body>
</html>
