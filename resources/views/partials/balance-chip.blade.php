@if ($user->isAdmin())
    {{-- The live mNotify balance. Clicking asks mNotify again and shows its answer. --}}
    @if (!$balance)
        <a class="chip" href="{{ route('admin.settings') }}" title="Add your mNotify API key to see the balance"><i class="bi bi-key"></i> SMS: no API key</a>
    @else
        <form method="post" action="{{ route('admin.settings.test') }}" data-once>@csrf
            @if ($balance['ok'])
                <button class="chip" type="submit" title="Your mNotify SMS balance. Click to check again"><i class="bi bi-chat-dots"></i>
                    SMS: {{ number_format($balance['sms']) }}@if ($balance['bonus']) <span class="muted">+{{ number_format($balance['bonus']) }}</span>@endif</button>
            @else
                <button class="chip failed" type="submit" title="mNotify check failed: {{ ucfirst($balance['error']) }} Click to check again"><i class="bi bi-exclamation-triangle"></i> SMS: check failed</button>
            @endif
        </form>
    @endif
@else
    <a class="chip" href="{{ route('billing') }}" title="Your SMS credits. Click to buy more"><i class="bi bi-wallet2"></i> {{ number_format($user->credits) }} credits</a>
@endif
