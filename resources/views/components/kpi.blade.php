@props(['color' => 'blue', 'icon', 'label', 'value', 'sub' => null, 'change' => null, 'unit' => '%', 'href' => null])
{{-- One headline number. `change` is against the period before; null means there is nothing to compare with. --}}
@php $tag = $href ? 'a' : 'div'; @endphp
<{{ $tag }} @if ($href) href="{{ $href }}" @endif class="card stat tile {{ $color }}">
    <div>
        <div class="label">{{ $label }}</div>
        <div class="value">{{ $value }}</div>
        @if ($change !== null || $sub)
            <div class="foot-line">
                @if ($change !== null)<span class="delta" title="Compared with the period before"><i class="bi {{ $change > 0 ? 'bi-arrow-up' : ($change < 0 ? 'bi-arrow-down' : 'bi-dash') }}"></i>{{ rtrim(rtrim(number_format(abs($change), 1), '0'), '.') }}{{ $unit }}</span>@endif
                @if ($sub)<span>{{ $sub }}</span>@endif
            </div>
        @endif
    </div>
    <div class="ico"><i class="bi {{ $icon }}"></i></div>
</{{ $tag }}>
