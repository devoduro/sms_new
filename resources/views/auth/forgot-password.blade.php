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
    @include('partials.auth-art', ['title' => 'Back into your account,', 'highlight' => 'Made Simple', 'lead' => 'We text a 6-digit code to the phone number on your account. It works for 10 minutes.'])
    <section class="auth-form">
        <form class="box" method="post" action="{{ url('forgot-password') }}" data-once>
            @csrf
            <h1>Forgot your password?</h1>
            <p class="muted" style="margin:6px 0 24px">Enter your email or phone number and we will text a 6-digit code to the phone number on your account.</p>
            <div class="field">
                <label for="login">Email or phone number</label>
                <input id="login" type="text" name="login" value="{{ old('login') }}" required autofocus autocomplete="username">
                @error('login')<div class="error">{{ $message }}</div>@enderror
            </div>
            <button class="btn primary lg" style="width:100%" type="submit">Send code</button>
            <p class="muted" style="margin-top:18px;text-align:center"><a href="{{ route('password.reset') }}">I already have a code</a> · <a href="{{ route('login') }}">Back to sign in</a></p>
        </form>
        @include('partials.auth-trust')
    </section>
</div>
<script src="{{ asset('js/app.js') }}"></script>
</body>
</html>
