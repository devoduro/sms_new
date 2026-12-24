{{-- Left panel of every signed-out page. Expects $title and $highlight; optional $lead and $points (icon => text). --}}
<section class="auth-art">
    <div class="copy">
        <div class="mark"><span><i class="bi bi-chat-dots-fill"></i></span>{{ config('app.name') }}</div>
        <h1>{{ $title }} <em>{{ $highlight }}</em></h1>
        <p class="lead">{{ $lead ?? 'Send to groups, pasted numbers or a spreadsheet, under your own sender ID, and see what was delivered.' }}</p>
    </div>

    {{-- Decoration only: an example message, not live data. --}}
    <div class="scene" aria-hidden="true">
        <div class="ring"></div>
        <div class="handset">
            <div class="notch"></div>
            <div class="from"><i class="bi bi-person-circle"></i> YourBrand</div>
            <div class="bubble">Hi Ama, your order is ready for pickup. Thank you!</div>
            <div class="bubble short">See you at 4pm.</div>
            <div class="when">Delivered <i class="bi bi-check2-all"></i></div>
        </div>
        <div class="float f1"><i class="bi bi-check-lg green"></i><div><b>Message delivered</b><small>Just now</small></div></div>
        <div class="float f2"><i class="bi bi-fingerprint amber"></i><div><small class="cap">Sender ID</small><b>YourBrand</b></div></div>
        <div class="float f3"><i class="bi bi-coin pale"></i><div><b>Buy credits</b><small>Mobile Money</small></div></div>
    </div>

    <ul class="points">
        @foreach ($points ?? ['bi-people' => 'Groups and spreadsheets', 'bi-clock-history' => 'Schedule ahead', 'bi-bar-chart' => 'Delivery reports'] as $icon => $text)
            <li><i class="bi {{ $icon }}"></i> {{ $text }}</li>
        @endforeach
    </ul>
</section>
