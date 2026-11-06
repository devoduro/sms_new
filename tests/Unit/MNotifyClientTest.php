<?php

namespace Tests\Unit;

use App\Models\Setting;
use App\Services\MNotifyClient;
use Illuminate\Foundation\Testing\RefreshDatabase;
use Illuminate\Http\Client\ConnectionException;
use Illuminate\Http\Client\Request;
use Illuminate\Support\Facades\Cache;
use Illuminate\Support\Facades\Http;
use Tests\Concerns\MakesData;
use Tests\TestCase;

class MNotifyClientTest extends TestCase
{
    use MakesData, RefreshDatabase;

    private MNotifyClient $client;

    protected function setUp(): void
    {
        parent::setUp();
        $this->client = new MNotifyClient();
    }

    private function live(): void
    {
        config(['services.mnotify.api_key' => 'test-key']);
        Setting::put('sandbox_mode', '0');
    }

    /** Replace any earlier fakes: a second Http::fake() would not override the first. */
    private function reply(array $fakes): void
    {
        $factory = new \Illuminate\Http\Client\Factory();
        $factory->preventStrayRequests();
        $factory->fake($fakes);
        Http::swap($factory);
    }

    private function batch(string $msg = 'Hi', array $to = ['233241111111']): array
    {
        return ['recipients' => $to, 'message' => $msg, 'sender' => 'ACME'];
    }

    // ── mode & key ──────────────────────────────────────────────────────────

    public function test_sandbox_is_the_default_and_live_must_be_chosen(): void
    {
        $this->assertTrue($this->client->isSandbox());
        Setting::put('sandbox_mode', '0');
        $this->assertFalse($this->client->isSandbox());
        Setting::put('sandbox_mode', '1');
        $this->assertTrue($this->client->isSandbox());
    }

    public function test_a_key_saved_in_settings_beats_the_env_key(): void
    {
        $this->assertNull($this->client->apiKey());
        $this->assertFalse($this->client->hasKey());

        config(['services.mnotify.api_key' => 'env-key']);
        $this->assertSame('env-key', $this->client->apiKey());

        Setting::put('mnotify_api_key', 'saved-key');
        $this->assertSame('saved-key', $this->client->apiKey());
        $this->assertTrue($this->client->hasKey());
    }

    // ── balance ─────────────────────────────────────────────────────────────

    public function test_balance_without_a_key_explains_why_and_calls_nothing(): void
    {
        Http::fake();
        $r = $this->client->balance();
        $this->assertSame(['ok' => false, 'sms' => null, 'bonus' => null, 'error' => 'No mNotify API key set.'], $r);
        Http::assertNothingSent();
    }

    public function test_balance_reads_sms_and_bonus_and_is_cached_for_a_minute(): void
    {
        $this->live();
        Http::fake(['api.mnotify.com/api/balance/sms*' => Http::response(['status' => 'success', 'wallet' => '0', 'balance' => 52, 'bonus' => 4])]);

        $this->assertSame(['ok' => true, 'sms' => 52, 'bonus' => 4, 'error' => null], $this->client->balance());
        $this->client->balance();
        Http::assertSentCount(1);

        $this->client->balance(true);
        Http::assertSentCount(2);
        Http::assertSent(fn (Request $r) => $r->method() === 'GET' && str_contains($r->url(), 'balance/sms?key=test-key'));
    }

    public function test_balance_failures_are_described(): void
    {
        $this->live();
        Http::fake(['api.mnotify.com/*' => Http::response(['status' => 'error', 'message' => 'invalid key'], 401)]);
        $this->assertSame('invalid key', $this->client->balance(true)['error']);

        Cache::flush();
        $this->reply(['api.mnotify.com/*' => Http::response('bad gateway', 502)]);
        $this->assertStringContainsString('HTTP 502', $this->client->balance(true)['error']);

        Cache::flush();
        $this->reply(['api.mnotify.com/*' => fn () => throw new ConnectionException('timed out')]);
        $this->assertStringContainsString('Could not reach mNotify', $this->client->balance(true)['error']);
    }

    // ── sending ─────────────────────────────────────────────────────────────

    public function test_sandbox_sends_are_simulated_with_a_recognisable_reference(): void
    {
        Http::fake();
        $res = $this->client->sendBatches([$this->batch(), $this->batch('Other')]);
        $this->assertCount(2, $res);
        foreach ($res as $r) {
            $this->assertTrue($r['ok']);
            $this->assertStringStartsWith('SBX-', $r['ref']);
            $this->assertNull($r['accepted']);
        }
        $this->assertNotSame($res[0]['ref'], $res[1]['ref']);
        Http::assertNothingSent();
    }

    public function test_a_live_send_without_a_key_fails_every_batch_without_calling_out(): void
    {
        Setting::put('sandbox_mode', '0');
        Http::fake();
        $res = $this->client->sendBatches([$this->batch(), $this->batch('b')]);
        $this->assertSame([false, false], array_column($res, 'ok'));
        $this->assertStringContainsString('No mNotify API key', $res[0]['error']);
        Http::assertNothingSent();
    }

    public function test_a_live_send_posts_the_documented_payload_and_reads_the_reply(): void
    {
        $this->live();
        Http::fake(['api.mnotify.com/*' => Http::response(['status' => 'success', 'code' => '2000', 'summary' => ['_id' => 'ABC-1', 'numbers_sent' => ['0241111111', '233242222222'], 'credit_used' => 2, 'credit_left' => 50]])]);

        $res = $this->client->sendBatches([$this->batch('Hello', ['233241111111', '233242222222'])]);

        $this->assertSame(['ok' => true, 'ref' => 'ABC-1', 'accepted' => ['0241111111', '233242222222'], 'error' => null], $res[0]);
        Http::assertSent(fn (Request $r) => $r->method() === 'POST'
            && str_starts_with($r->url(), 'https://api.mnotify.com/api/sms/quick?key=test-key')
            && $r['recipient'] === ['233241111111', '233242222222'] && $r['sender'] === 'ACME' && $r['message'] === 'Hello'
            && $r['is_schedule'] === false);
    }

    public function test_each_batch_is_sent_separately_even_beyond_the_pool_size(): void
    {
        $this->live();
        Http::fake(['api.mnotify.com/*' => Http::response(['status' => 'success', 'code' => '2000', 'summary' => ['_id' => 'X']])]);
        $batches = array_map(fn ($i) => $this->batch("Message {$i}"), range(1, 19));

        $res = $this->client->sendBatches($batches);

        $this->assertCount(19, $res);
        $this->assertSame(array_fill(0, 19, true), array_column($res, 'ok'));
        Http::assertSentCount(19);
        $this->assertSame(array_keys($batches), array_keys($res), 'results line up with the batches they answer');
    }

    public static function errorCodes(): array
    {
        return [
            'invalid key' => ['1000', 'Invalid mNotify API key.'],
            'send failed' => ['1002', 'mNotify could not send the message.'],
            'no credit' => ['1003', 'Not enough SMS credit. Top up your mNotify account.'],
            'bad number' => ['1004', 'Invalid phone number.'],
            'bad number 2' => ['1005', 'Invalid phone number.'],
            'bad sender' => ['1006', 'Invalid or unapproved sender ID.'],
            'empty' => ['1008', 'Message is empty.'],
        ];
    }

    #[\PHPUnit\Framework\Attributes\DataProvider('errorCodes')]
    public function test_known_mnotify_error_codes_get_plain_language_messages(string $code, string $expected): void
    {
        $this->live();
        Http::fake(['api.mnotify.com/*' => Http::response(['status' => 'error', 'code' => $code, 'message' => 'raw provider text'])]);
        $r = $this->client->sendBatches([$this->batch()])[0];
        $this->assertFalse($r['ok']);
        $this->assertSame($expected, $r['error']);
    }

    public function test_unknown_errors_fall_back_to_the_providers_message_or_the_http_status(): void
    {
        $this->live();
        Http::fake(['api.mnotify.com/*' => Http::response(['status' => 'error', 'code' => '9999', 'message' => 'Something odd'])]);
        $this->assertSame('Something odd', $this->client->sendBatches([$this->batch()])[0]['error']);

        $this->reply(['api.mnotify.com/*' => Http::response('', 503)]);
        $this->assertSame('mNotify replied HTTP 503', $this->client->sendBatches([$this->batch()])[0]['error']);
    }

    public function test_a_network_failure_marks_the_batch_failed_without_throwing(): void
    {
        $this->live();
        Http::fake(['api.mnotify.com/*' => Http::failedConnection()]);
        $r = $this->client->sendBatches([$this->batch()])[0];
        $this->assertFalse($r['ok']);
        $this->assertStringContainsString('Could not reach mNotify', $r['error']);
    }

    public function test_sending_clears_the_cached_balance(): void
    {
        $this->live();
        Cache::put('mnotify.balance', ['ok' => true, 'sms' => 1, 'bonus' => 0, 'error' => null], 60);
        Http::fake(['api.mnotify.com/*' => Http::response(['status' => 'success', 'code' => '2000', 'summary' => ['_id' => 'X']])]);
        $this->client->sendBatches([$this->batch()]);
        $this->assertNull(Cache::get('mnotify.balance'));
    }

    // ── sender ID registration ──────────────────────────────────────────────

    public function test_registering_a_sender_in_sandbox_is_simulated(): void
    {
        Http::fake();
        $this->assertSame(['ok' => true, 'error' => null], $this->client->registerSender('MyBrand', 'Offers'));
        Http::assertNothingSent();
    }

    public function test_registering_live_without_a_key_explains_it(): void
    {
        Setting::put('sandbox_mode', '0');
        $this->assertFalse($this->client->registerSender('MyBrand', 'Offers')['ok']);
    }

    public function test_registering_live_posts_the_name_and_purpose(): void
    {
        $this->live();
        Http::fake(['api.mnotify.com/*' => Http::response(['status' => 'success', 'code' => '2000', 'summary' => ['status' => 'Pending']])]);
        $this->assertTrue($this->client->registerSender('MyBrand', 'Offers')['ok']);
        Http::assertSent(fn (Request $r) => str_contains($r->url(), 'senderid/register') && $r['sender_name'] === 'MyBrand' && $r['purpose'] === 'Offers');
    }

    public function test_a_refused_or_failed_registration_reports_why(): void
    {
        $this->live();
        Http::fake(['api.mnotify.com/*' => Http::response(['status' => 'error', 'error' => 'Sender ID already exist'], 400)]);
        $this->assertSame(['ok' => false, 'error' => 'Sender ID already exist'], $this->client->registerSender('X', 'y'), 'mNotify sometimes uses `error` instead of `message`');

        $this->reply(['api.mnotify.com/*' => Http::response(['status' => 'error', 'message' => 'Name not allowed'], 422)]);
        $this->assertSame('Name not allowed', $this->client->registerSender('X', 'y')['error']);

        $this->reply(['api.mnotify.com/*' => fn () => throw new ConnectionException('down')]);
        $this->assertStringContainsString('Could not reach', $this->client->registerSender('X', 'y')['error']);
    }

    // ── delivery reports ────────────────────────────────────────────────────

    public function test_sandbox_references_report_everything_delivered(): void
    {
        Http::fake();
        $r = $this->client->deliveryReport('SBX-ABC', ['233241111111', '233242222222']);
        $this->assertSame(['ok' => true, 'statuses' => ['233241111111' => 'delivered', '233242222222' => 'delivered'], 'error' => null], $r);
        Http::assertNothingSent();
    }

    public function test_a_real_report_is_translated_to_delivered_failed_or_pending(): void
    {
        $this->live();
        $row = fn ($phone, $status) => ['_id' => 1, 'recipient' => $phone, 'status' => $status];
        Http::fake(['api.mnotify.com/*' => Http::response(['status' => 'success', 'report' => [
            $row('233241111111', 'DELIVERED'), $row('233242222222', 'NOT_DELIVERED'), $row('233243333333', 'REJECTED'),
            $row('233244444444', 'EXPIRED'), $row('233245555555', 'SUBMITTED'), $row('233246666666', 'FAILED'), $row('', 'DELIVERED'),
        ]])]);

        $r = $this->client->deliveryReport('CAMPAIGN-ID');

        $this->assertTrue($r['ok']);
        $this->assertSame([
            '233241111111' => 'delivered', '233242222222' => 'failed', '233243333333' => 'failed',
            '233244444444' => 'failed', '233245555555' => 'pending', '233246666666' => 'failed',
        ], $r['statuses']);
        Http::assertSent(fn (Request $r) => str_contains($r->url(), 'campaign/CAMPAIGN-ID?key=test-key'));
    }

    public function test_a_report_that_is_not_ready_or_unreachable_is_not_an_answer(): void
    {
        $this->live();
        Http::fake(['api.mnotify.com/*' => Http::response(['status' => 'error', 'message' => 'no report yet'], 404)]);
        $this->assertSame(['ok' => false, 'statuses' => [], 'error' => 'no report yet'], $this->client->deliveryReport('X'));

        $this->reply(['api.mnotify.com/*' => fn () => throw new ConnectionException('down')]);
        $this->assertFalse($this->client->deliveryReport('Y')['ok']);

        config(['services.mnotify.api_key' => null]);
        $this->assertStringContainsString('No mNotify API key', $this->client->deliveryReport('Z')['error']);
    }

    // ── read helpers used by the importer ───────────────────────────────────

    public function test_live_balance_ignores_sandbox_mode(): void
    {
        config(['services.mnotify.api_key' => 'test-key']); // sandbox is still on
        Http::fake(['api.mnotify.com/*' => Http::response(['status' => 'success', 'balance' => 52, 'bonus' => 1])]);
        $this->assertSame(['sms' => 52, 'bonus' => 1], $this->client->liveBalance());

        $this->reply(['api.mnotify.com/*' => Http::response([], 500)]);
        $this->assertNull($this->client->liveBalance());

        config(['services.mnotify.api_key' => null]);
        $this->assertNull($this->client->liveBalance());
    }

    public function test_groups_and_templates_return_their_lists_or_null_on_failure(): void
    {
        $this->live();
        Http::fake([
            'api.mnotify.com/api/group*' => Http::response(['status' => 'success', 'group_list' => [['_id' => 1, 'group_name' => 'A', 'total_contacts' => 2]]]),
            'api.mnotify.com/api/template*' => Http::response(['status' => 'success', 'template_list' => [['_id' => 1, 'title' => 'T', 'content' => 'C']]]),
        ]);
        $this->assertSame('A', $this->client->groups()[0]['group_name']);
        $this->assertSame('C', $this->client->templates()[0]['content']);

        $this->reply(['api.mnotify.com/*' => Http::response([], 500)]);
        $this->assertNull($this->client->groups());
        $this->assertNull($this->client->templates());
    }

    public function test_paginate_walks_every_page(): void
    {
        $this->live();
        Http::fake(['api.mnotify.com/*' => function (Request $r) {
            parse_str((string) parse_url($r->url(), PHP_URL_QUERY), $q);
            $page = (int) $q['page'];

            return Http::response(['status' => 'success', 'contacts_list' => [['id' => $page * 10], ['id' => $page * 10 + 1]], 'pagination' => ['current_page' => $page, 'last_page' => 3, 'per_page' => 2]]);
        }]);

        $ids = array_column(iterator_to_array($this->client->paginate('contact', 'contacts_list', [], 2), false), 'id');

        $this->assertSame([10, 11, 20, 21, 30, 31], $ids);
        Http::assertSentCount(3);
        Http::assertSent(fn (Request $r) => str_contains($r->url(), 'per_page=2') && str_contains($r->url(), 'page=1'));
    }

    public function test_paginate_accepts_a_single_object_and_stops_at_one_page_when_no_pagination_is_given(): void
    {
        $this->live();
        Http::fake(['api.mnotify.com/*' => Http::response(['status' => 'success', 'contact' => ['id' => 5, 'phone' => '0241111111']])]);
        $rows = iterator_to_array($this->client->paginate('contact/5', 'contact'), false);
        $this->assertSame([['id' => 5, 'phone' => '0241111111']], $rows);
        Http::assertSentCount(1);
    }

    public function test_paginate_throws_a_clear_error_when_a_page_fails(): void
    {
        $this->live();
        Http::fake(['api.mnotify.com/*' => Http::response([], 500)]);
        $this->expectException(\RuntimeException::class);
        $this->expectExceptionMessage('mNotify did not answer for contact');
        iterator_to_array($this->client->paginate('contact', 'contacts_list'));
    }
}
