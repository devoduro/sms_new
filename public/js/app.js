/* Bulk SMS — small vanilla-JS helpers (no build step). */
(function () {
  'use strict';

  const $ = (s, r) => (r || document).querySelector(s);
  const $$ = (s, r) => Array.from((r || document).querySelectorAll(s));

  /* ---------- toast ---------- */
  const toast = $('#toast');
  if (toast) setTimeout(() => toast.remove(), 7000);

  /* ---------- live balance: every 20s while the tab is visible, and as soon as you come back to it ---------- */
  const chip = $('#balanceChip');
  if (chip) {
    let busy = false;
    let stopped = false;
    const refresh = async () => {
      if (busy || stopped || document.hidden) return;
      busy = true;
      try {
        const r = await fetch(chip.dataset.url, { headers: { Accept: 'application/json' }, cache: 'no-store' });
        if (r.status === 401 || r.redirected) { stopped = true; return; } // signed out
        if (!r.ok) return;
        const b = await r.json();
        if (b.signature === chip.dataset.signature) return;
        chip.dataset.signature = b.signature;
        if ($('[data-reload-on-balance]')) { location.reload(); return; }
        chip.innerHTML = b.chip;
        if (b.credits !== null) $$('[data-credits]').forEach((el) => { el.textContent = b.credits; });
      } catch (_) {
        /* offline: try again next time */
      } finally {
        busy = false;
      }
    };
    setInterval(refresh, 20000);
    document.addEventListener('visibilitychange', refresh);
    window.addEventListener('focus', refresh);
  }

  /* ---------- dropdown ---------- */
  document.addEventListener('click', (e) => {
    $$('.dropdown.open').forEach((d) => { if (!d.contains(e.target)) d.classList.remove('open'); });
    const sb = $('#sidebar');
    if (sb && sb.classList.contains('open') && !sb.contains(e.target) && !e.target.closest('.icon-btn')) sb.classList.remove('open');
  });

  /* ---------- modals ---------- */
  function openModal(id) { const m = document.getElementById(id); if (m) m.classList.add('open'); return m; }
  function closeModals() { $$('.modal-backdrop.open').forEach((m) => m.classList.remove('open')); }
  window.openModal = openModal;

  document.addEventListener('click', (e) => {
    const opener = e.target.closest('[data-modal-open]');
    if (opener) { e.preventDefault(); openModal(opener.dataset.modalOpen); return; }
    if (e.target.closest('[data-close]') || e.target.classList.contains('modal-backdrop')) closeModals();
  });
  document.addEventListener('keydown', (e) => { if (e.key === 'Escape') closeModals(); });

  /* ---------- confirm before submitting ---------- */
  let pendingForm = null;
  document.addEventListener('submit', (e) => {
    const form = e.target;
    const msg = form.dataset.confirm || (e.submitter && e.submitter.dataset.confirm);
    if (!msg || form.dataset.confirmed) return;
    e.preventDefault();
    pendingForm = { form, submitter: e.submitter };
    $('#confirmTitle').textContent = form.dataset.confirmTitle || 'Are you sure?';
    $('#confirmBody').textContent = msg;
    openModal('confirmModal');
  });
  const yes = $('#confirmYes');
  if (yes) yes.addEventListener('click', () => {
    if (!pendingForm) return;
    pendingForm.form.dataset.confirmed = '1';
    closeModals();
    pendingForm.form.requestSubmit ? pendingForm.form.requestSubmit(pendingForm.submitter) : pendingForm.form.submit();
  });

  /* ---------- fill an edit modal from a row ---------- */
  document.addEventListener('click', (e) => {
    const btn = e.target.closest('[data-edit]');
    if (!btn) return;
    const modal = openModal(btn.dataset.edit);
    const form = $('form', modal);
    form.action = btn.dataset.action;
    const data = JSON.parse(btn.dataset.json || '{}');
    $$('[name]', form).forEach((el) => {
      const name = el.name.replace('[]', '');
      if (el.type === 'checkbox' && el.name.endsWith('[]')) {
        el.checked = Array.isArray(data[name]) && data[name].map(String).includes(el.value);
      } else if (name in data) {
        el.value = data[name] ?? '';
      }
    });
  });

  /* ---------- select-all + bulk bar ---------- */
  const all = $('[data-check-all]');
  function syncBulk() {
    const boxes = $$('input[name="ids[]"]');
    const n = boxes.filter((b) => b.checked).length;
    const bar = $('#bulkbar, [data-bulkbar]');
    if (bar) { bar.classList.toggle('hidden', n === 0); const c = $('#bulkcount'); if (c) c.textContent = n; }
    if (all) all.checked = n > 0 && n === boxes.length;
  }
  if (all) all.addEventListener('change', () => { $$('input[name="ids[]"]').forEach((b) => (b.checked = all.checked)); syncBulk(); });
  document.addEventListener('change', (e) => { if (e.target.matches('input[name="ids[]"]')) syncBulk(); });

  /* ---------- SMS character counter ---------- */
  const GSM = "@£$¥èéùìòÇ\nØø\rÅåΔ_ΦΓΛΩΠΨΣΘΞÆæßÉ !\"#¤%&'()*+,-./0123456789:;<=>?¡ABCDEFGHIJKLMNOPQRSTUVWXYZÄÖÑÜ§¿abcdefghijklmnopqrstuvwxyzäöñüà";
  const GSM_EXT = '^{}\\[~]|€\f';
  window.smsStats = function (text) {
    let gsm = true, len = 0;
    for (const ch of text) {
      if (GSM.includes(ch)) len += 1;
      else if (GSM_EXT.includes(ch)) len += 2;
      else { gsm = false; break; }
    }
    if (!gsm) len = Array.from(text).length;
    const single = gsm ? 160 : 70, multi = gsm ? 153 : 67;
    const parts = len === 0 ? 0 : (len <= single ? 1 : Math.ceil(len / multi));
    const cap = parts <= 1 ? single : parts * multi;
    return { gsm, len, parts, perPart: parts <= 1 ? single : multi, remaining: Math.max(0, cap - len) };
  };

  $$('textarea[data-counter]').forEach((ta) => {
    const box = document.getElementById(ta.dataset.counter);
    const update = () => {
      const s = window.smsStats(ta.value);
      if (box) {
        box.querySelector('[data-k=enc]').textContent = s.gsm ? 'GSM' : 'Unicode';
        box.querySelector('[data-k=len]').textContent = s.len;
        box.querySelector('[data-k=per]').textContent = s.perPart;
        box.querySelector('[data-k=rem]').textContent = s.remaining;
        box.querySelector('[data-k=parts]').textContent = s.parts;
      }
      ta.dispatchEvent(new CustomEvent('sms:change', { bubbles: true, detail: s }));
    };
    ta.addEventListener('input', update);
    ta.addEventListener('change', update);
    ta.updateCounter = update;
    update();
  });

  /* ---------- insert a {placeholder} / template into a textarea ---------- */
  document.addEventListener('click', (e) => {
    const chip = e.target.closest('[data-insert]');
    if (!chip) return;
    const ta = document.getElementById(chip.dataset.target);
    if (!ta) return;
    const start = ta.selectionStart ?? ta.value.length, end = ta.selectionEnd ?? ta.value.length;
    ta.value = ta.value.slice(0, start) + chip.dataset.insert + ta.value.slice(end);
    ta.focus();
    ta.selectionStart = ta.selectionEnd = start + chip.dataset.insert.length;
    ta.dispatchEvent(new Event('input', { bubbles: true }));
  });
  $$('select[data-template-for]').forEach((sel) => sel.addEventListener('change', () => {
    const ta = document.getElementById(sel.dataset.templateFor);
    const opt = sel.selectedOptions[0];
    if (ta && opt && opt.dataset.body) { ta.value = opt.dataset.body; ta.dispatchEvent(new Event('input', { bubbles: true })); ta.focus(); }
    sel.selectedIndex = 0;
  }));

  /* ---------- schedule toggle ---------- */
  $$('[data-schedule-toggle]').forEach((cb) => {
    const box = document.getElementById(cb.dataset.scheduleToggle);
    const apply = () => { if (box) box.classList.toggle('hidden', !cb.checked); document.dispatchEvent(new Event('sms:schedule')); };
    cb.addEventListener('change', apply);
    apply();
  });

  /* ---------- prevent double submits ---------- */
  document.addEventListener('submit', (e) => {
    if (e.defaultPrevented) return;
    const f = e.target;
    if (f.dataset.once === undefined) return;
    const b = $('button[type=submit]:not([data-keep])', f);
    if (b) setTimeout(() => { b.disabled = true; b.dataset.label = b.innerHTML; b.innerHTML = '<i class="bi bi-hourglass-split"></i> Working…'; }, 0);
  });
})();
