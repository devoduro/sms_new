<?php

namespace Tests\Feature;

use App\Models\Campaign;
use App\Models\Message;
use App\Models\Order;
use App\Models\User;
use Illuminate\Foundation\Testing\RefreshDatabase;
use Illuminate\Support\Facades\Cache;
use Tests\Concerns\MakesData;
use Tests\TestCase;

class CampaignsReportsDashboardTest extends TestCase
{
    use MakesData, RefreshDatabase;

    private User $me;

    protected function setUp(): void
    {
        parent::setUp();
        $this->me = $this->makeUser('user', 100);
        $this->makeSender($this->me, 'ACME');
        $this->actingAs($this->me);
    }

    /** Send for real through the app so credits, messages and counters are all genuine. */
    private function sendNow(string $numbers = '0241111111 0242222222', string $name = 'Promo', string $message = 'Hello'): Campaign
    {
        $this->post('/send', ['sender_id' => 'ACME', 'numbers' => $numbers, 'message' => $message, 'name' => $name]);

        return Campaign::where('name', $name)->firstOrFail();
    }

    private function schedule(string $name = 'Later'): Campaign
    {
        $this->post('/send', ['sender_id' => 'ACME', 'numbers' => '0241111111 0242222222', 'message' => 'Soon', 'name' => $name, 'schedule' => 1, 'scheduled_at' => now()->addDay()->format('Y-m-d\TH:i')]);

        return Campaign::where('name', $name)->firstOrFail();
    }

    // ── list ────────────────────────────────────────────────────────────────

    public function test_the_list_shows_my_campaigns_newest_first_and_hides_other_peoples(): void
    {
        $this->sendNow(name: 'First');
        $this->sendNow('0243333333', 'Second');
        $this->campaignFor($this->makeUser(), ['name' => 'Not mine']);

        $r = $this->get('/campaigns')->assertOk()->assertDontSee('Not mine');
        $this->assertSame(['Second', 'First'], $r->viewData('campaigns')->pluck('name')->all());
    }

    public function test_the_list_filters_by_status_text_and_date(): void
    {
        $a = $this->sendNow(name: 'Alpha promo', message: 'Big sale');
        $b = $this->sendNow('0243333333', 'Beta notice', 'Meeting');
        $b->update(['status' => 'failed']);
        $old = $this->campaignFor($this->me, ['name' => 'Ancient']);
        $old->forceFill(['created_at' => now()->subMonths(3)])->save();

        $names = fn (string $qs) => $this->get("/campaigns?{$qs}")->viewData('campaigns')->pluck('name')->sort()->values()->all();

        $this->assertSame(['Beta notice'], $names('status=failed'));
        $this->assertSame(['Alpha promo'], $names('q=Alpha'));
        $this->assertSame(['Alpha promo'], $names('q=Big+sale'), 'searches the message text too');
        $this->assertSame(['Alpha promo', 'Beta notice'], $names('from=' . now()->subDay()->toDateString()));
        $this->assertSame(['Ancient'], $names('to=' . now()->subMonth()->toDateString()));
        $this->assertSame([], $names('q=zzz'));
    }

    public function test_the_scheduled_view_shows_only_scheduled_campaigns(): void
    {
        $this->sendNow(name: 'Sent');
        $this->schedule('Queued');
        $r = $this->get('/campaigns?status=scheduled')->assertOk()->assertSee('Scheduled messages');
        $this->assertSame(['Queued'], $r->viewData('campaigns')->pluck('name')->all());
    }

    public function test_the_list_is_paginated(): void
    {
        foreach (range(1, 17) as $i) {
            $this->campaignFor($this->me, ['name' => "C{$i}"]);
        }
        $this->assertCount(15, $this->get('/campaigns')->viewData('campaigns'));
        $this->assertCount(2, $this->get('/campaigns?page=2')->viewData('campaigns'));
    }

    // ── detail ──────────────────────────────────────────────────────────────

    public function test_the_detail_page_shows_the_counters_and_recipients(): void
    {
        $c = $this->sendNow();
        $this->get("/campaigns/{$c->id}")->assertOk()->assertSee('Promo')->assertSee('024 111 1111')->assertSee('024 222 2222')->assertSee('Hello');
    }

    public function test_the_detail_page_filters_messages_by_status_and_search(): void
    {
        $c = $this->sendNow('0241111111 0242222222', 'Promo');
        Message::where('phone', '233242222222')->update(['status' => 'failed', 'error' => 'Invalid number']);

        $phones = fn (string $qs) => $this->get("/campaigns/{$c->id}?{$qs}")->viewData('messages')->pluck('phone')->all();

        $this->assertSame(['233242222222'], $phones('status=failed'));
        $this->assertSame(['233241111111'], $phones('status=submitted'));
        $this->assertSame(['233241111111'], $phones('q=0241111111'));
        $this->assertSame(['233241111111', '233242222222'], $phones(''));
    }

    public function test_the_detail_page_of_a_failed_campaign_shows_why(): void
    {
        $c = $this->campaignFor($this->me, ['status' => 'failed', 'error' => 'Not enough SMS credit']);
        $this->get("/campaigns/{$c->id}")->assertSee('Not enough SMS credit');
    }

    // ── export ──────────────────────────────────────────────────────────────

    public function test_export_is_a_csv_with_every_message(): void
    {
        $c = $this->sendNow('0241111111 0242222222', 'Promo', 'Hello, "friends"');
        $res = $this->get("/campaigns/{$c->id}/export");
        $rows = array_map('str_getcsv', array_filter(explode("\n", $res->streamedContent())));

        $res->assertHeader('content-disposition', 'attachment; filename=campaign-' . $c->id . '.csv');
        $this->assertSame(['name', 'phone', 'status', 'parts', 'sent_at', 'error', 'message'], $rows[0]);
        $this->assertCount(3, $rows);
        $this->assertSame('Hello, "friends"', $rows[1][6]);
        $this->assertSame('submitted', $rows[1][2]);
    }

    // ── delivery refresh ────────────────────────────────────────────────────

    public function test_refreshing_marks_submitted_messages_delivered(): void
    {
        $c = $this->sendNow();
        $this->post("/campaigns/{$c->id}/refresh")->assertSessionHas('toast.message', 'Delivery status updated.');
        $c->refresh();
        $this->assertSame([2, 2], [$c->delivered_count, $c->submitted_count]);
        $this->assertSame(['delivered', 'delivered'], Message::pluck('status')->all());
        $this->assertNotNull(Message::first()->delivered_at);
    }

    // ── retry ───────────────────────────────────────────────────────────────

    public function test_retry_with_nothing_failed_says_so_and_costs_nothing(): void
    {
        $c = $this->sendNow();
        $before = $this->me->fresh()->credits;
        $this->post("/campaigns/{$c->id}/retry")->assertSessionHas('toast.type', 'warning');
        $this->assertSame($before, $this->me->fresh()->credits);
    }

    public function test_retry_resends_failed_messages_and_charges_for_them(): void
    {
        $c = $this->sendNow();
        Message::where('phone', '233242222222')->update(['status' => 'failed', 'error' => 'Rejected']);
        $c->refreshCounts();
        $before = $this->me->fresh()->credits;

        $this->post("/campaigns/{$c->id}/retry")->assertSessionHas('toast.message', 'Retried 1 failed message(s).');

        $this->assertSame('submitted', Message::where('phone', '233242222222')->value('status'));
        $this->assertSame($before - 1, $this->me->fresh()->credits);
        $this->assertSame('completed', $c->fresh()->status);
    }

    public function test_retry_is_refused_when_the_user_cannot_afford_it(): void
    {
        $c = $this->sendNow();
        Message::query()->update(['status' => 'failed']);
        $c->refreshCounts();
        $this->me->forceFill(['credits' => 0])->save();

        $this->post("/campaigns/{$c->id}/retry")->assertSessionHas('toast.type', 'error');

        $this->assertSame(['failed', 'failed'], Message::pluck('status')->all());
    }

    // ── scheduled campaigns ─────────────────────────────────────────────────

    public function test_send_now_dispatches_a_scheduled_campaign_immediately(): void
    {
        $c = $this->schedule();
        $this->post("/campaigns/{$c->id}/send-now")->assertRedirect();
        $this->assertSame('completed', $c->fresh()->status);
        $this->assertSame(['submitted', 'submitted'], Message::pluck('status')->all());
    }

    public function test_send_now_and_cancel_only_work_on_scheduled_campaigns(): void
    {
        $c = $this->sendNow();
        $this->post("/campaigns/{$c->id}/send-now")->assertStatus(422);
        $this->post("/campaigns/{$c->id}/cancel")->assertStatus(422);
    }

    public function test_cancelling_returns_the_credits(): void
    {
        $c = $this->schedule();
        $this->assertSame(98, $this->me->fresh()->credits);
        $this->post("/campaigns/{$c->id}/cancel")->assertSessionHas('toast.message', 'Scheduled campaign cancelled. Your credits were returned.');
        $this->assertSame(100, $this->me->fresh()->credits);
        $this->assertSame('cancelled', $c->fresh()->status);
    }

    public function test_a_cancelled_campaign_cannot_be_cancelled_twice_for_a_double_refund(): void
    {
        $c = $this->schedule();
        $this->post("/campaigns/{$c->id}/cancel");
        $this->post("/campaigns/{$c->id}/cancel")->assertStatus(422);
        $this->assertSame(100, $this->me->fresh()->credits);
    }

    // ── delete ──────────────────────────────────────────────────────────────

    public function test_deleting_removes_the_campaign_and_its_messages(): void
    {
        $c = $this->sendNow();
        $this->delete("/campaigns/{$c->id}")->assertRedirect('/campaigns');
        $this->assertSame(0, Campaign::count());
        $this->assertSame(0, Message::count());
    }

    public function test_a_campaign_that_is_sending_cannot_be_deleted(): void
    {
        $c = $this->campaignFor($this->me, ['status' => 'sending']);
        $this->delete("/campaigns/{$c->id}")->assertStatus(422);
        $this->assertSame(1, Campaign::count());
    }

    // ── privacy ─────────────────────────────────────────────────────────────

    public function test_other_peoples_campaigns_are_off_limits_on_every_action(): void
    {
        $theirs = $this->campaignFor($this->makeUser(), ['status' => 'scheduled']);

        $this->get("/campaigns/{$theirs->id}")->assertNotFound();
        $this->get("/campaigns/{$theirs->id}/export")->assertNotFound();
        foreach (['refresh', 'retry', 'cancel', 'send-now'] as $action) {
            $this->post("/campaigns/{$theirs->id}/{$action}")->assertNotFound();
        }
        $this->delete("/campaigns/{$theirs->id}")->assertNotFound();
        $this->assertSame('scheduled', Campaign::withoutGlobalScopes()->find($theirs->id)->status);
    }

    // ── graphical report ────────────────────────────────────────────────────

    private function messageOn(Campaign $c, string $status, string $date): void
    {
        Message::insert(['campaign_id' => $c->id, 'phone' => '233241111111', 'body' => 'x', 'parts' => 1, 'status' => $status, 'created_at' => $date, 'updated_at' => $date]);
    }

    public function test_the_report_totals_and_chart_cover_the_chosen_dates(): void
    {
        $c = $this->campaignFor($this->me);
        $this->messageOn($c, 'delivered', '2026-03-10 10:00:00');
        $this->messageOn($c, 'delivered', '2026-03-10 11:00:00');
        $this->messageOn($c, 'failed', '2026-03-11 09:00:00');
        $this->messageOn($c, 'submitted', '2026-03-12 09:00:00');
        $this->messageOn($c, 'delivered', '2026-01-01 09:00:00'); // outside the range

        $r = $this->get('/reports?from=2026-03-10&to=2026-03-12')->assertOk();

        $this->assertSame(['10 Mar', '11 Mar', '12 Mar'], $r->viewData('chart')['labels']);
        $this->assertSame([2, 0, 0], $r->viewData('chart')['delivered']);
        $this->assertSame([0, 1, 0], $r->viewData('chart')['failed']);
        $this->assertSame([0, 0, 1], $r->viewData('chart')['submitted']);
        $this->assertSame(['messages' => 4, 'delivered' => 2, 'failed' => 1], collect($r->viewData('totals'))->only(['messages', 'delivered', 'failed'])->all());
    }

    public function test_the_report_defaults_to_the_last_fourteen_days_and_ignores_silly_ranges(): void
    {
        $this->assertCount(14, $this->get('/reports')->viewData('chart')['labels']);
        $this->assertCount(14, $this->get('/reports?from=2026-05-01&to=2026-04-01')->viewData('chart')['labels'], 'start after end');
        $this->assertCount(14, $this->get('/reports?from=2020-01-01&to=2026-01-01')->viewData('chart')['labels'], 'more than a year');
    }

    public function test_the_report_only_counts_my_messages_and_not_imported_or_test_credits(): void
    {
        $mine = $this->campaignFor($this->me, ['total_credits' => 5]);
        $imported = $this->campaignFor($this->me, ['origin' => 'imported', 'total_credits' => 900]);
        $test = $this->campaignFor($this->me, ['is_test' => true, 'total_credits' => 700]);
        $theirs = $this->campaignFor($this->makeUser(), ['total_credits' => 300]);
        $today = now()->toDateTimeString();
        $this->messageOn($mine, 'delivered', $today);
        $this->messageOn($theirs, 'delivered', $today);

        $t = $this->get('/reports')->viewData('totals');

        $this->assertSame(1, $t['messages']);
        $this->assertSame(5, $t['credits']);
    }

    // ── dashboard ───────────────────────────────────────────────────────────

    public function test_a_new_customers_dashboard_is_empty_and_offers_credits(): void
    {
        $r = $this->get('/dashboard')->assertOk()->assertSee('YOUR SMS CREDITS')->assertSee('No messages yet');
        $this->assertSame(['campaigns' => 0, 'messages' => 0, 'credits' => 0, 'contacts' => 0], $r->viewData('stats'));
        $this->assertNull($r->viewData('owner'));
    }

    public function test_dashboard_numbers_reflect_the_customers_activity(): void
    {
        $this->makeContact($this->me, '233241111111');
        $this->sendNow('0241111111 0242222222 0243333333');
        $failed = $this->sendNow('0244444444', 'Second');
        Message::where('campaign_id', $failed->id)->update(['status' => 'failed']);
        $this->campaignFor($this->makeUser()); // someone else's, must not count
        $this->schedule('Queued');

        $r = $this->get('/dashboard')->assertOk();

        $this->assertSame(3, $r->viewData('stats')['campaigns']);
        $this->assertSame(3, $r->viewData('stats')['messages'], 'submitted + delivered');
        $this->assertSame(1, $r->viewData('stats')['contacts']);
        $this->assertSame(['Delivered' => 0, 'Submitted' => 3, 'Failed' => 1, 'Pending' => 2], $r->viewData('delivery'));
        $this->assertSame(['Queued'], $r->viewData('scheduled')->pluck('name')->all());
        $this->assertCount(3, $r->viewData('recent'));
    }

    public function test_the_dashboard_never_counts_imported_history_as_credits_spent(): void
    {
        $this->campaignFor($this->me, ['origin' => 'imported', 'total_credits' => 999]);
        $this->assertSame(0, $this->get('/dashboard')->viewData('stats')['credits']);
    }

    public function test_the_owner_dashboard_shows_business_numbers_and_a_low_balance_warning(): void
    {
        $admin = $this->makeAdmin();
        $cust = $this->makeUser('user', 40);
        Order::create(['order_ref' => 'O1', 'user_id' => $cust->id, 'bundle_name' => 'S', 'credits' => 10, 'amount' => 12.5, 'status' => 'completed']);
        Order::create(['order_ref' => 'O2', 'user_id' => $cust->id, 'bundle_name' => 'S', 'credits' => 10, 'amount' => 99, 'status' => 'completed', 'is_test' => true]);
        Order::create(['order_ref' => 'O3', 'user_id' => $cust->id, 'bundle_name' => 'S', 'credits' => 10, 'amount' => 7, 'status' => 'processing']);
        config(['services.mnotify.api_key' => 'k']);
        Cache::put('mnotify.balance', ['ok' => true, 'sms' => 30, 'bonus' => 0, 'error' => null], 60);

        $r = $this->actingAs($admin)->get('/dashboard')->assertOk()->assertSee('balance is low');

        $o = $r->viewData('owner');
        // customers = setUp's user + $cust; revenue ignores the test payment; credits held = 100 (setUp user) + 40
        $this->assertSame([2, 12.5, 1, 140], [$o['users'], $o['revenue'], $o['open_orders'], $o['credits_outstanding']]);
    }

    public function test_a_customer_never_sees_the_master_balance_or_owner_menu(): void
    {
        config(['services.mnotify.api_key' => 'k']);
        Cache::put('mnotify.balance', ['ok' => true, 'sms' => 52, 'bonus' => 0, 'error' => null], 60);
        $this->get('/dashboard')->assertDontSee('SMS: 52')->assertDontSee('Owner')->assertSee('credits');
    }

    public function test_searching_a_campaigns_recipients_by_name_only_returns_that_name(): void
    {
        $c = $this->sendNow('0241111111 0242222222');
        Message::where('phone', '233241111111')->update(['name' => 'Kofi Mensah']);
        Message::where('phone', '233242222222')->update(['name' => 'Ama Boateng']);

        $names = $this->get("/campaigns/{$c->id}?q=Kofi")->viewData('messages')->pluck('name')->all();

        $this->assertSame(['Kofi Mensah'], $names);
    }
}
