<?php

namespace Tests\Feature;

use App\Models\Bundle;
use App\Models\CreditTransaction;
use App\Models\Order;
use App\Models\User;
use Illuminate\Foundation\Testing\RefreshDatabase;
use Illuminate\Http\Client\ConnectionException;
use Illuminate\Http\Client\Request;
use Illuminate\Support\Facades\Http;
use Tests\Concerns\MakesData;
use Tests\TestCase;

class BillingScreensTest extends TestCase
{
    use MakesData, RefreshDatabase;

    private User $me;
    private Bundle $bundle;

    protected function setUp(): void
    {
        parent::setUp();
        config(['services.speso.api_key' => 'speso-key', 'services.speso.webhook_secret' => 'whsec', 'services.speso.callback_url' => 'https://app.test/api/webhooks/speso']);
        $this->me = $this->makeUser('user', 0, ['phone' => '0244123456']);
        $this->bundle = Bundle::create(['name' => 'Starter', 'credits' => 200, 'price' => 12]);
        $this->actingAs($this->me);
    }

    private function buy(array $over = [])
    {
        return $this->post('/credits/buy', $over + ['bundle_id' => $this->bundle->id, 'mobile' => '0244123456', 'network' => 'MTN']);
    }

    private function order(string $status = 'processing', array $attrs = [], ?User $for = null): Order
    {
        return Order::create($attrs + ['order_ref' => 'BSMS-' . strtoupper(substr(md5((string) microtime(true) . random_int(0, 99999)), 0, 10)), 'user_id' => ($for ?? $this->me)->id,
            'bundle_name' => 'Starter', 'credits' => 200, 'amount' => 12, 'mobile' => '0244123456', 'network' => 'MTN', 'status' => $status]);
    }

    // ── the buy page ────────────────────────────────────────────────────────

    public function test_only_active_bundles_are_shown_cheapest_display_order_first(): void
    {
        Bundle::create(['name' => 'Hidden', 'credits' => 1, 'price' => 1, 'is_active' => false]);
        Bundle::create(['name' => 'Big', 'credits' => 5000, 'price' => 250, 'sort' => 2]);
        Bundle::create(['name' => 'Medium', 'credits' => 1000, 'price' => 55, 'sort' => 1]);

        $r = $this->get('/credits')->assertOk()->assertDontSee('Hidden');

        $this->assertSame(['Starter', 'Medium', 'Big'], $r->viewData('bundles')->pluck('name')->all());
    }

    public function test_the_price_per_sms_is_shown(): void
    {
        $this->get('/credits')->assertSee('GHS 12.00')->assertSee('200')->assertSee('GHS 0.06 per SMS');
    }

    public function test_with_no_bundles_the_page_says_so(): void
    {
        Bundle::query()->delete();
        $this->get('/credits')->assertOk()->assertSee('No bundles available');
    }

    public function test_the_page_shows_my_balance_history_and_recent_orders_only(): void
    {
        $this->me->forceFill(['credits' => 37])->save();
        CreditTransaction::create(['user_id' => $this->me->id, 'type' => 'purchase', 'credits' => 37, 'balance_after' => 37, 'description' => 'My purchase']);
        CreditTransaction::create(['user_id' => $this->makeUser()->id, 'type' => 'purchase', 'credits' => 99, 'balance_after' => 99, 'description' => 'Their purchase']);
        $this->order('completed', ['bundle_name' => 'MyOrder']);
        $this->order('completed', ['bundle_name' => 'TheirOrder'], $this->makeUser());

        $this->get('/credits')->assertSee('37')->assertSee('My purchase')->assertDontSee('Their purchase')->assertSee('MyOrder')->assertDontSee('TheirOrder');
    }

    public function test_the_mobile_number_is_prefilled_from_the_profile(): void
    {
        $this->assertSame('0244123456', $this->get('/credits')->viewData('defaultMobile'));
    }

    public function test_test_mode_is_announced_in_sandbox_only(): void
    {
        $this->get('/credits')->assertSee('payments are simulated');
        $this->goLive();
        $this->get('/credits')->assertDontSee('payments are simulated');
    }

    // ── placing an order ────────────────────────────────────────────────────

    public function test_buy_validates_bundle_number_and_network(): void
    {
        $this->buy(['bundle_id' => null])->assertSessionHasErrors('bundle_id');
        $this->buy(['bundle_id' => 9999])->assertSessionHasErrors('bundle_id');
        $this->buy(['mobile' => ''])->assertSessionHasErrors('mobile');
        $this->buy(['mobile' => 'abc'])->assertSessionHasErrors('mobile');
        $this->buy(['mobile' => '+447911123456'])->assertSessionHasErrors('mobile'); // Mobile Money is a Ghana service
        $this->buy(['network' => 'XYZ'])->assertSessionHasErrors('network');
        $this->buy(['network' => ''])->assertSessionHasErrors('network');
        $this->assertSame(0, Order::count());
    }

    public function test_every_supported_network_is_accepted(): void
    {
        Http::fake();
        foreach (['MTN', 'VOD', 'ATL'] as $n) {
            $this->buy(['network' => $n])->assertSessionHasNoErrors();
        }
        $this->assertSame(['MTN', 'VOD', 'ATL'], Order::orderBy('id')->pluck('network')->all());
    }

    public function test_the_order_records_the_price_at_the_time_of_purchase(): void
    {
        Http::fake();
        $this->buy();
        $this->bundle->update(['price' => 99, 'credits' => 5]);
        $o = Order::firstOrFail();
        $this->assertSame([200, '12.00', 'Starter', $this->me->id], [$o->credits, $o->amount, $o->bundle_name, $o->user_id]);
        $this->assertStringStartsWith('BSMS-', $o->order_ref);
        $this->assertLessThanOrEqual(50, strlen($o->order_ref), 'Speso allows at most 50 characters');
    }

    public function test_buying_sends_the_customer_to_the_order_page(): void
    {
        Http::fake();
        $res = $this->buy();
        $res->assertRedirect(route('orders.show', Order::firstOrFail()));
    }

    public function test_live_mode_without_speso_configured_gives_a_friendly_error_and_no_order(): void
    {
        $this->goLive();
        config(['services.speso.api_key' => null]);
        $this->buy()->assertSessionHasErrors(['bundle_id' => 'Payments are not set up yet. Please contact support.']);
        $this->assertSame(0, Order::count());
    }

    public function test_a_payment_provider_outage_fails_the_order_with_a_friendly_reason(): void
    {
        $this->goLive();
        Http::fake(['business.speso.co/*' => fn () => throw new ConnectionException('timeout')]);
        $this->buy()->assertRedirect();
        $o = Order::firstOrFail();
        $this->assertSame('failed', $o->status);
        $this->assertSame('Could not reach the payment provider. Please try again.', $o->failure_reason);
        $this->assertSame(0, $this->me->fresh()->credits);
    }

    public function test_the_prompt_goes_to_the_number_entered_not_the_profile_number_in_local_format(): void
    {
        $this->goLive();
        Http::fake(['business.speso.co/*' => Http::response(['success' => true, 'speso_reference' => 'ACL-1', 'status' => 'processing'])]);
        $this->buy(['mobile' => '+233 20 123 4567', 'network' => 'VOD']);
        Http::assertSent(fn (Request $r) => $r['mobile'] === '0201234567' && $r['network'] === 'VOD' && $r['description'] === 'Starter SMS bundle');
    }

    public function test_buying_is_rate_limited(): void
    {
        Http::fake();
        for ($i = 0; $i < 10; $i++) {
            $this->buy();
        }
        $this->buy()->assertStatus(429);
    }

    // ── the order page ──────────────────────────────────────────────────────

    public function test_a_waiting_live_order_tells_the_customer_to_approve_on_their_phone(): void
    {
        $this->goLive();
        $o = $this->order('processing');
        $this->get("/orders/{$o->id}")->assertOk()->assertSee('Check your phone')->assertSee('0244123456')->assertSee('MTN MoMo')->assertDontSee('Simulate payment');
    }

    public function test_a_completed_order_confirms_the_credits(): void
    {
        $o = $this->order('completed');
        $this->get("/orders/{$o->id}")->assertSee('Payment confirmed')->assertSee('200 credits')->assertSee('Start sending');
    }

    public function test_a_failed_order_shows_the_reason_and_a_way_to_try_again(): void
    {
        $o = $this->order('failed', ['failure_reason' => 'Insufficient wallet balance']);
        $this->get("/orders/{$o->id}")->assertSee('Insufficient wallet balance')->assertSee('Try again');
    }

    public function test_a_sandbox_order_offers_the_simulate_button(): void
    {
        $o = $this->order('processing', ['is_test' => true]);
        $this->get("/orders/{$o->id}")->assertSee('Simulate payment');
    }

    public function test_the_status_endpoint_reports_progress_and_the_new_balance(): void
    {
        $o = $this->order('processing', ['is_test' => true]);
        $this->getJson("/orders/{$o->id}/status")->assertOk()->assertJson(['status' => 'processing', 'final' => false, 'balance' => 0]);

        $this->post("/orders/{$o->id}/simulate");
        $this->getJson("/orders/{$o->id}/status")->assertJson(['status' => 'completed', 'final' => true, 'credits' => 200, 'balance' => 200]);
    }

    public function test_the_status_endpoint_picks_up_a_failure_from_speso(): void
    {
        $this->goLive();
        $o = $this->order('processing');
        Http::fake(['business.speso.co/*' => Http::response(['order_id' => $o->order_ref, 'status' => 'failed', 'message' => 'Customer declined'])]);

        $this->getJson("/orders/{$o->id}/status")->assertJson(['status' => 'failed', 'final' => true, 'reason' => 'Customer declined']);
        $this->assertSame(0, $this->me->fresh()->credits);
    }

    public function test_the_status_endpoint_keeps_waiting_when_speso_does_not_know_the_order_yet(): void
    {
        $this->goLive();
        $o = $this->order('processing');
        Http::fake(['business.speso.co/*' => Http::response(['success' => false, 'error' => 'Order not found.'], 404)]);
        $this->getJson("/orders/{$o->id}/status")->assertJson(['status' => 'processing', 'final' => false]);
    }

    // ── simulate guard rails ────────────────────────────────────────────────

    public function test_real_orders_can_never_be_simulated(): void
    {
        $o = $this->order('processing', ['is_test' => false]);
        $this->post("/orders/{$o->id}/simulate")->assertStatus(422);
        $this->assertSame(0, $this->me->fresh()->credits);
        $this->assertSame('processing', $o->fresh()->status);
    }

    public function test_a_finished_test_order_cannot_be_simulated_again_for_double_credit(): void
    {
        $o = $this->order('processing', ['is_test' => true]);
        $this->post("/orders/{$o->id}/simulate");
        $this->post("/orders/{$o->id}/simulate")->assertStatus(422);
        $this->assertSame(200, $this->me->fresh()->credits);
    }

    // ── privacy ─────────────────────────────────────────────────────────────

    public function test_customers_cannot_see_or_act_on_other_customers_orders(): void
    {
        $theirs = $this->order('processing', ['is_test' => true], $this->makeUser());
        $this->get("/orders/{$theirs->id}")->assertNotFound();
        $this->getJson("/orders/{$theirs->id}/status")->assertNotFound();
        $this->post("/orders/{$theirs->id}/simulate")->assertNotFound();
    }

    public function test_the_owner_can_look_at_an_order_but_cannot_simulate_a_customers_payment(): void
    {
        $theirs = $this->order('processing', ['is_test' => true]);
        $admin = $this->makeAdmin();
        $this->actingAs($admin)->get("/orders/{$theirs->id}")->assertOk();
        $this->post("/orders/{$theirs->id}/simulate")->assertForbidden();
        $this->assertSame(0, $this->me->fresh()->credits);
    }
}
