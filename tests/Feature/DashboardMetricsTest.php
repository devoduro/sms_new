<?php

namespace Tests\Feature;

use App\Models\Message;
use App\Models\Order;
use App\Models\SenderId;
use App\Models\Setting;
use App\Models\User;
use Illuminate\Foundation\Testing\RefreshDatabase;
use Tests\Concerns\MakesData;
use Tests\TestCase;

class DashboardMetricsTest extends TestCase
{
    use MakesData, RefreshDatabase;

    private function sent(User $u, int $daysAgo, array $statuses, int $credits = 0): void
    {
        $at = now()->subDays($daysAgo);
        $c = $this->campaignFor($u, ['origin' => 'app', 'total_credits' => $credits, 'submitted_count' => count($statuses)]);
        $c->forceFill(['created_at' => $at])->saveQuietly();
        foreach ($statuses as $s) {
            Message::create(['campaign_id' => $c->id, 'phone' => '233241111111', 'body' => 'Hi', 'status' => $s])->forceFill(['created_at' => $at])->saveQuietly();
        }
    }

    public function test_a_customers_period_is_compared_with_the_one_before(): void
    {
        $me = $this->makeUser('user', 60);
        $this->sent($me, 1, ['delivered', 'delivered', 'delivered', 'failed', 'submitted'], 6);
        $this->sent($me, 10, ['delivered', 'failed'], 3);
        $this->sent($me, 40, ['delivered'], 50);
        $this->sent($this->makeUser(), 1, ['delivered'], 9); // someone else's

        $r = $this->actingAs($me)->get('/dashboard?days=7')->assertOk()->assertSee('left at your current pace');
        $m = $r->viewData('m');
        $this->assertSame([4, 300.0, 75.0, 25.0, 6, 100.0], [$m['sent'], $m['sent_change'], $m['rate'], $m['rate_change'], $m['credits'], $m['credits_change']]);
        $this->assertCount(7, $m['chart']['labels']);
        $this->assertSame(3, $m['chart']['delivered'][5]);
        $this->assertSame(70, $r->viewData('customer')['days_left']); // 60 credits at 6 a week
    }

    public function test_an_unknown_period_falls_back_to_thirty_days(): void
    {
        $this->actingAs($this->makeUser());
        $this->assertSame(30, $this->get('/dashboard?days=9999')->assertOk()->viewData('days'));
        $this->assertSame(30, $this->get('/dashboard?days=abc')->assertOk()->viewData('days'));
        $this->assertSame(90, $this->get('/dashboard?days=90')->assertOk()->viewData('days'));
    }

    public function test_nothing_to_compare_with_shows_no_change_and_no_rate(): void
    {
        $m = $this->actingAs($this->makeUser())->get('/dashboard')->assertOk()->viewData('m');
        $this->assertSame([null, null, null], [$m['sent_change'], $m['rate'], $m['rate_change']]);
    }

    public function test_the_owner_sees_the_whole_platform_revenue_and_top_customers(): void
    {
        $admin = $this->makeAdmin();
        [$a, $b] = [$this->makeUser('user', 0, ['name' => 'Ama Shop']), $this->makeUser('user', 0, ['name' => 'Kofi Ltd'])];
        $this->sent($a, 1, ['delivered'], 2);
        $this->sent($b, 1, ['delivered', 'failed'], 8);
        $order = fn (string $ref, float $amount, int $ago, bool $test = false) => Order::create(['order_ref' => $ref, 'user_id' => $a->id, 'bundle_name' => 'S', 'credits' => 1, 'amount' => $amount, 'status' => 'completed', 'is_test' => $test, 'paid_at' => now()->subDays($ago)]);
        $order('A', 30, 1);
        $order('B', 20, 40);
        $order('C', 99, 1, true);
        SenderId::create(['user_id' => $a->id, 'name' => 'AMA', 'status' => 'pending', 'review_status' => 'pending']);

        $r = $this->actingAs($admin)->get('/dashboard')->assertOk()->assertSee('Kofi Ltd')->assertSee('waiting for your approval');
        $o = $r->viewData('owner');
        $this->assertSame([30.0, 50.0, 1, 2, 1], [$o['period_revenue'], $o['revenue_change'], $o['period_orders'], $o['active_users'], $o['to_review']]);
        $this->assertSame([$b->id, $a->id], $o['top']->pluck('user_id')->all());
        $this->assertSame(2, $r->viewData('m')['sent']);
    }

    public function test_customers_never_get_the_business_numbers(): void
    {
        $r = $this->actingAs($this->makeUser())->get('/dashboard')->assertDontSee('Revenue')->assertDontSee('Top customers');
        $this->assertNull($r->viewData('owner'));
    }

    public function test_the_owner_sees_the_mnotify_balance_or_why_it_could_not_be_read(): void
    {
        config(['services.mnotify.api_key' => 'k']);
        \Illuminate\Support\Facades\Http::fakeSequence()
            ->push(['status' => 'error', 'message' => 'this api key cannot be used from your ip address (1.2.3.4).'], 403)
            ->push(['status' => 'success', 'balance' => 1234, 'bonus' => 0]);
        $this->actingAs($this->makeAdmin());

        $this->get('/dashboard')->assertOk()->assertSee('SMS: check failed')->assertSee('mNotify check failed: This api key cannot be used from your ip address (1.2.3.4).');
        $this->travel(11)->seconds(); // a failure is not remembered for long
        $this->get('/dashboard')->assertOk()->assertSee('SMS: 1,234')->assertDontSee('check failed');
    }

    public function test_an_unreachable_mnotify_never_puts_the_api_key_on_the_page(): void
    {
        config(['services.mnotify.api_key' => 'SECRETKEY123']);
        \Illuminate\Support\Facades\Http::fake(fn ($r) => throw new \Illuminate\Http\Client\ConnectionException('timed out for ' . $r->url()));

        $this->actingAs($this->makeAdmin())->get('/dashboard')->assertOk()->assertSee('Could not reach mNotify')->assertDontSee('SECRETKEY123');
    }

    // ── live balance ────────────────────────────────────────────────────────

    public function test_open_pages_can_ask_for_the_latest_mnotify_balance(): void
    {
        config(['services.mnotify.api_key' => 'k']);
        \Illuminate\Support\Facades\Http::fakeSequence()
            ->push(['status' => 'success', 'balance' => 0, 'bonus' => 0])
            ->push(['status' => 'success', 'balance' => 400, 'bonus' => 0]);
        $this->actingAs($this->makeAdmin());

        $this->get('/dashboard')->assertSee('data-signature="sms:0+0"', false);
        $r = $this->getJson('/balance')->assertOk()->assertJson(['signature' => 'sms:400+0', 'credits' => null]);
        $this->assertStringContainsString('SMS: 400', $r->json('chip'));
        $this->getJson('/balance')->assertJson(['signature' => 'sms:400+0']); // a second tab does not ask mNotify again
        \Illuminate\Support\Facades\Http::assertSentCount(2);
    }

    public function test_a_customers_live_balance_is_their_own_and_never_the_master_one(): void
    {
        config(['services.mnotify.api_key' => 'k']);
        \Illuminate\Support\Facades\Http::fake();

        $r = $this->actingAs($this->makeUser('user', 25))->getJson('/balance')->assertOk()->assertJson(['signature' => 'credits:25', 'credits' => '25']);
        $this->assertStringNotContainsString('SMS:', $r->json('chip'));
        \Illuminate\Support\Facades\Http::assertNothingSent();
    }

    public function test_the_live_balance_needs_a_login(): void
    {
        $this->getJson('/balance')->assertUnauthorized();
    }

    public function test_sending_takes_credits_and_tells_the_customer_what_is_left(): void
    {
        $me = $this->makeUser('user', 10);
        $this->makeSender($me);
        $this->actingAs($me)->post('/send', ['sender_id' => 'ACME', 'message' => 'Hi', 'numbers' => '0241111111 0242222222'])->assertSessionHasNoErrors();

        $this->assertSame(8, $me->fresh()->credits);
        $this->assertStringEndsWith('2 credits used. Balance: 8 credits.', session('toast.message'));
        $this->getJson('/balance')->assertJson(['signature' => 'credits:8']);
    }

    public function test_a_failed_send_says_no_credits_were_used(): void
    {
        Setting::put('sandbox_mode', '0');
        Setting::put('mnotify_api_key', 'k');
        \Illuminate\Support\Facades\Http::fake([
            '*senderid/status*' => \Illuminate\Support\Facades\Http::response(['status' => 'success', 'summary' => ['status' => 'Approved']]),
            '*balance/sms*' => \Illuminate\Support\Facades\Http::response(['status' => 'success', 'balance' => 400]),
            '*sms/quick*' => \Illuminate\Support\Facades\Http::response(['status' => 'error', 'code' => '1002'], 400),
        ]);
        $me = $this->makeUser('user', 10);
        $this->makeSender($me);
        $this->actingAs($me)->post('/send', ['sender_id' => 'ACME', 'message' => 'Hi', 'numbers' => '0241111111']);

        $this->assertSame(10, $me->fresh()->credits);
        $this->assertStringEndsWith('No credits were used. Balance: 10 credits.', session('toast.message'));
    }

    public function test_the_owner_is_not_charged_so_sees_no_credit_note(): void
    {
        $admin = $this->makeAdmin();
        $this->makeSender($admin);
        $this->actingAs($admin)->post('/send', ['sender_id' => 'ACME', 'message' => 'Hi', 'numbers' => '0241111111'])->assertSessionHasNoErrors();
        $this->assertStringNotContainsString('Balance', session('toast.message'));
    }
}
