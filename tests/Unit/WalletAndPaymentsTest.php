<?php

namespace Tests\Unit;

use App\Models\Bundle;
use App\Models\CreditTransaction;
use App\Models\Order;
use App\Models\Setting;
use App\Models\User;
use App\Services\InsufficientCredits;
use App\Services\OrderService;
use App\Services\SpesoClient;
use App\Services\Wallet;
use Illuminate\Foundation\Testing\RefreshDatabase;
use Illuminate\Http\Client\ConnectionException;
use Illuminate\Http\Client\Request;
use Illuminate\Support\Facades\Http;
use Symfony\Component\HttpKernel\Exception\HttpException;
use Tests\Concerns\MakesData;
use Tests\TestCase;

class WalletAndPaymentsTest extends TestCase
{
    use MakesData, RefreshDatabase;

    private const SECRET = 'whsec_unit';

    protected function setUp(): void
    {
        parent::setUp();
        config(['services.speso.api_key' => 'speso-key', 'services.speso.webhook_secret' => self::SECRET, 'services.speso.callback_url' => 'https://app.test/api/webhooks/speso']);
    }

    private function order(User $u, array $attrs = []): Order
    {
        return Order::create($attrs + ['order_ref' => 'BSMS-' . strtoupper(substr(md5((string) random_int(0, PHP_INT_MAX)), 0, 10)), 'user_id' => $u->id, 'bundle_name' => 'Starter',
            'credits' => 200, 'amount' => 12, 'mobile' => '0244123456', 'network' => 'MTN', 'status' => 'processing']);
    }

    private function sign(string $body, ?int $t = null, string $secret = self::SECRET): string
    {
        $t ??= time();

        return "t={$t},v1=" . hash_hmac('sha256', $t . '.' . $body, $secret);
    }

    // ── Wallet ──────────────────────────────────────────────────────────────

    public function test_credit_adds_and_logs_with_the_running_balance(): void
    {
        $u = $this->makeUser('user', 10);
        $t = app(Wallet::class)->credit($u, 25, 'purchase', 'Starter', 'BSMS-1', 7);

        $this->assertSame(35, $u->credits, 'the passed-in model is updated too');
        $this->assertSame(35, $u->fresh()->credits);
        $this->assertSame(['purchase', 25, 35, 'Starter', 'BSMS-1', 7], [$t->type, $t->credits, $t->balance_after, $t->description, $t->reference, $t->created_by]);
    }

    public function test_debit_subtracts_and_logs_a_negative_amount(): void
    {
        $u = $this->makeUser('user', 10);
        $t = app(Wallet::class)->debit($u, 4, 'send', 'Campaign', 'campaign:9');
        $this->assertSame(6, $u->fresh()->credits);
        $this->assertSame([-4, 6], [$t->credits, $t->balance_after]);
    }

    public function test_debit_may_empty_the_wallet_exactly_but_never_overdraw_it(): void
    {
        $u = $this->makeUser('user', 5);
        app(Wallet::class)->debit($u, 5, 'send');
        $this->assertSame(0, $u->fresh()->credits);

        try {
            app(Wallet::class)->debit($u, 1, 'send');
            $this->fail('should have refused');
        } catch (InsufficientCredits $e) {
            $this->assertSame([1, 0], [$e->needed, $e->available]);
            $this->assertSame('Not enough SMS credits: this needs 1 but you have 0.', $e->getMessage());
        }
        $this->assertSame(0, $u->fresh()->credits);
        $this->assertSame(1, CreditTransaction::count(), 'the refused debit leaves no ledger row');
    }

    public function test_wallet_rejects_zero_and_negative_amounts(): void
    {
        $u = $this->makeUser('user', 5);
        foreach ([0, -3] as $bad) {
            try {
                app(Wallet::class)->credit($u, $bad, 'adjustment');
                $this->fail('credit accepted ' . $bad);
            } catch (HttpException) {
                $this->assertTrue(true);
            }
            try {
                app(Wallet::class)->debit($u, $bad, 'adjustment');
                $this->fail('debit accepted ' . $bad);
            } catch (HttpException) {
                $this->assertTrue(true);
            }
        }
        $this->assertSame(5, $u->fresh()->credits);
    }

    public function test_the_balance_is_read_fresh_from_the_database_and_admins_are_not_charged(): void
    {
        $u = $this->makeUser('user', 5);
        User::whereKey($u->id)->update(['credits' => 99]); // changed behind the model's back
        $this->assertSame(99, app(Wallet::class)->balance($u));
        $this->assertTrue(app(Wallet::class)->charges($u));
        $this->assertFalse(app(Wallet::class)->charges($this->makeAdmin()));
    }

    public function test_the_ledger_always_adds_up_to_the_balance(): void
    {
        $u = $this->makeUser('user', 0);
        $w = app(Wallet::class);
        $w->credit($u, 100, 'purchase');
        $w->debit($u, 37, 'send');
        $w->credit($u, 5, 'refund');
        $w->debit($u, 8, 'adjustment');

        $this->assertSame($u->fresh()->credits, (int) CreditTransaction::where('user_id', $u->id)->sum('credits'));
        $this->assertSame([100, 63, 68, 60], CreditTransaction::orderBy('id')->pluck('balance_after')->all());
    }

    // ── SpesoClient ─────────────────────────────────────────────────────────

    public function test_speso_signatures_are_checked_strictly(): void
    {
        $c = new SpesoClient();
        $body = '{"order_id":"X","status":"completed"}';

        $this->assertTrue($c->verifySignature($body, $this->sign($body)));
        $this->assertFalse($c->verifySignature($body, null), 'missing header');
        $this->assertFalse($c->verifySignature($body, ''), 'empty header');
        $this->assertFalse($c->verifySignature($body, 'garbage'), 'malformed');
        $this->assertFalse($c->verifySignature($body, 't=' . time()), 'no v1');
        $this->assertFalse($c->verifySignature($body, 'v1=abc'), 'no timestamp');
        $this->assertFalse($c->verifySignature($body, $this->sign($body, null, 'other-secret')), 'wrong secret');
        $this->assertFalse($c->verifySignature($body . ' ', $this->sign($body)), 'body changed after signing');
        $this->assertFalse($c->verifySignature($body, $this->sign($body, time() - 301)), 'older than five minutes');
        $this->assertFalse($c->verifySignature($body, $this->sign($body, time() + 301)), 'too far in the future');
        $this->assertTrue($c->verifySignature($body, $this->sign($body, time() - 290)), 'inside the window');
    }

    public function test_the_signature_may_carry_extra_parts_and_spaces(): void
    {
        $body = '{}';
        $t = time();
        $v1 = hash_hmac('sha256', "{$t}.{$body}", self::SECRET);
        $this->assertTrue((new SpesoClient())->verifySignature($body, "t={$t}, v1={$v1}, v0=oldscheme"));
    }

    public function test_without_a_configured_secret_no_signature_is_ever_valid(): void
    {
        config(['services.speso.webhook_secret' => '']);
        $body = '{}';
        $this->assertFalse((new SpesoClient())->verifySignature($body, $this->sign($body, null, '')));
    }

    public function test_configured_reflects_the_api_key(): void
    {
        $this->assertTrue((new SpesoClient())->configured());
        config(['services.speso.api_key' => null]);
        $this->assertFalse((new SpesoClient())->configured());
    }

    public function test_collect_sends_the_documented_request(): void
    {
        $u = $this->makeUser();
        $o = $this->order($u, ['mobile' => '+233 24 412 3456']);
        Http::fake(['business.speso.co/*' => Http::response(['success' => true, 'speso_reference' => 'ACL-9', 'status' => 'processing', 'message' => 'Prompt sent'])]);

        $r = (new SpesoClient())->collect($o, str_repeat('long description ', 10));

        $this->assertSame(['ok' => true, 'status' => 'processing', 'reference' => 'ACL-9', 'message' => 'Prompt sent'], $r);
        Http::assertSent(function (Request $req) use ($o) {
            return $req->method() === 'POST' && $req->url() === 'https://business.speso.co/api/v1/collections'
                && $req->hasHeader('Authorization', 'Bearer speso-key')
                && $req['order_id'] === $o->order_ref && $req['mobile'] === '0244123456' && $req['network'] === 'MTN'
                && (float) $req['amount'] === 12.0 && strlen($req['description']) <= 60
                && $req['callback_url'] === 'https://app.test/api/webhooks/speso';
        });
    }

    public function test_collect_omits_the_callback_when_none_is_configured(): void
    {
        config(['services.speso.callback_url' => null]);
        Http::fake(['business.speso.co/*' => Http::response(['success' => true, 'status' => 'processing'])]);
        (new SpesoClient())->collect($this->order($this->makeUser()), 'x');
        Http::assertSent(fn (Request $r) => !array_key_exists('callback_url', $r->data()));
    }

    public function test_collect_reports_refusals_outages_and_a_missing_key(): void
    {
        $o = $this->order($this->makeUser());

        $this->fakeHttp(['business.speso.co/*' => Http::response(['success' => false, 'message' => 'Insufficient wallet'], 422)]);
        $this->assertSame('Insufficient wallet', (new SpesoClient())->collect($o, 'x')['message']);

        $this->fakeHttp(['business.speso.co/*' => Http::response(['success' => false, 'error' => 'Invalid network'], 400)]);
        $this->assertSame('Invalid network', (new SpesoClient())->collect($o, 'x')['message']);

        $this->fakeHttp(['business.speso.co/*' => Http::response('', 500)]);
        $this->assertSame('Payment provider replied HTTP 500', (new SpesoClient())->collect($o, 'x')['message']);

        $this->fakeHttp(['business.speso.co/*' => Http::response(['success' => false, 'message' => 'rejected'], 200)]);
        $this->assertFalse((new SpesoClient())->collect($o, 'x')['ok'], 'HTTP 200 with success:false is still a refusal');

        config(['services.speso.api_key' => null]);
        $this->fakeHttp([]);
        $this->assertStringContainsString('not configured', (new SpesoClient())->collect($o, 'x')['message']);
    }

    public function test_status_reads_flat_or_wrapped_replies_and_returns_null_when_unusable(): void
    {
        $c = new SpesoClient();

        Http::fake(['business.speso.co/api/v1/collections/FLAT' => Http::response(['status' => 'completed', 'amount' => 12])]);
        $this->assertSame('completed', $c->status('FLAT')['status']);

        $this->fakeHttp(['business.speso.co/api/v1/collections/WRAPPED' => Http::response(['success' => true, 'data' => ['status' => 'processing']])]);
        $this->assertSame('processing', $c->status('WRAPPED')['status']);

        $this->fakeHttp(['business.speso.co/*' => Http::response(['success' => false, 'error' => 'Order not found.'], 404)]);
        $this->assertNull($c->status('NOPE'));

        $this->fakeHttp(['business.speso.co/*' => Http::response(['success' => true])]);
        $this->assertNull($c->status('NOSTATUS'));

        $this->fakeHttp(['business.speso.co/*' => Http::failedConnection()]);
        $this->assertNull($c->status('DOWN'));

        config(['services.speso.api_key' => null]);
        $this->assertNull($c->status('NOKEY'));
    }

    public function test_the_order_reference_is_url_encoded_when_checking_status(): void
    {
        Http::fake(['business.speso.co/*' => Http::response(['status' => 'processing'])]);
        (new SpesoClient())->status('A B/C');
        Http::assertSent(fn (Request $r) => str_ends_with($r->url(), '/collections/A+B%2FC') || str_ends_with($r->url(), '/collections/A%20B%2FC'));
    }

    // ── OrderService ────────────────────────────────────────────────────────

    public function test_start_in_sandbox_makes_a_simulated_order_and_never_calls_speso(): void
    {
        Http::fake();
        $u = $this->makeUser();
        $b = Bundle::create(['name' => 'Starter', 'credits' => 200, 'price' => 12]);

        $o = app(OrderService::class)->start($u, $b, '0244123456', 'MTN');

        $this->assertSame(['processing', true, 200, '12.00'], [$o->status, $o->is_test, $o->credits, $o->amount]);
        Http::assertNothingSent();
    }

    public function test_start_live_records_the_speso_reference_or_the_failure(): void
    {
        $this->goLive();
        $u = $this->makeUser();
        $b = Bundle::create(['name' => 'Starter', 'credits' => 200, 'price' => 12]);

        $this->fakeHttp(['business.speso.co/*' => Http::response(['success' => true, 'speso_reference' => 'ACL-1', 'status' => 'processing'])]);
        $ok = app(OrderService::class)->start($u, $b, '0244123456', 'MTN');
        $this->assertSame(['processing', 'ACL-1', false], [$ok->status, $ok->speso_reference, $ok->is_test]);

        $this->fakeHttp(['business.speso.co/*' => Http::response(['success' => false, 'message' => 'No funds'], 422)]);
        $bad = app(OrderService::class)->start($u, $b, '0244123456', 'MTN');
        $this->assertSame(['failed', 'No funds'], [$bad->status, $bad->failure_reason]);
    }

    public function test_apply_completed_grants_credits_once_and_records_references(): void
    {
        $u = $this->makeUser();
        $o = $this->order($u);
        $svc = app(OrderService::class);

        $svc->apply($o, ['status' => 'completed', 'amount' => 12.00, 'currency' => 'GHS', 'speso_reference' => 'ACL-5', 'provider_ref' => 'P-77']);
        $svc->apply($o->fresh(), ['status' => 'completed', 'amount' => 12.00, 'currency' => 'GHS']);

        $o->refresh();
        $this->assertSame(['completed', 'ACL-5', 'P-77'], [$o->status, $o->speso_reference, $o->provider_ref]);
        $this->assertNotNull($o->paid_at);
        $this->assertNotNull($o->credited_at);
        $this->assertSame(200, $u->fresh()->credits);
        $this->assertSame(1, CreditTransaction::count());
        $this->assertSame($o->order_ref, CreditTransaction::first()->reference);
    }

    public function test_apply_tolerates_rounding_but_not_a_different_amount_or_currency(): void
    {
        $svc = app(OrderService::class);

        $ok = $this->order($u1 = $this->makeUser());
        $svc->apply($ok, ['status' => 'completed', 'amount' => '12.004', 'currency' => 'ghs']);
        $this->assertSame(200, $u1->fresh()->credits, 'sub-pesewa rounding and lowercase currency are fine');

        foreach ([['amount' => 12.02], ['amount' => 11.5], ['amount' => 0], ['amount' => 12, 'currency' => 'USD'], ['currency' => 'GHS']] as $i => $bad) {
            $o = $this->order($u = $this->makeUser());
            $svc->apply($o, ['status' => 'completed'] + $bad);
            $this->assertSame(0, $u->fresh()->credits, 'case ' . $i);
            $this->assertSame('failed', $o->fresh()->status, 'case ' . $i);
            $this->assertStringContainsString('did not match', $o->fresh()->failure_reason);
        }
    }

    public function test_apply_handles_progress_and_failure_statuses(): void
    {
        $svc = app(OrderService::class);

        $pending = $this->order($this->makeUser(), ['status' => 'pending']);
        $svc->apply($pending, ['status' => 'processing']);
        $this->assertSame('processing', $pending->fresh()->status);

        $failed = $this->order($this->makeUser());
        $svc->apply($failed, ['status' => 'failed', 'message' => 'Customer declined']);
        $this->assertSame(['failed', 'Customer declined'], [$failed->fresh()->status, $failed->fresh()->failure_reason]);

        $default = $this->order($this->makeUser());
        $svc->apply($default, ['status' => 'failed']);
        $this->assertSame('The payment was declined or timed out.', $default->fresh()->failure_reason);

        $odd = $this->order($this->makeUser());
        $svc->apply($odd, ['status' => 'who-knows']);
        $this->assertSame('processing', $odd->fresh()->status, 'unknown statuses change nothing');
    }

    public function test_a_late_failure_or_progress_report_never_undoes_a_credited_order(): void
    {
        $u = $this->makeUser();
        $o = $this->order($u);
        $svc = app(OrderService::class);
        $svc->apply($o, ['status' => 'completed', 'amount' => 12, 'currency' => 'GHS']);

        $svc->apply($o->fresh(), ['status' => 'failed']);
        $svc->apply($o->fresh(), ['status' => 'processing']);
        $svc->apply($o->fresh(), ['status' => 'completed', 'amount' => 1]); // even a bogus amount cannot revoke it

        $this->assertSame('completed', $o->fresh()->status);
        $this->assertSame(200, $u->fresh()->credits);
    }

    public function test_a_failed_order_whose_money_later_arrives_is_credited(): void
    {
        $u = $this->makeUser();
        $o = $this->order($u, ['status' => 'failed', 'failure_reason' => 'timed out']);
        app(OrderService::class)->apply($o, ['status' => 'completed', 'amount' => 12, 'currency' => 'GHS']);
        $this->assertSame(['completed', null, 200], [$o->fresh()->status, $o->fresh()->failure_reason, $u->fresh()->credits]);
    }

    public function test_fulfil_is_safe_to_call_repeatedly_and_marks_test_payments_in_the_ledger(): void
    {
        $u = $this->makeUser();
        $o = $this->order($u, ['is_test' => true]);
        $svc = app(OrderService::class);
        $svc->fulfil($o);
        $svc->fulfil($o);
        $svc->fulfil($o->fresh());
        $this->assertSame(200, $u->fresh()->credits);
        $this->assertSame('Starter bundle (test payment)', CreditTransaction::first()->description);
    }

    public function test_simulate_only_works_on_unfinished_test_orders(): void
    {
        $svc = app(OrderService::class);
        $u = $this->makeUser();

        $real = $this->order($u);
        $done = $this->order($u, ['is_test' => true, 'status' => 'completed', 'credited_at' => now()]);
        foreach ([$real, $done] as $o) {
            try {
                $svc->simulate($o);
                $this->fail('simulated an order it should not');
            } catch (HttpException $e) {
                $this->assertSame(422, $e->getStatusCode());
            }
        }
        $this->assertSame(0, $u->fresh()->credits);

        $svc->simulate($this->order($u, ['is_test' => true]));
        $this->assertSame(200, $u->fresh()->credits);
    }

    public function test_sync_skips_finished_and_test_orders_and_survives_an_outage(): void
    {
        $this->goLive();
        Http::fake();
        $svc = app(OrderService::class);
        $u = $this->makeUser();

        $svc->sync($this->order($u, ['status' => 'completed']));
        $svc->sync($this->order($u, ['is_test' => true]));
        Http::assertNothingSent();

        $this->fakeHttp(['business.speso.co/*' => Http::failedConnection()]);
        $o = $svc->sync($this->order($u));
        $this->assertSame('processing', $o->status);
    }
}
