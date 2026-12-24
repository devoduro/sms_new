<?php

namespace Tests\Feature;

use App\Models\Order;
use App\Models\Setting;
use App\Models\User;
use Illuminate\Foundation\Testing\RefreshDatabase;
use Illuminate\Support\Facades\Cache;
use Illuminate\Support\Facades\Http;
use Tests\TestCase;

class TopUpTest extends TestCase
{
    use RefreshDatabase;

    private function user(): User
    {
        $u = User::create(['name' => 'U', 'email' => 'u@example.com', 'password' => 'secret-pass-1']);
        $u->forceFill(['role' => 'user'])->save();

        return $u;
    }

    private function live(): void
    {
        config(['services.speso.api_key' => 'k', 'services.speso.webhook_secret' => 'whsec']);
        Setting::put('sandbox_mode', '0');
        Setting::put('mnotify_api_key', 'test-key');
        Cache::put('mnotify.balance', ['ok' => true, 'sms' => 100000, 'bonus' => 0, 'error' => null], 60);
    }

    private function pay(array $over = [])
    {
        return $this->post('/credits/topup', $over + ['amount' => '30', 'mobile' => '0244123456', 'network' => 'MTN']);
    }

    public function test_topup_charges_the_amount_and_credits_the_main_balance_once_paid(): void
    {
        $this->live();
        Http::fake(['*' => Http::response(['success' => true, 'status' => 'processing', 'speso_reference' => 'SP1'])]);
        $u = $this->user();
        $this->actingAs($u);

        $this->pay()->assertRedirect();
        $o = Order::first();
        $this->assertNull($o->bundle_id);
        $this->assertSame(500, $o->credits); // 30 / 0.06
        $this->assertSame('30.00', $o->amount);
        $this->assertSame('processing', $o->status);
        $this->assertSame(0, $u->fresh()->credits);

        app(\App\Services\OrderService::class)->apply($o, ['status' => 'completed', 'amount' => 30, 'currency' => 'GHS']);
        app(\App\Services\OrderService::class)->apply($o->fresh(), ['status' => 'completed', 'amount' => 30, 'currency' => 'GHS']);
        $this->assertSame(500, $u->fresh()->credits);
    }

    public function test_the_owner_rate_setting_is_used(): void
    {
        Setting::put('topup_rate', '0.05');
        $this->actingAs($this->user());
        $this->pay(['amount' => '10']);
        $this->assertSame(200, Order::first()->credits);
    }

    public function test_bad_amounts_are_rejected(): void
    {
        $this->actingAs($this->user());
        foreach (['0', '0.5', '-5', 'abc', '10.555', '5001'] as $a) {
            $this->pay(['amount' => $a])->assertSessionHasErrors('amount');
        }
        $this->assertSame(0, Order::count());
    }

    public function test_sandbox_topup_is_simulated(): void
    {
        Http::fake();
        $u = $this->user();
        $this->actingAs($u);
        $this->pay(['amount' => '6']);
        $o = Order::first();
        $this->assertTrue($o->is_test);
        Http::assertNothingSent();
        $this->post("/orders/{$o->id}/simulate");
        $this->assertSame(100, $u->fresh()->credits);
    }

    public function test_billing_page_shows_the_topup_form(): void
    {
        $this->actingAs($this->user());
        $this->get('/credits')->assertOk()->assertSee('Top up your balance');
    }
}
