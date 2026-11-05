@extends('layouts.app')
@section('title', 'Send SMS')

@section('content')
<div class="page-head">
    <div>
        <h1>Send SMS</h1>
        <p>One message, broadcast to groups, individual numbers or both.</p>
    </div>
    <div class="tabs">
        <a class="active" href="{{ route('send') }}">Quick SMS</a>
        <a href="{{ route('file-sms') }}">Excel / File SMS</a>
    </div>
</div>

@if ($senders->isEmpty())
    <div class="alert warn"><i class="bi bi-exclamation-triangle"></i> You need an approved sender ID before you can send. <a href="{{ route('sender-ids.index') }}">Add or check your sender IDs</a>.</div>
@endif

<form method="post" action="{{ route('send.store') }}" id="composeForm" data-once data-confirm-title="Send this message?">
    @csrf
    <div class="grid side">
        <div class="stack">
            <div class="card">
                <div class="card-title"><span class="step">1. Audience</span><a class="small" href="{{ route('groups.index') }}">Manage groups</a></div>

                @if ($groups->isEmpty())
                    <p class="muted" style="margin-bottom:14px">No groups yet. <a href="{{ route('contacts.import') }}">Import contacts</a> or <a href="{{ route('import.school') }}">import school data</a>, or just enter numbers below.</p>
                @else
                    <label>Contact groups</label>
                    <div class="group-pick">
                        @foreach ($groups as $g)
                            <label>
                                <input type="checkbox" name="group_ids[]" value="{{ $g->id }}" @checked(in_array($g->id, old('group_ids', $preselectGroup ? [$preselectGroup] : [])))>
                                <span>{{ $g->name }}</span><span class="n">{{ number_format($g->contacts_count) }}</span>
                            </label>
                        @endforeach
                    </div>
                @endif

                <div class="field" style="margin-top:18px">
                    <label for="numbers">Phone numbers <span class="muted">(optional)</span></label>
                    <textarea id="numbers" name="numbers" style="min-height:80px" placeholder="0241234567, 0201234567&#10;one per line, or separated by commas">{{ old('numbers', $preselectNumbers) }}</textarea>
                    <div class="hint">Ghana numbers can be written as 024…, 23324… or +23324…. Duplicates are removed automatically. Contacts who opted out are skipped.</div>
                    @error('numbers')<div class="error">{{ $message }}</div>@enderror
                </div>
                <div id="audienceNotes" class="small muted"></div>
            </div>

            <div class="card">
                <div class="card-title"><span class="step">2. Sender identity</span></div>
                <div class="field">
                    <label for="sender_id">Sender ID</label>
                    <select id="sender_id" name="sender_id" required>
                        <option value="">Select a sender ID</option>
                        @foreach ($senders as $s)
                            <option value="{{ $s->name }}" @selected(old('sender_id', $s->is_default ? $s->name : '') === $s->name)>{{ $s->name }}</option>
                        @endforeach
                    </select>
                    <div class="hint">Only approved sender IDs are listed.</div>
                    @error('sender_id')<div class="error">{{ $message }}</div>@enderror
                </div>
            </div>

            <div class="card">
                <div class="card-title">
                    <span class="step">3. Compose message</span>
                    @if ($templates->isNotEmpty())
                        <select data-template-for="message" style="width:auto;padding:6px 10px">
                            <option value="">Use a template…</option>
                            @foreach ($templates as $t)<option data-body="{{ $t->body }}">{{ $t->title }}</option>@endforeach
                        </select>
                    @endif
                </div>
                <div class="field">
                    <label for="message">Message</label>
                    <textarea id="message" name="message" data-counter="counter" placeholder="Type your broadcast message…" required>{{ old('message') }}</textarea>
                    @error('message')<div class="error">{{ $message }}</div>@enderror
                    <div class="chips">
                        <span class="muted small" style="align-self:center">Personalise:</span>
                        @foreach (['{name}', '{first_name}', '{phone}', '{custom1}', '{custom2}'] as $p)
                            <button type="button" data-insert="{{ $p }}" data-target="message">{{ $p }}</button>
                        @endforeach
                    </div>
                    <div class="counter" id="counter">
                        <span class="chip">ENCODING <b data-k="enc">GSM</b></span>
                        <span class="chip">LENGTH <b data-k="len">0</b></span>
                        <span class="chip">PER MESSAGE <b data-k="per">160</b></span>
                        <span class="chip">REMAINING <b data-k="rem">160</b></span>
                        <span class="chip">SMS PARTS <b data-k="parts">0</b></span>
                    </div>
                </div>

                <div class="field">
                    <label class="check"><input type="checkbox" name="schedule" value="1" data-schedule-toggle="scheduleBox" @checked(old('schedule'))> Schedule for later</label>
                    <div id="scheduleBox" style="margin-top:10px;max-width:280px" class="hidden">
                        <input type="datetime-local" name="scheduled_at" value="{{ old('scheduled_at') }}" min="{{ now()->addMinutes(2)->format('Y-m-d\TH:i') }}">
                        <div class="hint">Server time ({{ config('app.timezone') }}). Scheduled sends need the scheduler running — see Settings.</div>
                        @error('scheduled_at')<div class="error">{{ $message }}</div>@enderror
                    </div>
                </div>

                <div class="field">
                    <label for="name">Campaign name <span class="muted">(optional)</span></label>
                    <input id="name" type="text" name="name" value="{{ old('name') }}" maxlength="120" placeholder="e.g. November fee reminder">
                </div>
            </div>
        </div>

        <div class="stack">
            <div class="card" style="margin-top:0">
                <div class="card-title"><span class="step">Preview</span></div>
                <div class="phone-preview" id="samplePreview"><span class="muted">Your message will appear here, personalised for the first recipient.</span></div>
                <div class="hint">Placeholders are filled in for each person. Missing details become blank.</div>
            </div>
            <div class="card">
                <div class="card-title"><span class="step">Tips</span></div>
                <ul class="muted" style="margin:0;padding-left:18px">
                    <li>160 characters fit in one SMS (70 if you use emoji or special symbols).</li>
                    <li>Each SMS part uses one credit per recipient.</li>
                    <li>Need a different message per person? Use <a href="{{ route('file-sms') }}">Excel / File SMS</a>.</li>
                </ul>
            </div>
        </div>
    </div>

    <div class="sendbar">
        <div>
            <div class="sub">Broadcasting to</div>
            <div class="big"><span id="recipCount">0</span> <span style="font-size:15px;font-weight:500" class="sub">recipients · <span id="creditCount">0</span> credits</span></div>
        </div>
        <button type="submit" class="btn primary lg" id="sendBtn"><i class="bi bi-send"></i> <span id="sendLabel">Send Message</span></button>
    </div>
</form>
@endsection

@push('scripts')
<script>
(function () {
    const form = document.getElementById('composeForm');
    const msg = document.getElementById('message');
    const numbers = document.getElementById('numbers');
    const sandbox = @json($sandbox);
    let timer = null, last = { recipients: 0, credits: 0 };

    function payload() {
        const fd = new FormData();
        fd.append('message', msg.value);
        fd.append('numbers', numbers.value);
        form.querySelectorAll('input[name="group_ids[]"]:checked').forEach((c) => fd.append('group_ids[]', c.value));
        return fd;
    }

    async function refresh() {
        try {
            const res = await fetch(@json(route('send.preview')), {
                method: 'POST', body: payload(),
                headers: { 'X-CSRF-TOKEN': document.querySelector('meta[name=csrf-token]').content, 'Accept': 'application/json' },
            });
            if (!res.ok) return;
            const d = await res.json();
            last = d;
            document.getElementById('recipCount').textContent = d.recipients.toLocaleString();
            document.getElementById('creditCount').textContent = d.credits.toLocaleString();
            document.getElementById('samplePreview').textContent = d.sample || '';
            if (!d.sample) document.getElementById('samplePreview').innerHTML = '<span class="muted">Your message will appear here, personalised for the first recipient.</span>';
            const notes = [];
            if (d.invalid_count) notes.push(d.invalid_count + ' invalid number(s) will be skipped (' + d.invalid.join(', ') + (d.invalid_count > d.invalid.length ? '…' : '') + ')');
            if (d.duplicates) notes.push(d.duplicates + ' duplicate(s) removed');
            if (d.opted_out) notes.push(d.opted_out + ' opted-out contact(s) skipped');
            document.getElementById('audienceNotes').textContent = notes.join(' · ');
            setConfirm();
        } catch (e) { /* offline: keep last numbers */ }
    }

    function setConfirm() {
        const sched = form.querySelector('[name=schedule]').checked;
        form.dataset.confirm = (sched ? 'Schedule this message for ' : 'Send this message now to ') + last.recipients.toLocaleString() + ' recipient(s), using about ' +
            last.credits.toLocaleString() + ' SMS credit(s)?' + (sandbox ? ' (Sandbox mode: nothing will really be sent.)' : '');
        document.getElementById('sendLabel').textContent = sched ? 'Schedule Message' : 'Send Message';
        document.getElementById('sendBtn').disabled = last.recipients === 0;
    }

    function queue() { clearTimeout(timer); timer = setTimeout(refresh, 350); }
    msg.addEventListener('input', queue);
    numbers.addEventListener('input', queue);
    form.addEventListener('change', queue);
    document.addEventListener('sms:schedule', setConfirm);
    refresh();
})();
</script>
@endpush
