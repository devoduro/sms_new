<!doctype html>
<html lang="en">
<head>
    <meta charset="utf-8">
    <meta name="viewport" content="width=device-width, initial-scale=1">
    <title>Sign in · {{ config('app.name') }}</title>
    <link rel="stylesheet" href="https://fonts.googleapis.com/css2?family=DM+Sans:wght@400;500;700&display=swap">
    <link rel="stylesheet" href="https://cdn.jsdelivr.net/npm/bootstrap-icons@1.11.3/font/bootstrap-icons.min.css">
    <link rel="stylesheet" href="{{ asset('css/app.css') }}">
</head>
<body>
<div class="auth">
    <section class="auth-art">
        <div class="brand-badge" style="background:#fff;color:var(--navy)"><i class="bi bi-chat-dots-fill"></i></div>
        <h1>Reach everyone with one message.</h1>
        <ul>
            <li><i class="bi bi-check2-circle"></i> Send to groups, pasted numbers or a spreadsheet</li>
            <li><i class="bi bi-check2-circle"></i> Personalise every message with names and details</li>
            <li><i class="bi bi-check2-circle"></i> Schedule, track delivery and download reports</li>
            <li><i class="bi bi-check2-circle"></i> Powered by the mNotify SMS gateway</li>
        </ul>
    </section>
    <section class="auth-form">
        <form class="box" method="post" action="{{ route('login') }}" data-once>
            @csrf
            <h1>Welcome back</h1>
            <p class="muted" style="margin:6px 0 24px">Sign in to {{ config('app.name') }}</p>

            <div class="field">
                <label for="email">Email</label>
                <input id="email" type="email" name="email" value="{{ old('email') }}" required autofocus autocomplete="username">
                @error('email')<div class="error">{{ $message }}</div>@enderror
            </div>
            <div class="field">
                <label for="password">Password</label>
                <input id="password" type="password" name="password" required autocomplete="current-password">
            </div>
            <label class="check" style="margin-bottom:20px"><input type="checkbox" name="remember" value="1"> Keep me signed in</label>
            <button class="btn primary lg" style="width:100%" type="submit">Sign in</button>
            @if ($registration)<p class="muted" style="margin-top:18px;text-align:center">New here? <a href="{{ route('register') }}">Create an account</a></p>@endif
        </form>
    </section>
</div>
<script src="{{ asset('js/app.js') }}"></script>
</body>
</html>
