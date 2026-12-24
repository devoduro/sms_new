<!doctype html>
<html lang="en">
<head>
    <meta charset="utf-8">
    <meta name="viewport" content="width=device-width, initial-scale=1">
    <title>Create account · {{ config('app.name') }}</title>
    @include('partials.fonts')
    <link rel="stylesheet" href="https://cdn.jsdelivr.net/npm/bootstrap-icons@1.11.3/font/bootstrap-icons.min.css">
    <link rel="stylesheet" href="{{ asset('css/app.css') }}?v={{ filemtime(public_path('css/app.css')) }}">
</head>
<body>
<div class="auth">
    @include('partials.auth-art', [
        'title' => 'Start sending bulk SMS', 'highlight' => 'In Minutes',
        'lead' => 'Create your account and buy credits with Mobile Money. Credits are added the moment your payment is confirmed.',
        'points' => ['bi-shield-check' => 'Your own contacts and reports', 'bi-phone' => 'Mobile Money accepted'] + ($bonus > 0 ? ['bi-gift' => 'Free ' . number_format($bonus) . ' welcome credits when you sign up'] : []),
    ])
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
        @include('partials.auth-trust')
    </section>
</div>
<script src="{{ asset('js/app.js') }}"></script>
</body>
</html>
