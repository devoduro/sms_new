<!doctype html>
<html lang="en">
<head>
    <meta charset="utf-8">
    <meta name="viewport" content="width=device-width, initial-scale=1">
    <title>Create account · {{ config('app.name') }}</title>
    <link rel="stylesheet" href="https://fonts.googleapis.com/css2?family=DM+Sans:wght@400;500;700&display=swap">
    <link rel="stylesheet" href="https://cdn.jsdelivr.net/npm/bootstrap-icons@1.11.3/font/bootstrap-icons.min.css">
    <link rel="stylesheet" href="{{ asset('css/app.css') }}">
</head>
<body>
<div class="auth">
    <section class="auth-art">
        <div class="brand-badge" style="background:#fff;color:var(--navy)"><i class="bi bi-chat-dots-fill"></i></div>
        <h1>Start sending bulk SMS in minutes.</h1>
        <ul>
            <li><i class="bi bi-check2-circle"></i> Create your account, buy credits with Mobile Money</li>
            <li><i class="bi bi-check2-circle"></i> Credits are added the moment your payment is confirmed</li>
            <li><i class="bi bi-check2-circle"></i> Your own contacts, groups, templates and reports</li>
            @if ($bonus > 0)<li><i class="bi bi-gift"></i> Free {{ number_format($bonus) }} welcome credits when you sign up</li>@endif
        </ul>
    </section>
    <section class="auth-form">
        <form class="box" method="post" action="{{ route('register') }}" data-once>
            @csrf
            <h1>Create your account</h1>
            <p class="muted" style="margin:6px 0 24px">Already registered? <a href="{{ route('login') }}">Sign in</a></p>

            <div class="field"><label for="name">Full name</label><input id="name" type="text" name="name" value="{{ old('name') }}" required autofocus>@error('name')<div class="error">{{ $message }}</div>@enderror</div>
            <div class="field"><label for="email">Email</label><input id="email" type="email" name="email" value="{{ old('email') }}" required autocomplete="username">@error('email')<div class="error">{{ $message }}</div>@enderror</div>
            <div class="field"><label for="phone">Phone <span class="muted">(optional)</span></label><input id="phone" type="text" name="phone" value="{{ old('phone') }}" placeholder="0241234567"></div>
            <div class="field"><label for="password">Password</label><input id="password" type="password" name="password" required autocomplete="new-password">@error('password')<div class="error">{{ $message }}</div>@enderror</div>
            <div class="field"><label for="password_confirmation">Confirm password</label><input id="password_confirmation" type="password" name="password_confirmation" required autocomplete="new-password"></div>
            <button class="btn primary lg" style="width:100%" type="submit">Create account</button>
        </form>
    </section>
</div>
<script src="{{ asset('js/app.js') }}"></script>
</body>
</html>
