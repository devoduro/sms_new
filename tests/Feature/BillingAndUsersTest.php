<?php

namespace Tests\Feature;

use App\Models\Bundle;
use App\Models\Campaign;
use App\Models\Contact;
use App\Models\ContactGroup;
use App\Models\CreditTransaction;
use App\Models\Message;
use App\Models\Order;
use App\Models\SenderId;
use App\Models\Setting;
use App\Models\User;
use Illuminate\Foundation\Testing\RefreshDatabase;
use Illuminate\Http\Client\Request;
use Illuminate\Support\Facades\Cache;
use Illuminate\Support\Facades\Http;
use Tests\TestCase;

class BillingAndUsersTest extends TestCase
{
    use RefreshDatabase;

    private const SECRET = 'whsec_test_secret';

    protected function setUp(): void
    {
        parent::setUp();
        config(['services.speso.api_key' => 'speso-key', 'services.speso.webhook_secret' => self::SECRET, 'services.speso.callback_url' => 'https://app.test/api/webhooks/speso']);
    }

    private function user(string $email = 'u@example.com', int $credits = 0, string $role = 'user'): User
    {
        $u = User::create(['name' => 'User ' . $email, 'email' => $email, 'password' => 'secret-pass-1']);
        $u->forceFill(['role' => $role, 'credits' => $credits])->save();

        return $u;
    }

    private function sender(User $u, string $name = 'ACME'): SenderId
    {
        return SenderId::create(['user_id' => $u->id, 'name' => $name, 'status' => 'approved', 'is_default' => true]);
    }

    private function live(): void
    {
        Setting::put('sandbox_mode', '0');
        Setting::put('mnotify_api_key', 'test-key');
        Cache::put('mnotify.balance', ['ok' => true, 'sms' => 100000, 'bonus' => 0, 'error' => null], 60);
    }

    private function signedWebhook(array $payload, ?int $t = null, ?string $secret = null)
    {
        $t ??= time();
        $body = json_encode($payload);
        $sig = hash_hmac('sha256', $t . '.' . $body, $secret ?? self::SECRET);

        return $this->call('POST', '/api/webhooks/speso', [], [], [], ['CONTENT_TYPE' => 'application/json', 'HTTP_X_SPESO_SIGNATURE' => "t={$t},v1={$sig}"], $body);
    }

    // ── accounts ────────────────────────────────────────────────────────────

    public function test_registration_creates_a_regular_user_and_ignores_role_and_credits_from_the_form(): void
    {
        $this->post('/register', [
            'name' => 'Ama', 'email' => 'ama@example.com', 'password' => 'long-enough-1', 'password_confirmation' => 'long-enough-1',
            'role' => 'admin', 'credits' => 99999,
        ])->assertRedirect('/dashboard');

        $u = User::where('email', 'ama@example.com')->first();
        $this->assertSame('user', $u->role);
        $this->assertSame(0, $u->credits);
        $this->assertAuthenticatedAs($u);
    }

    public function test_signup_bonus_is_credited_and_logged(): void
    {
        Setting::put('signup_bonus', '5');
        $this->post('/register', ['name' => 'Ama', 'email' => 'ama@example.com', 'password' => 'long-enough-1', 'password_confirmation' => 'long-enough-1']);

        $u = User::where('email', 'ama@example.com')->first();
        $this->assertSame(5, $u->credits);
        $this->assertSame('bonus', CreditTransaction::where('user_id', $u->id)->value('type'));
    }

    public function test_registration_can_be_closed(): void
    {
        Setting::put('registration_open', '0');
        $this->get('/register')->assertNotFound();
    }

    public function test_deactivated_users_cannot_log_in_or_keep_a_session(): void
    {
        $u = $this->user();
        $u->forceFill(['is_active' => false])->save();

        $this->post('/login', ['email' => $u->email, 'password' => 'secret-pass-1'])->assertSessionHasErrors('email');
        $this->assertGuest();

        $u->forceFill(['is_active' => true])->save();
        $this->actingAs($u);
        $u->forceFill(['is_active' => false])->save();
        $this->get('/dashboard')->assertRedirect('/login');
    }

    public function test_regular_users_cannot_open_owner_pages(): void
    {
        $this->actingAs($this->user());
        foreach (['admin/users', 'admin/orders', 'admin/bundles', 'admin/import', 'admin/settings'] as $uri) {
            $this->get("/{$uri}")->assertForbidden();
        }
    }

    // ── data isolation ──────────────────────────────────────────────────────

    public function test_users_only_see_their_own_contacts_groups_and_campaigns(): void
    {
        $a = $this->user('a@example.com', 100);
        $b = $this->user('b@example.com', 100);
        $this->sender($a);

        $this->actingAs($a);
        $g = ContactGroup::create(['name' => 'Team']);
        $c = Contact::create(['name' => 'Kofi', 'phone' => '233241111111']);
        $c->groups()->attach($g);
        $this->post('/send', ['sender_id' => 'ACME', 'numbers' => '0242222222', 'message' => 'Hi']);
        $campaign = Campaign::first();

        $this->actingAs($b);
        $this->assertSame(0, Contact::count());
        $this->assertSame(0, ContactGroup::count());
        $this->assertSame(0, Campaign::count());
        $this->get("/campaigns/{$campaign->id}")->assertNotFound();
        $this->put("/contacts/{$c->id}", ['phone' => '0243333333'])->assertNotFound();
        $this->delete("/groups/{$g->id}")->assertNotFound();

        // B may use the same phone number and group name independently.
        $this->post('/groups', ['name' => 'Team'])->assertSessionHasNoErrors();
        Contact::create(['name' => 'Kofi too', 'phone' => '233241111111']);
        $this->assertSame(1, Contact::count());

        // B cannot target A's group id when sending.
        $this->sender($b, 'BBBB');
        $this->post('/send', ['sender_id' => 'BBBB', 'group_ids' => [$g->id], 'message' => 'x'])->assertSessionHasErrors('group_ids.0');
    }

    public function test_a_user_cannot_send_with_another_users_sender_id_unless_shared(): void
    {
        $a = $this->user('a@example.com', 100);
        $b = $this->user('b@example.com', 100);
        $s = $this->sender($a, 'ONLYA');

        $this->actingAs($b);
        $this->post('/send', ['sender_id' => 'ONLYA', 'numbers' => '0241111111', 'message' => 'Hi'])->assertSessionHasErrors('sender_id');

        $s->update(['is_shared' => true]);
        $this->post('/send', ['sender_id' => 'ONLYA', 'numbers' => '0241111111', 'message' => 'Hi'])->assertSessionHasNoErrors();
        $this->assertSame(1, Campaign::count());
    }

    // ── credits ─────────────────────────────────────────────────────────────

    public function test_sending_takes_credits_and_logs_it(): void
    {
        $u = $this->user('u@example.com', 10);
        $this->sender($u);
        $this->actingAs($u);

        $this->post('/send', ['sender_id' => 'ACME', 'numbers' => '0241111111, 0242222222', 'message' => str_repeat('a', 161)]); // 2 recipients x 2 parts

        $this->assertSame(6, $u->fresh()->credits);
        $t = CreditTransaction::where('user_id', $u->id)->first();
        $this->assertSame(-4, $t->credits);
        $this->assertSame(6, $t->balance_after);
        $this->assertSame(4, Campaign::first()->total_credits);
    }

    public function test_sending_without_enough_credits_is_refused_and_nothing_is_created(): void
    {
        $u = $this->user('u@example.com', 1);
        $this->sender($u);
        $this->actingAs($u);

        $this->post('/send', ['sender_id' => 'ACME', 'numbers' => '0241111111, 0242222222', 'message' => 'Hi'])->assertSessionHasErrors('message');

        $this->assertSame(0, Campaign::count());
        $this->assertSame(0, Message::count());
        $this->assertSame(1, $u->fresh()->credits);
    }

    public function test_the_owner_is_never_charged(): void
    {
        $admin = $this->user('boss@example.com', 0, 'admin');
        $this->sender($admin);
        $this->actingAs($admin);

        $this->post('/send', ['sender_id' => 'ACME', 'numbers' => '0241111111', 'message' => 'Hi'])->assertRedirect();

        $this->assertSame(1, Campaign::count());
        $this->assertSame(0, CreditTransaction::count());
    }

    public function test_messages_mnotify_refuses_are_refunded_and_retrying_charges_again(): void
    {
        $this->live();
        Http::fake(['api.mnotify.com/api/sms/quick*' => Http::sequence()
            ->push(['status' => 'error', 'code' => '1006', 'message' => 'bad sender'])
            ->push(['status' => 'success', 'code' => '2000', 'summary' => ['_id' => 'ok1']])]);
        $u = $this->user('u@example.com', 10);
        $this->sender($u);
        $this->actingAs($u);

        $this->post('/send', ['sender_id' => 'ACME', 'numbers' => '0241111111', 'message' => 'Hi']);
        $c = Campaign::first();
        $this->assertSame('failed', $c->status);
        $this->assertSame(10, $u->fresh()->credits, 'the failed message must be refunded');
        $this->assertSame(['send', 'refund'], CreditTransaction::orderBy('id')->pluck('type')->all());

        $this->post("/campaigns/{$c->id}/retry");
        $this->assertSame('completed', $c->fresh()->status);
        $this->assertSame(9, $u->fresh()->credits, 'the retry that went out is charged');
    }

    public function test_cancelling_a_scheduled_campaign_returns_the_credits(): void
    {
        $u = $this->user('u@example.com', 10);
        $this->sender($u);
        $this->actingAs($u);

        $this->post('/send', ['sender_id' => 'ACME', 'numbers' => '0241111111, 0242222222', 'message' => 'Later', 'schedule' => 1, 'scheduled_at' => now()->addDay()->format('Y-m-d\TH:i')]);
        $c = Campaign::first();
        $this->assertSame(8, $u->fresh()->credits);

        $this->post("/campaigns/{$c->id}/cancel");
        $this->assertSame(10, $u->fresh()->credits);
        $this->assertSame('cancelled', $c->fresh()->status);
    }

    public function test_admin_can_adjust_credits_but_not_overdraw(): void
    {
        $admin = $this->user('boss@example.com', 0, 'admin');
        $u = $this->user('u@example.com', 5);
        $this->actingAs($admin);

        $this->post("/admin/users/{$u->id}/credits", ['credits' => 20, 'reason' => 'Cash payment'])->assertSessionHasNoErrors();
        $this->assertSame(25, $u->fresh()->credits);
        $this->post("/admin/users/{$u->id}/credits", ['credits' => -100, 'reason' => 'oops'])->assertSessionHasErrors('credits');
        $this->assertSame(25, $u->fresh()->credits);
        $this->assertSame($admin->id, CreditTransaction::where('type', 'adjustment')->first()->created_by);
    }

    // ── orders & Speso ──────────────────────────────────────────────────────

    public function test_buying_a_bundle_sends_a_momo_prompt_to_speso(): void
    {
        $this->live();
        Http::fake(['business.speso.co/*' => Http::response(['success' => true, 'speso_reference' => 'ACL-123', 'status' => 'processing'])]);
        $b = Bundle::create(['name' => 'Starter', 'credits' => 200, 'price' => 12]);
        $u = $this->user();
        $this->actingAs($u);

        $this->post('/credits/buy', ['bundle_id' => $b->id, 'mobile' => '024 412 3456', 'network' => 'MTN'])->assertRedirect();

        $o = Order::first();
        $this->assertSame('processing', $o->status);
        $this->assertSame('ACL-123', $o->speso_reference);
        $this->assertSame(0, $u->fresh()->credits, 'no credits until the payment is confirmed');
        Http::assertSent(fn (Request $r) => str_ends_with($r->url(), '/collections')
            && $r->hasHeader('Authorization', 'Bearer speso-key')
            && $r['order_id'] === $o->order_ref && $r['mobile'] === '0244123456' && $r['network'] === 'MTN'
            && (float) $r['amount'] === 12.0 && $r['callback_url'] === 'https://app.test/api/webhooks/speso');
    }

    public function test_a_declined_prompt_marks_the_order_failed(): void
    {
        $this->live();
        Http::fake(['business.speso.co/*' => Http::response(['success' => false, 'message' => 'Insufficient wallet'], 422)]);
        $b = Bundle::create(['name' => 'Starter', 'credits' => 200, 'price' => 12]);
        $this->actingAs($this->user());

        $this->post('/credits/buy', ['bundle_id' => $b->id, 'mobile' => '0244123456', 'network' => 'MTN']);

        $this->assertSame('failed', Order::first()->status);
        $this->assertSame('Insufficient wallet', Order::first()->failure_reason);
    }

    public function test_a_signed_webhook_credits_the_account_exactly_once(): void
    {
        $this->live();
        Http::fake(['business.speso.co/*' => Http::response(['success' => true, 'status' => 'processing'])]);
        $b = Bundle::create(['name' => 'Starter', 'credits' => 200, 'price' => 12]);
        $u = $this->user();
        $this->actingAs($u);
        $this->post('/credits/buy', ['bundle_id' => $b->id, 'mobile' => '0244123456', 'network' => 'MTN']);
        $o = Order::first();

        $payload = ['order_id' => $o->order_ref, 'speso_reference' => 'ACL-9', 'status' => 'completed', 'amount' => 12.00, 'currency' => 'GHS', 'provider_ref' => '777'];
        $this->signedWebhook($payload)->assertOk();
        $this->signedWebhook($payload)->assertOk(); // Speso retries / our polling races it

        $this->assertSame(200, $u->fresh()->credits);
        $this->assertSame('completed', $o->fresh()->status);
        $this->assertSame(1, CreditTransaction::where('type', 'purchase')->count());
    }

    public function test_webhooks_with_a_bad_stale_or_missing_signature_are_rejected(): void
    {
        $o = Order::create(['order_ref' => 'BSMS-X', 'user_id' => $this->user()->id, 'bundle_name' => 'S', 'credits' => 10, 'amount' => 5, 'status' => 'processing']);
        $payload = ['order_id' => 'BSMS-X', 'status' => 'completed', 'amount' => 5, 'currency' => 'GHS'];

        $this->signedWebhook($payload, null, 'wrong-secret')->assertUnauthorized();
        $this->signedWebhook($payload, time() - 3600)->assertUnauthorized(); // replayed capture
        $this->postJson('/api/webhooks/speso', $payload)->assertUnauthorized(); // unsigned

        $this->assertSame('processing', $o->fresh()->status);
        $this->assertSame(0, $o->user->fresh()->credits);
    }

    public function test_a_paid_amount_that_does_not_match_the_order_gives_no_credits(): void
    {
        $o = Order::create(['order_ref' => 'BSMS-Y', 'user_id' => $this->user()->id, 'bundle_name' => 'S', 'credits' => 10, 'amount' => 50, 'status' => 'processing']);

        $this->signedWebhook(['order_id' => 'BSMS-Y', 'status' => 'completed', 'amount' => 1.00, 'currency' => 'GHS'])->assertOk();

        $this->assertSame(0, $o->user->fresh()->credits);
        $this->assertSame('failed', $o->fresh()->status);
    }

    public function test_failed_payment_webhook_marks_the_order_failed(): void
    {
        $o = Order::create(['order_ref' => 'BSMS-Z', 'user_id' => $this->user()->id, 'bundle_name' => 'S', 'credits' => 10, 'amount' => 5, 'status' => 'processing']);
        $this->signedWebhook(['order_id' => 'BSMS-Z', 'status' => 'failed', 'amount' => 5])->assertOk();
        $this->assertSame('failed', $o->fresh()->status);
    }

    public function test_unknown_orders_in_a_valid_webhook_are_ignored(): void
    {
        $this->signedWebhook(['order_id' => 'SOMETHING-ELSE', 'status' => 'completed', 'amount' => 5])->assertOk()->assertJson(['ignored' => true]);
    }

    public function test_the_order_page_checks_speso_when_the_webhook_never_arrives(): void
    {
        $this->live();
        $u = $this->user();
        $o = Order::create(['order_ref' => 'BSMS-P', 'user_id' => $u->id, 'bundle_name' => 'S', 'credits' => 30, 'amount' => 7, 'status' => 'processing']);
        Http::fake(['business.speso.co/*' => Http::response(['order_id' => 'BSMS-P', 'status' => 'completed', 'amount' => 7.00, 'currency' => 'GHS'])]);
        $this->actingAs($u);

        $this->getJson("/orders/{$o->id}/status")->assertOk()->assertJson(['status' => 'completed', 'final' => true, 'balance' => 30]);
        $this->getJson("/orders/{$o->id}/status")->assertOk();
        $this->assertSame(30, $u->fresh()->credits);
    }

    public function test_users_cannot_open_each_others_orders(): void
    {
        $a = $this->user('a@example.com');
        $o = Order::create(['order_ref' => 'BSMS-A', 'user_id' => $a->id, 'bundle_name' => 'S', 'credits' => 1, 'amount' => 1, 'status' => 'processing']);
        $this->actingAs($this->user('b@example.com'));
        $this->get("/orders/{$o->id}")->assertNotFound();
        $this->getJson("/orders/{$o->id}/status")->assertNotFound();
    }

    public function test_sandbox_orders_are_simulated_without_calling_speso(): void
    {
        Http::fake();
        $b = Bundle::create(['name' => 'Starter', 'credits' => 200, 'price' => 12]);
        $u = $this->user();
        $this->actingAs($u);

        $this->post('/credits/buy', ['bundle_id' => $b->id, 'mobile' => '0244123456', 'network' => 'MTN']);
        $o = Order::first();
        $this->assertTrue($o->is_test);
        $this->assertSame('processing', $o->status);
        Http::assertNothingSent();

        $this->post("/orders/{$o->id}/simulate")->assertRedirect();
        $this->assertSame(200, $u->fresh()->credits);
    }

    public function test_inactive_bundles_cannot_be_bought(): void
    {
        $b = Bundle::create(['name' => 'Old', 'credits' => 1, 'price' => 1, 'is_active' => false]);
        $this->actingAs($this->user());
        $this->post('/credits/buy', ['bundle_id' => $b->id, 'mobile' => '0244123456', 'network' => 'MTN'])->assertSessionHasErrors('bundle_id');
        $this->assertSame(0, Order::count());
    }

    public function test_admin_can_deactivate_and_reactivate_a_user_but_not_themselves(): void
    {
        $admin = $this->user('boss@example.com', 0, 'admin');
        $u = $this->user('u@example.com');
        $this->actingAs($admin);

        $this->post("/admin/users/{$u->id}/toggle");
        $this->assertFalse($u->fresh()->is_active);
        $this->post("/admin/users/{$u->id}/toggle");
        $this->assertTrue($u->fresh()->is_active);

        $this->post("/admin/users/{$admin->id}/toggle");
        $this->assertTrue($admin->fresh()->is_active);
    }
}
