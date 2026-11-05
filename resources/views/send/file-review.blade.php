@extends('layouts.app')
@section('title', 'Excel / File SMS')

@section('content')
<div class="page-head">
    <div>
        <h1>Review &amp; send</h1>
        <p>{{ $file['name'] }} · {{ number_format(count($file['rows'])) }} data rows</p>
    </div>
    <a class="btn" href="{{ route('file-sms') }}"><i class="bi bi-arrow-left"></i> Choose another file</a>
</div>

<form method="post" action="{{ route('file-sms.send', $token) }}" data-once data-confirm-title="Send these messages?"
      data-confirm="Send a message to every valid row of this file? This uses SMS credit{{ $sandbox ? ' (sandbox mode: nothing is really sent)' : '' }}.">
    @csrf
    <div class="grid side">
        <div class="stack">
            <div class="card">
                <div class="card-title"><span class="step">2. Match your columns</span></div>
                <div class="form-grid">
                    <div class="field">
                        <label for="phone_column">Phone number column</label>
                        <select id="phone_column" name="phone_column" required>
                            @foreach ($file['headers'] as $h)<option value="{{ $h }}" @selected(old('phone_column', $guess['phone']) === $h)>{{ $h }}</option>@endforeach
                        </select>
                        @error('phone_column')<div class="error">{{ $message }}</div>@enderror
                    </div>
                    <div class="field">
                        <label for="name_column">Name column <span class="muted">(for reports)</span></label>
                        <select id="name_column" name="name_column">
                            <option value="">— none —</option>
                            @foreach ($file['headers'] as $h)<option value="{{ $h }}" @selected(old('name_column', $guess['name']) === $h)>{{ $h }}</option>@endforeach
                        </select>
                    </div>
                </div>

                <div class="field">
                    <label>Message source</label>
                    <label class="check" style="margin-bottom:8px"><input type="radio" name="message_mode" value="template" @checked(old('message_mode', $guess['message'] ? 'column' : 'template') === 'template')> Write one message using column placeholders</label>
                    <label class="check"><input type="radio" name="message_mode" value="column" @checked(old('message_mode', $guess['message'] ? 'column' : 'template') === 'column')> Each row already has its own message in a column</label>
                </div>

                <div id="modeTemplate">
                    <div class="field">
                        <label for="template">Message template</label>
                        <textarea id="template" name="template" data-counter="counter" placeholder="Dear {name}, …">{{ old('template') }}</textarea>
                        @error('template')<div class="error">{{ $message }}</div>@enderror
                        <div class="chips">
                            <span class="muted small" style="align-self:center">Insert column:</span>
                            @foreach ($file['headers'] as $h)<button type="button" data-insert="{{ '{' . $h . '}' }}" data-target="template">{{ '{' . $h . '}' }}</button>@endforeach
                        </div>
                        <div class="counter" id="counter">
                            <span class="chip">ENCODING <b data-k="enc">GSM</b></span>
                            <span class="chip">LENGTH <b data-k="len">0</b></span>
                            <span class="chip">PER MESSAGE <b data-k="per">160</b></span>
                            <span class="chip">REMAINING <b data-k="rem">160</b></span>
                            <span class="chip">SMS PARTS <b data-k="parts">0</b></span>
                        </div>
                    </div>
                </div>
                <div id="modeColumn" class="hidden">
                    <div class="field">
                        <label for="message_column">Message column</label>
                        <select id="message_column" name="message_column">
                            @foreach ($file['headers'] as $h)<option value="{{ $h }}" @selected(old('message_column', $guess['message']) === $h)>{{ $h }}</option>@endforeach
                        </select>
                        @error('message_column')<div class="error">{{ $message }}</div>@enderror
                    </div>
                </div>
            </div>

            <div class="card">
                <div class="card-title"><span class="step">Preview (first {{ count($preview) }} rows)</span></div>
                <div class="table-wrap"><table>
                    <thead><tr>@foreach ($file['headers'] as $h)<th>{{ $h }}</th>@endforeach</tr></thead>
                    <tbody>@foreach ($preview as $row)<tr>@foreach ($file['headers'] as $h)<td>{{ \Illuminate\Support\Str::limit($row[$h] ?? '', 40) }}</td>@endforeach</tr>@endforeach</tbody>
                </table></div>
            </div>
        </div>

        <div class="stack">
            <div class="card" style="margin-top:0">
                <div class="card-title"><span class="step">3. Sender &amp; schedule</span></div>
                <div class="field">
                    <label for="sender_id">Sender ID</label>
                    <select id="sender_id" name="sender_id" required>
                        <option value="">Select a sender ID</option>
                        @foreach ($senders as $s)<option value="{{ $s->name }}" @selected(old('sender_id', $s->is_default ? $s->name : '') === $s->name)>{{ $s->name }}</option>@endforeach
                    </select>
                    @error('sender_id')<div class="error">{{ $message }}</div>@enderror
                    @if ($senders->isEmpty())<div class="error">No approved sender ID. <a href="{{ route('sender-ids.index') }}">Add one</a>.</div>@endif
                </div>
                <div class="field">
                    <label for="name">Campaign name <span class="muted">(optional)</span></label>
                    <input id="name" type="text" name="name" maxlength="120" value="{{ old('name') }}">
                </div>
                <div class="field">
                    <label class="check"><input type="checkbox" name="schedule" value="1" data-schedule-toggle="scheduleBox" @checked(old('schedule'))> Schedule for later</label>
                    <div id="scheduleBox" class="hidden" style="margin-top:10px">
                        <input type="datetime-local" name="scheduled_at" value="{{ old('scheduled_at') }}" min="{{ now()->addMinutes(2)->format('Y-m-d\TH:i') }}">
                        @error('scheduled_at')<div class="error">{{ $message }}</div>@enderror
                    </div>
                </div>
                <button type="submit" class="btn primary lg" style="width:100%" @disabled($senders->isEmpty())><i class="bi bi-send"></i> Send messages</button>
            </div>
        </div>
    </div>
</form>
@endsection

@push('scripts')
<script>
(function () {
    const radios = document.querySelectorAll('input[name=message_mode]');
    function apply() {
        const mode = document.querySelector('input[name=message_mode]:checked').value;
        document.getElementById('modeTemplate').classList.toggle('hidden', mode !== 'template');
        document.getElementById('modeColumn').classList.toggle('hidden', mode !== 'column');
        document.getElementById('template').required = mode === 'template';
    }
    radios.forEach((r) => r.addEventListener('change', apply));
    apply();
})();
</script>
@endpush
