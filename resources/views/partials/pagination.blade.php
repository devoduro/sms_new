@if ($paginator->total() > 0)
<div class="pager">
    <div class="small">Showing {{ $paginator->firstItem() }}–{{ $paginator->lastItem() }} of {{ number_format($paginator->total()) }}</div>
    @if ($paginator->hasPages())
        <div class="pages">
            @if ($paginator->onFirstPage())
                <span class="off">Previous</span>
            @else
                <a href="{{ $paginator->previousPageUrl() }}">Previous</a>
            @endif
            @foreach ($elements as $element)
                @if (is_string($element))
                    <span class="off">…</span>
                @else
                    @foreach ($element as $page => $url)
                        @if ($page == $paginator->currentPage())
                            <span class="cur">{{ $page }}</span>
                        @else
                            <a href="{{ $url }}">{{ $page }}</a>
                        @endif
                    @endforeach
                @endif
            @endforeach
            @if ($paginator->hasMorePages())
                <a href="{{ $paginator->nextPageUrl() }}">Next</a>
            @else
                <span class="off">Next</span>
            @endif
        </div>
    @endif
</div>
@endif
