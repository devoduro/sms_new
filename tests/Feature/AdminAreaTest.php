<?php

namespace Tests\Feature;

use App\Models\Bundle;
use App\Models\CreditTransaction;
use App\Models\Order;
use App\Models\Setting;
use App\Models\User;
use Illuminate\Foundation\Testing\RefreshDatabase;
use Illuminate\Http\Client\ConnectionException;
use Illuminate\Support\Facades\Http;
use Tests\Concerns\MakesData;
use Tests\TestCase;

class AdminAreaTest extends TestCase
{
    use MakesData, RefreshDatabase;

    private User $admin;

    protected function setUp(): void
    {
        parent::setUp();
        config(['services.speso.api_key' => 'speso-key', 'services.speso.webhook_secret' => 'whsec']);
        $this->admin = $this->makeAdmin(['name' => 'The Owner']);
        $this->actingAs($this->admin);
    }

    // ── access ──────────────────────────────────────────────────────────────

    public function test_every_owner_page_is_closed_to_customers_and_guests(): void
    {
        $cust = $this->makeUser();
        $order = Order::create(['order_ref' => 'O1', 'user_id' => $cust->id, 'bundle_name' => 'S', 'credits' => 1, 'amount' => 1, 'status' => 'processing']);
        $bundle = Bundle::create(['name' => 'B', 'credits' => 1, 'price' => 1]);

        $gets = ['admin/users', "admin/users/{$cust->id}", 'admin/orders', 'admin/bundles', 'admin/import', 'admin/settings'];
        $posts = ["admin/users/{$cust->id}/credits", "admin/users/{$cust->id}/toggle", "admin/orders/{$order->id}/verify", 'admin/bundles', 'admin/import', 'admin/settings', 'admin/settings/test'];

        $this->actingAs($cust);
        foreach ($gets as $uri) {
            $this->get("/{$uri}")->assertForbidden();
        }
        foreach ($posts as $uri) {
            $this->post("/{$uri}", [])->assertForbidden();
        }
        $this->put("/admin/bundles/{$bundle->id}", [])->assertForbidden();
        $this->delete("/admin/bundles/{$bundle->id}")->assertForbidden();

        auth()->logout();
        $this->get('/admin/users')->assertRedirect('/login');
    }

    public function test_the_owner_menu_is_only_in_the_owners_sidebar(): void
    {
        $this->get('/dashboard')->assertSee('Orders &amp; Payments', false)->assertSee('Credit Bundles')->assertSee('Import from BMS');
        $this->actingAs($this->makeUser())->get('/dashboard')->assertDontSee('Credit Bundles')->assertDontSee('Import from BMS');
    }

    // ── users ───────────────────────────────────────────────────────────────

    public function test_the_user_list_shows_everyone_with_credits_and_totals(): void
    {
        $this->makeUser('user', 40, ['name' => 'Ama Boateng']);
        $this->makeUser('user', 60, ['name' => 'Kofi Mensah']);

        $r = $this->get('/admin/users')->assertOk()->assertSee('Ama Boateng')->assertSee('Kofi Mensah')->assertSee('The Owner');

        $this->assertSame(['users' => 3, 'credits' => 100], $r->viewData('totals'), 'customer credits only; the owner is not counted');
    }

    public function test_users_can_be_searched_and_filtered_by_status(): void
    {
        $this->makeUser('user', 0, ['name' => 'Ama Boateng', 'email' => 'ama@shop.test', 'phone' => '0244000111']);
        $off = $this->makeUser('user', 0, ['name' => 'Kofi Mensah', 'email' => 'kofi@shop.test']);
        $off->forceFill(['is_active' => false])->save();

        $names = fn (string $qs) => $this->get("/admin/users?{$qs}")->viewData('users')->pluck('name')->all();

        $this->assertSame(['Ama Boateng'], $names('q=boateng'));
        $this->assertSame(['Ama Boateng'], $names('q=ama@shop'));
        $this->assertSame(['Ama Boateng'], $names('q=0244000'));
        $this->assertSame(['Kofi Mensah'], $names('status=inactive'));
        $this->assertSame([], $names('q=nobody'));
    }

    public function test_the_user_list_is_paginated(): void
    {
        foreach (range(1, 25) as $i) {
            $this->makeUser();
        }
        $this->assertCount(10, $this->get('/admin/users')->viewData('users'), 'default is 10 per page');
        $this->assertCount(6, $this->get('/admin/users?page=3')->viewData('users'), '26 accounts: 10 + 10 + 6');
    }

    public function test_a_users_page_shows_their_ledger_orders_and_campaigns(): void
    {
        $u = $this->makeUser('user', 5, ['name' => 'Ama Boateng']);
        CreditTransaction::create(['user_id' => $u->id, 'type' => 'purchase', 'credits' => 5, 'balance_after' => 5, 'description' => 'Starter bundle']);
        Order::create(['order_ref' => 'O1', 'user_id' => $u->id, 'bundle_name' => 'Starter', 'credits' => 5, 'amount' => 3, 'status' => 'completed']);
        $this->campaignFor($u, ['name' => 'Ama campaign']);

        $this->get("/admin/users/{$u->id}")->assertOk()->assertSee('Ama Boateng')->assertSee('Starter bundle')->assertSee('Ama campaign')->assertSee('Adjust credits');
    }

    public function test_the_owner_can_add_and_remove_credits_with_a_reason_that_is_logged(): void
    {
        $u = $this->makeUser('user', 5);

        $this->post("/admin/users/{$u->id}/credits", ['credits' => 100, 'reason' => 'Paid cash'])->assertSessionHasNoErrors();
        $this->post("/admin/users/{$u->id}/credits", ['credits' => -30, 'reason' => 'Refunded a mistake'])->assertSessionHasNoErrors();

        $this->assertSame(75, $u->fresh()->credits);
        $rows = CreditTransaction::orderBy('id')->get();
        $this->assertSame(['adjustment', 100, 105, 'Paid cash', $this->admin->id], [$rows[0]->type, $rows[0]->credits, $rows[0]->balance_after, $rows[0]->description, $rows[0]->created_by]);
        $this->assertSame([-30, 75], [$rows[1]->credits, $rows[1]->balance_after]);
    }

    public function test_credit_adjustments_are_validated(): void
    {
        $u = $this->makeUser('user', 5);
        $this->post("/admin/users/{$u->id}/credits", ['reason' => 'x'])->assertSessionHasErrors('credits');
        $this->post("/admin/users/{$u->id}/credits", ['credits' => 0, 'reason' => 'x'])->assertSessionHasErrors('credits');
        $this->post("/admin/users/{$u->id}/credits", ['credits' => 'many', 'reason' => 'x'])->assertSessionHasErrors('credits');
        $this->post("/admin/users/{$u->id}/credits", ['credits' => 5000000, 'reason' => 'x'])->assertSessionHasErrors('credits');
        $this->post("/admin/users/{$u->id}/credits", ['credits' => 5])->assertSessionHasErrors('reason');
        $this->post("/admin/users/{$u->id}/credits", ['credits' => -50, 'reason' => 'too much'])->assertSessionHasErrors('credits');
        $this->assertSame(5, $u->fresh()->credits);
        $this->assertSame(0, CreditTransaction::count());
    }

    public function test_deactivating_a_user_signs_them_out_and_reactivating_lets_them_back(): void
    {
        $u = $this->makeUser();
        $this->post("/admin/users/{$u->id}/toggle")->assertSessionHas('toast.message', fn ($m) => str_contains($m, 'deactivated'));
        $this->assertFalse($u->fresh()->is_active);

        auth()->logout();
        $this->post('/login', ['email' => $u->email, 'password' => 'secret-pass-1'])->assertSessionHasErrors('email');

        $this->actingAs($this->admin)->post("/admin/users/{$u->id}/toggle");
        $this->assertTrue($u->fresh()->is_active);
        auth()->logout();
        $this->post('/login', ['email' => $u->email, 'password' => 'secret-pass-1'])->assertRedirect('/dashboard');
    }

    // ── bundles ─────────────────────────────────────────────────────────────

    public function test_bundles_can_be_created_with_defaults(): void
    {
        $this->post('/admin/bundles', ['name' => 'Starter', 'credits' => 200, 'price' => 12.5])->assertSessionHasNoErrors();
        $b = Bundle::firstOrFail();
        $this->assertSame(['Starter', 200, '12.50', true, 0], [$b->name, $b->credits, $b->price, $b->is_active, $b->sort]);
        $this->assertEqualsWithDelta(0.0625, $b->rate, 0.00001);
    }

    public function test_bundle_fields_are_validated(): void
    {
        $this->post('/admin/bundles', [])->assertSessionHasErrors(['name', 'credits', 'price']);
        $this->post('/admin/bundles', ['name' => 'X', 'credits' => 0, 'price' => 5])->assertSessionHasErrors('credits');
        $this->post('/admin/bundles', ['name' => 'X', 'credits' => 5, 'price' => 0])->assertSessionHasErrors('price');
        $this->post('/admin/bundles', ['name' => 'X', 'credits' => 5, 'price' => -1])->assertSessionHasErrors('price');
        $this->post('/admin/bundles', ['name' => 'X', 'credits' => 'lots', 'price' => 5])->assertSessionHasErrors('credits');
        $this->post('/admin/bundles', ['name' => str_repeat('n', 81), 'credits' => 5, 'price' => 5])->assertSessionHasErrors('name');
        $this->assertSame(0, Bundle::count());
    }

    public function test_editing_a_bundle_changes_it_and_hiding_it_removes_it_from_the_shop_but_not_from_old_orders(): void
    {
        $b = Bundle::create(['name' => 'Starter', 'credits' => 200, 'price' => 12]);
        $cust = $this->makeUser();
        $order = Order::create(['order_ref' => 'O1', 'user_id' => $cust->id, 'bundle_id' => $b->id, 'bundle_name' => 'Starter', 'credits' => 200, 'amount' => 12, 'status' => 'completed']);

        $this->put("/admin/bundles/{$b->id}", ['name' => 'Starter Plus', 'credits' => 300, 'price' => 15, 'sort' => 3, 'is_active' => 0])->assertSessionHasNoErrors();

        $b->refresh();
        $this->assertSame(['Starter Plus', 300, '15.00', false, 3], [$b->name, $b->credits, $b->price, $b->is_active, $b->sort]);
        $this->assertSame(['Starter', 200, '12.00'], [$order->fresh()->bundle_name, $order->fresh()->credits, $order->fresh()->amount]);
        $this->actingAs($cust)->get('/credits')->assertDontSee('Starter Plus');
    }

    public function test_deleting_an_unused_bundle_removes_it_but_a_used_one_is_only_hidden(): void
    {
        $unused = Bundle::create(['name' => 'Unused', 'credits' => 1, 'price' => 1]);
        $used = Bundle::create(['name' => 'Used', 'credits' => 1, 'price' => 1]);
        Order::create(['order_ref' => 'O1', 'user_id' => $this->makeUser()->id, 'bundle_id' => $used->id, 'bundle_name' => 'Used', 'credits' => 1, 'amount' => 1, 'status' => 'completed']);

        $this->delete("/admin/bundles/{$unused->id}");
        $this->delete("/admin/bundles/{$used->id}");

        $this->assertNull(Bundle::find($unused->id));
        $this->assertFalse(Bundle::find($used->id)->is_active);
    }

    public function test_the_bundle_page_lists_everything_including_hidden_bundles(): void
    {
        Bundle::create(['name' => 'On sale', 'credits' => 1, 'price' => 1]);
        Bundle::create(['name' => 'Off sale', 'credits' => 1, 'price' => 1, 'is_active' => false]);
        $this->get('/admin/bundles')->assertSee('On sale')->assertSee('Off sale');
    }

    // ── orders ──────────────────────────────────────────────────────────────

    private function order(string $ref, string $status, float $amount = 10, array $attrs = []): Order
    {
        return Order::create($attrs + ['order_ref' => $ref, 'user_id' => $this->makeUser('user', 0, ['name' => "Buyer {$ref}"])->id, 'bundle_name' => 'S', 'credits' => 10, 'amount' => $amount, 'status' => $status, 'mobile' => '0244123456', 'network' => 'MTN']);
    }

    public function test_the_order_list_filters_and_the_totals_count_only_real_paid_orders(): void
    {
        $this->order('BSMS-1', 'completed', 12.5);
        $this->order('BSMS-2', 'completed', 100, ['is_test' => true]);
        $this->order('BSMS-3', 'processing', 7);
        $this->order('BSMS-4', 'failed', 9, ['speso_reference' => 'ACL-ZED']);

        $r = $this->get('/admin/orders')->assertOk();
        $this->assertSame(['revenue' => 12.5, 'credits' => 10, 'paid' => 1, 'open' => 1], $r->viewData('totals'));

        $refs = fn (string $qs) => $this->get("/admin/orders?{$qs}")->viewData('orders')->pluck('order_ref')->all();
        $this->assertSame(['BSMS-3'], $refs('status=processing'));
        $this->assertSame(['BSMS-4'], $refs('q=ACL-ZED'));
        $this->assertSame(['BSMS-1'], $refs('q=Buyer+BSMS-1'));
        $this->assertSame(['BSMS-1'], $refs('q=BSMS-1'));
    }

    public function test_verify_asks_speso_and_credits_a_paid_order_whose_webhook_never_came(): void
    {
        $this->goLive();
        $o = $this->order('BSMS-V', 'processing', 12);
        Http::fake(['business.speso.co/*' => Http::response(['order_id' => 'BSMS-V', 'status' => 'completed', 'amount' => 12.0, 'currency' => 'GHS'])]);

        $this->post("/admin/orders/{$o->id}/verify")->assertSessionHas('toast.message', 'Order BSMS-V is completed.');

        $this->assertSame('completed', $o->fresh()->status);
        $this->assertSame(10, $o->user->fresh()->credits);
    }

    public function test_verify_leaves_an_order_alone_when_speso_has_no_answer_and_ignores_test_orders(): void
    {
        $this->goLive();
        $real = $this->order('BSMS-R', 'processing');
        $test = $this->order('BSMS-T', 'processing', 10, ['is_test' => true]);
        Http::fake(['business.speso.co/*' => fn () => throw new ConnectionException('down')]);

        $this->post("/admin/orders/{$real->id}/verify")->assertRedirect();
        $this->post("/admin/orders/{$test->id}/verify")->assertRedirect();

        $this->assertSame(['processing', 'processing'], [$real->fresh()->status, $test->fresh()->status]);
    }

    // ── settings ────────────────────────────────────────────────────────────

    public function test_settings_page_never_shows_the_api_key_in_full(): void
    {
        config(['services.mnotify.api_key' => 'SECRETKEY1234567890']);
        $this->get('/admin/settings')->assertOk()->assertSee('API key saved')->assertSee('7890')->assertDontSee('SECRETKEY1234567890');
    }

    public function test_settings_page_reports_payment_status_and_warns_when_the_callback_points_at_this_computer(): void
    {
        config(['services.speso.callback_url' => 'http://127.0.0.1:8000/api/webhooks/speso']);
        $this->get('/admin/settings')->assertSee('Configured')->assertSee('set')->assertSee("can't reach it", false)->assertSee('/api/webhooks/speso');
    }

    public function test_the_owner_can_save_and_remove_the_api_key_and_switch_modes(): void
    {
        $this->post('/admin/settings', ['sandbox_mode' => '1', 'mnotify_api_key' => '  my-new-key  '])->assertSessionHasNoErrors();
        $this->assertSame('my-new-key', Setting::get('mnotify_api_key'));
        $this->assertSame('1', Setting::get('sandbox_mode'));

        $this->post('/admin/settings', ['sandbox_mode' => '1'])->assertSessionHasNoErrors(); // blank key field keeps the saved one
        $this->assertSame('my-new-key', Setting::get('mnotify_api_key'));

        $this->post('/admin/settings', ['sandbox_mode' => '1', 'clear_key' => 1]);
        $this->assertNull(Setting::get('mnotify_api_key'));
    }

    public function test_settings_save_signup_rules(): void
    {
        $this->post('/admin/settings', ['sandbox_mode' => '1', 'registration_open' => 1, 'signup_bonus' => 15]);
        $this->assertSame(['1', '15'], [Setting::get('registration_open'), Setting::get('signup_bonus')]);

        $this->post('/admin/settings', ['sandbox_mode' => '1', 'signup_bonus' => 0]); // box unticked = closed
        $this->assertSame('0', Setting::get('registration_open'));
        auth()->logout();
        $this->get('/register')->assertNotFound();
    }

    public function test_settings_are_validated(): void
    {
        $this->post('/admin/settings', [])->assertSessionHasErrors('sandbox_mode');
        $this->post('/admin/settings', ['sandbox_mode' => 'maybe'])->assertSessionHasErrors('sandbox_mode');
        $this->post('/admin/settings', ['sandbox_mode' => '1', 'signup_bonus' => -1])->assertSessionHasErrors('signup_bonus');
        $this->post('/admin/settings', ['sandbox_mode' => '1', 'signup_bonus' => 'lots'])->assertSessionHasErrors('signup_bonus');
        $this->post('/admin/settings', ['sandbox_mode' => '1', 'signup_bonus' => 10001])->assertSessionHasErrors('signup_bonus');
    }

    public function test_switching_mode_tells_the_owner_what_changed(): void
    {
        $this->post('/admin/settings', ['sandbox_mode' => '0'])->assertSessionHas('toast.type', 'warning')->assertSessionHas('toast.message', fn ($m) => str_contains($m, 'Live mode is ON'));
        $this->post('/admin/settings', ['sandbox_mode' => '1'])->assertSessionHas('toast.message', fn ($m) => str_contains($m, 'Sandbox mode is ON'));
    }

    public function test_the_connection_test_reports_the_balance_or_the_problem(): void
    {
        config(['services.mnotify.api_key' => 'k']);
        Http::fake(['api.mnotify.com/api/balance/sms*' => Http::sequence()
            ->push(['status' => 'success', 'balance' => 52, 'bonus' => 3])
            ->push(['status' => 'error', 'message' => 'invalid key'], 401)]);
        $this->post('/admin/settings/test')->assertSessionHas('toast.message', 'Connected to mNotify. SMS balance: 52 (+3 bonus).');

        $this->post('/admin/settings/test')->assertSessionHas('toast.type', 'error')->assertSessionHas('toast.message', fn ($m) => str_contains($m, 'invalid key'));
    }

    public function test_the_connection_test_without_a_key_explains_itself(): void
    {
        $this->post('/admin/settings/test')->assertSessionHas('toast.message', 'mNotify check failed: No mNotify API key set.');
    }

    // ── import page ─────────────────────────────────────────────────────────

    public function test_the_import_page_without_a_key_asks_for_one(): void
    {
        $this->get('/admin/import')->assertOk()->assertSee('No mNotify API key found');
    }

    public function test_the_import_page_shows_the_live_balance_when_connected(): void
    {
        config(['services.mnotify.api_key' => 'k']);
        Http::fake(['api.mnotify.com/api/balance/sms*' => Http::response(['status' => 'success', 'balance' => 52, 'bonus' => 0])]);
        $this->get('/admin/import')->assertOk()->assertSee('Connected to mNotify')->assertSee('52');
    }

    public function test_the_import_page_warns_when_mnotify_cannot_be_reached(): void
    {
        config(['services.mnotify.api_key' => 'k']);
        Http::fake(['api.mnotify.com/*' => Http::response([], 500)]);
        $this->get('/admin/import')->assertOk()->assertSee('Could not reach mNotify');
    }

    public function test_the_import_refuses_to_run_without_a_key_and_validates_history_days(): void
    {
        $this->post('/admin/import', ['contacts' => 1])->assertSessionHasErrors('contacts');

        config(['services.mnotify.api_key' => 'k']);
        $this->post('/admin/import', ['contacts' => 1, 'history_days' => 999])->assertSessionHasErrors('history_days');
        $this->post('/admin/import', ['contacts' => 1, 'history_days' => -5])->assertSessionHasErrors('history_days');
    }
}
