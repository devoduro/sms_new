<?php

namespace App\Services;

use App\Models\Setting;
use Illuminate\Http\Client\ConnectionException;
use Illuminate\Http\Client\Pool;
use Illuminate\Http\Client\Response;
use Illuminate\Support\Facades\Cache;
use Illuminate\Support\Facades\Http;
use Illuminate\Support\Facades\Log;
use Illuminate\Support\Str;
use Throwable;

/**
 * Thin wrapper around the mNotify (BMS) REST API: https://developer.mnotify.com
 *
 *   POST /sms/quick          send one message to many numbers
 *   GET  /balance/sms        SMS credit balance
 *   POST /senderid/register  request a sender ID
 *   POST /senderid/status    check a sender ID
 *   GET  /campaign/{id}      delivery report of a send
 *
 * In "sandbox" mode (Settings) nothing leaves this server: sends are simulated so the app can be
 * demoed and tested without spending credits.
 */
class MNotifyClient
{
    public function isSandbox(): bool
    {
        return Setting::get('sandbox_mode', '1') === '1';
    }

    public function apiKey(): ?string
    {
        return Setting::get('mnotify_api_key') ?: config('services.mnotify.api_key') ?: null;
    }

    public function hasKey(): bool
    {
        return (bool) $this->apiKey();
    }

    private function url(string $path): string
    {
        return rtrim(config('services.mnotify.base_url'), '/') . '/' . ltrim($path, '/') . '?key=' . urlencode((string) $this->apiKey());
    }

    /** Connection errors quote the URL, and the URL carries the API key: never let it reach a screen or a log. */
    private function redact(string $message): string
    {
        $key = (string) $this->apiKey();

        return $key === '' ? $message : str_replace([$key, urlencode($key)], '***', $message);
    }

    /** @return array{ok: bool, sms: ?int, bonus: ?int, error: ?string} */
    public function balance(bool $fresh = false): array
    {
        if (!$this->hasKey()) {
            return ['ok' => false, 'sms' => null, 'bonus' => null, 'error' => 'No mNotify API key set.'];
        }
        if ($fresh) {
            Cache::forget('mnotify.balance');
        }

        if ($cached = Cache::get('mnotify.balance')) {
            return $cached;
        }
        $balance = $this->fetchBalance();
        // A failure is only remembered briefly, so a fixed key or IP shows up almost at once.
        Cache::put('mnotify.balance', $balance, $balance['ok'] ? 60 : 10);

        return $balance;
    }

    /** @return array{ok: bool, sms: ?int, bonus: ?int, error: ?string} */
    private function fetchBalance(): array
    {
        try {
            $r = Http::timeout(20)->acceptJson()->get($this->url('balance/sms'));
            $j = $r->json() ?? [];
            if (($j['status'] ?? '') === 'success') {
                return ['ok' => true, 'sms' => (int) ($j['balance'] ?? 0), 'bonus' => (int) ($j['bonus'] ?? 0), 'error' => null];
            }

            return ['ok' => false, 'sms' => null, 'bonus' => null, 'error' => $j['message'] ?? $j['error'] ?? "mNotify replied HTTP {$r->status()}"];
        } catch (Throwable $e) {
            return ['ok' => false, 'sms' => null, 'bonus' => null, 'error' => 'Could not reach mNotify: ' . $this->redact($e->getMessage())];
        }
    }

    /**
     * Send several batches (each: one message text to a list of numbers), a few at a time.
     *
     * @param  array<int, array{recipients: string[], message: string, sender: string}>  $batches
     * @return array<int, array{ok: bool, ref: ?string, accepted: ?array, error: ?string}>
     */
    public function sendBatches(array $batches): array
    {
        if ($this->isSandbox()) {
            return array_map(fn () => ['ok' => true, 'ref' => 'SBX-' . Str::upper(Str::random(8)), 'accepted' => null, 'error' => null], $batches);
        }
        if (!$this->hasKey()) {
            return array_map(fn () => ['ok' => false, 'ref' => null, 'accepted' => null, 'error' => 'No mNotify API key set (Settings).'], $batches);
        }

        $results = [];
        foreach (array_chunk($batches, 8, true) as $chunk) {
            $responses = Http::pool(function (Pool $pool) use ($chunk) {
                foreach ($chunk as $i => $b) {
                    $pool->as((string) $i)->timeout(90)->acceptJson()->asJson()->post($this->url('sms/quick'), [
                        'recipient' => array_values($b['recipients']),
                        'sender' => $b['sender'],
                        'message' => $b['message'],
                        'is_schedule' => false,
                        'schedule_date' => '',
                    ]);
                }
            });
            foreach ($chunk as $i => $b) {
                $results[$i] = $this->parseSend($responses[(string) $i] ?? null);
            }
        }
        Cache::forget('mnotify.balance');

        return $results;
    }

    private function parseSend($response): array
    {
        if (!$response instanceof Response) {
            $msg = $response instanceof ConnectionException ? $response->getMessage() : 'no response';

            return ['ok' => false, 'ref' => null, 'accepted' => null, 'error' => 'Could not reach mNotify: ' . Str::limit($this->redact($msg), 120)];
        }

        $j = $response->json() ?? [];
        $code = (string) ($j['code'] ?? '');
        if (($j['status'] ?? '') === 'success' || $code === '2000') {
            $summary = $j['summary'] ?? [];
            $accepted = isset($summary['numbers_sent']) && is_array($summary['numbers_sent'])
                ? array_map(fn ($n) => preg_replace('/\D/', '', (string) $n), $summary['numbers_sent']) : null;

            return ['ok' => true, 'ref' => (string) ($summary['_id'] ?? $summary['message_id'] ?? '') ?: null, 'accepted' => $accepted, 'error' => null];
        }

        Log::warning('mNotify send failed', ['http' => $response->status(), 'body' => Str::limit($response->body(), 500)]);

        return ['ok' => false, 'ref' => null, 'accepted' => null, 'error' => $this->describeError($code, $j['message'] ?? $j['error'] ?? null, $response->status())];
    }

    private function describeError(string $code, ?string $message, int $http): string
    {
        $known = [
            '1000' => 'Invalid mNotify API key.',
            '1002' => 'mNotify could not send the message.',
            '1003' => 'Not enough SMS credit. Top up your mNotify account.',
            '1004' => 'Invalid phone number.',
            '1005' => 'Invalid phone number.',
            '1006' => 'Invalid or unapproved sender ID.',
            '1008' => 'Message is empty.',
        ];

        return $known[$code] ?? ($message ?: "mNotify replied HTTP {$http}");
    }

    /** @return array{ok: bool, error: ?string} */
    public function registerSender(string $name, string $purpose): array
    {
        if ($this->isSandbox()) {
            return ['ok' => true, 'error' => null];
        }
        if (!$this->hasKey()) {
            return ['ok' => false, 'error' => 'No mNotify API key set (Settings).'];
        }
        try {
            $r = Http::timeout(30)->acceptJson()->asJson()->post($this->url('senderid/register'), ['sender_name' => $name, 'purpose' => $purpose]);
            $j = $r->json() ?? [];
            if (($j['status'] ?? '') === 'success' || (string) ($j['code'] ?? '') === '2000') {
                return ['ok' => true, 'error' => null];
            }

            return ['ok' => false, 'error' => $j['message'] ?? $j['error'] ?? "mNotify replied HTTP {$r->status()}"];
        } catch (Throwable $e) {
            return ['ok' => false, 'error' => 'Could not reach mNotify: ' . $this->redact($e->getMessage())];
        }
    }

    /**
     * Ask mNotify (POST /senderid/status) whether a sender ID is registered and approved.
     *
     * This is a read-only check, so it always goes to mNotify whenever an API key exists, even in
     * sandbox mode. Only with no key at all does sandbox pretend the ID is approved (for demos).
     *
     * status: approved | pending | on_hold | rejected | not_found. `ok` is false only when we could not
     * get an answer (no key, network error, unreadable reply): callers must then leave the stored status alone.
     *
     * @return array{ok: bool, status: ?string, error: ?string, simulated?: bool}
     */
    public function senderStatus(string $name): array
    {
        if (!$this->hasKey()) {
            return $this->isSandbox()
                ? ['ok' => true, 'status' => 'approved', 'error' => null, 'simulated' => true]
                : ['ok' => false, 'status' => null, 'error' => 'No mNotify API key set (Settings).'];
        }

        try {
            $r = Http::timeout(30)->acceptJson()->asJson()->post($this->url('senderid/status'), ['sender_name' => $name]);
            $j = $r->json() ?? [];

            if (($j['status'] ?? '') === 'success') {
                $raw = Str::lower(trim((string) ($j['summary']['status'] ?? '')));
                $status = self::mapSenderStatus($raw);

                return $status
                    ? ['ok' => true, 'status' => $status, 'error' => null]
                    : ['ok' => false, 'status' => null, 'error' => "mNotify returned a status we don't recognise (\"{$raw}\")."];
            }

            // mNotify answers HTTP 404 {"message":"sender id not found"} for a name that isn't registered.
            $message = (string) ($j['message'] ?? $j['error'] ?? '');
            if ($r->status() === 404 || Str::contains(Str::lower($message), 'not found')) {
                return ['ok' => true, 'status' => 'not_found', 'error' => null];
            }

            return ['ok' => false, 'status' => null, 'error' => $message ?: "mNotify replied HTTP {$r->status()}"];
        } catch (Throwable $e) {
            return ['ok' => false, 'status' => null, 'error' => 'Could not reach mNotify: ' . $this->redact($e->getMessage())];
        }
    }

    /** mNotify's own wording ("Approved", "Declined", "On Hold"...) -> approved | pending | on_hold | rejected, or null if unknown. */
    public static function mapSenderStatus(?string $raw): ?string
    {
        $raw = Str::lower(trim((string) $raw));

        return match (true) {
            $raw === '' => null,
            str_contains($raw, 'approv') && !str_contains($raw, 'disapprov') && !str_contains($raw, 'not approv') => 'approved',
            str_contains($raw, 'reject'), str_contains($raw, 'declin'), str_contains($raw, 'denied'), str_contains($raw, 'disapprov'), str_contains($raw, 'not approv') => 'rejected',
            str_contains($raw, 'hold'), str_contains($raw, 'suspend') => 'on_hold',
            str_contains($raw, 'pend'), str_contains($raw, 'review'), str_contains($raw, 'process') => 'pending',
            default => null,
        };
    }

    /**
     * Every sender ID on the master account (GET /senderid). Not in the public docs, but the BMS dashboard's
     * Sender IDs list is built from it. Rows: _id, sender_name, purpose, status, is_otp, otp_url.
     *
     * @return array<int, array<string,mixed>>|null null when it could not be read
     */
    public function senderList(): ?array
    {
        $j = $this->hasKey() ? $this->read('senderid') : null;

        return $j && ($j['status'] ?? '') === 'success' && is_array($j['summary'] ?? null) ? array_values($j['summary']) : null;
    }

    // ── Read-only helpers used by the BMS importer (always live: they never send or spend anything) ──

    /** @return array<string,mixed>|null decoded JSON, or null when the call failed */
    private function read(string $path, array $query = []): ?array
    {
        try {
            $r = Http::timeout(60)->acceptJson()->retry(2, 500, throw: false)->get($this->url($path) . ($query ? '&' . http_build_query($query) : ''));

            return $r->successful() ? ($r->json() ?? null) : null;
        } catch (Throwable) {
            return null;
        }
    }

    /** SMS credit balance on the master account, ignoring sandbox mode. */
    public function liveBalance(): ?array
    {
        $j = $this->hasKey() ? $this->read('balance/sms') : null;

        return $j && ($j['status'] ?? '') === 'success' ? ['sms' => (int) ($j['balance'] ?? 0), 'bonus' => (int) ($j['bonus'] ?? 0)] : null;
    }

    /** @return array<int, array{_id: int|string, group_name: string, total_contacts: int}>|null */
    public function groups(): ?array
    {
        $j = $this->read('group');

        return $j && isset($j['group_list']) ? $j['group_list'] : null;
    }

    /** @return array<int, array{_id: int|string, title: string, content: string}>|null */
    public function templates(): ?array
    {
        $j = $this->read('template');

        return $j && isset($j['template_list']) ? array_values((array) $j['template_list']) : null;
    }

    /**
     * Every page of a paginated list, as a generator of rows.
     *
     * @param  string  $listKey  the JSON key holding the rows (contacts_list, report...)
     */
    public function paginate(string $path, string $listKey, array $query = [], int $perPage = 500): \Generator
    {
        $page = 1;
        do {
            $j = $this->read($path, $query + ['per_page' => $perPage, 'page' => $page]);
            if (!$j) {
                throw new \RuntimeException("mNotify did not answer for {$path} (page {$page}). Check your API key and try again.");
            }
            $rows = $j[$listKey] ?? [];
            // A single object instead of a list (seen on the single-contact shape).
            if ($rows && array_keys($rows) !== range(0, count($rows) - 1)) {
                $rows = [$rows];
            }
            foreach ($rows as $row) {
                yield $row;
            }
            $last = (int) ($j['pagination']['last_page'] ?? $page);
            $page++;
        } while ($page <= $last);
    }

    /**
     * Delivery report for one send. Returns phone => 'delivered'|'failed'|'pending'.
     *
     * @return array{ok: bool, statuses: array<string,string>, error: ?string}
     */
    public function deliveryReport(string $ref, array $phones = []): array
    {
        if (str_starts_with($ref, 'SBX-')) {
            return ['ok' => true, 'statuses' => array_fill_keys($phones, 'delivered'), 'error' => null];
        }
        if (!$this->hasKey()) {
            return ['ok' => false, 'statuses' => [], 'error' => 'No mNotify API key set (Settings).'];
        }
        try {
            $r = Http::timeout(30)->acceptJson()->get($this->url('campaign/' . urlencode($ref)));
            $j = $r->json() ?? [];
            $rows = $j['report'] ?? $j['data'] ?? $j['summary']['report'] ?? null;
            if (!is_array($rows)) {
                return ['ok' => false, 'statuses' => [], 'error' => $j['message'] ?? $j['error'] ?? "No report available yet (HTTP {$r->status()})"];
            }

            $out = [];
            foreach ($rows as $row) {
                if (!is_array($row)) {
                    continue;
                }
                $phone = preg_replace('/\D/', '', (string) ($row['recipient'] ?? $row['phone'] ?? $row['to'] ?? $row['number'] ?? ''));
                $st = Str::lower(str_replace(['_', '-'], ' ', (string) ($row['status'] ?? '')));
                if ($phone === '') {
                    continue;
                }
                $out[$phone] = match (true) {
                    str_contains($st, 'undeliv'), str_contains($st, 'not deliv'), str_contains($st, 'fail'), str_contains($st, 'reject'), str_contains($st, 'expire') => 'failed',
                    str_contains($st, 'deliv') => 'delivered',
                    default => 'pending',
                };
            }

            return ['ok' => true, 'statuses' => $out, 'error' => null];
        } catch (Throwable $e) {
            return ['ok' => false, 'statuses' => [], 'error' => 'Could not reach mNotify: ' . $this->redact($e->getMessage())];
        }
    }
}
