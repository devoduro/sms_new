<!doctype html>
<html lang="en">
<head>
    <meta charset="utf-8">
    <meta name="viewport" content="width=device-width, initial-scale=1">
    <title>Sign in · {{ config('app.name') }}</title>
    @include('partials.fonts')
    <link rel="stylesheet" href="https://cdn.jsdelivr.net/npm/bootstrap-icons@1.11.3/font/bootstrap-icons.min.css">
    <link rel="stylesheet" href="{{ asset('css/app.css') }}?v={{ filemtime(public_path('css/app.css')) }}">
</head>
<body>
<div class="auth">
    @include('partials.auth-art', ['title' => 'Reach everyone with one message,', 'highlight' => 'Made Simple'])
    <section class="auth-form">
        <form class="box" method="post" action="{{ route('login') }}" data-once>
            @csrf
            <h1>Welcome back</h1>
            @if (session('status'))<div class="alert" style="margin-top:12px"><i class="bi bi-check-circle"></i> {{ session('status') }}</div>@endif
            <p class="muted" style="margin:6px 0 24px">Sign in to {{ config('app.name') }}</p>

            <div class="field">
                <label for="email">Email or phone number</label>
                <input id="email" type="text" name="email" value="{{ old('email') }}" required autofocus autocomplete="username" placeholder="you@example.com or 0244123456">
                @error('email')<div class="error">{{ $message }}</div>@enderror
            </div>
            <div class="field">
                <label for="password">Password</label>
                <div class="pw-wrap">
                    <input id="password" type="password" name="password" required autocomplete="current-password">
                    <button type="button" id="pwToggle" aria-label="Show password" aria-pressed="false"><i class="bi bi-eye"></i></button>
                </div>
                @error('password')<div class="error">{{ $message }}</div>@enderror
                <div class="hint" style="text-align:right"><a href="{{ route('password.forgot') }}">Forgot password?</a></div>
            </div>
            <label class="check" style="margin-bottom:20px"><input type="checkbox" name="remember" value="1"> Keep me signed in</label>
            <button class="btn primary lg" style="width:100%" type="submit">Sign in</button>
            @if ($registration)<p class="muted" style="margin-top:18px;text-align:center">New here? <a href="{{ route('register') }}">Create an account</a></p>@endif
        </form>
        @include('partials.auth-trust')
    </section>
</div>
<script src="{{ asset('js/app.js') }}"></script>
<script>
document.getElementById('pwToggle').addEventListener('click', function () {
    const input = document.getElementById('password'), show = input.type === 'password';
    input.type = show ? 'text' : 'password';
    this.setAttribute('aria-pressed', show);
    this.setAttribute('aria-label', show ? 'Hide password' : 'Show password');
    this.firstElementChild.className = show ? 'bi bi-eye-slash' : 'bi bi-eye';
});
</script>
</body>
</html>
