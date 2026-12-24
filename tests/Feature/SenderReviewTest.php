<?php

namespace Tests\Feature;

use App\Models\SenderId;
use App\Models\Setting;
use Illuminate\Foundation\Testing\RefreshDatabase;
use Illuminate\Http\Client\Request;
use Illuminate\Support\Facades\Http;
use Tests\Concerns\MakesData;
use Tests\TestCase;

class SenderReviewTest extends TestCase
{
    use MakesData, RefreshDatabase;

    private function live(): void
    {
        Setting::put('sandbox_mode', '0');
        Setting::put('mnotify_api_key', 'k');
    }

    public function test_a_customers_request_waits_for_the_owner_and_alerts_them_by_sms(): void
    {
        $this->live();
        $admin = $this->makeAdmin();
        $this->makeSender($admin, 'PORTAL');
        Setting::put('admin_alert_phone', '0244000111');
        Http::fake(['*senderid/status*' => Http::response(['status' => 'success', 'summary' => ['status' => 'Approved']]), '*' => Http::response(['status' => 'success', 'code' => '2000'])]);

        $me = $this->makeUser('user', 10);
        $this->actingAs($me)->post('/sender-ids', ['name' => 'MyShop', 'purpose' => 'Offers'])->assertSessionHasNoErrors();

        $s = SenderId::where('name', 'MyShop')->first();
        $this->assertSame('pending', $s->review_status);
        $this->assertSame('Awaiting admin approval', $s->status_label);
        Http::assertSent(fn (Request $r) => str_contains($r->url(), 'sms/quick') && $r['recipient'] === ['233244000111'] && $r['sender'] === 'PORTAL' && str_contains($r['message'], 'MyShop'));

        // approved at mNotify but still not usable
        $this->assertNotNull(SenderId::where('name', 'MyShop')->where('status', 'approved')->first());
        $this->assertFalse(SenderId::approved()->where('name', 'MyShop')->exists());
        $this->post('/send', ['sender_id' => 'MyShop', 'message' => 'Hi', 'numbers' => '0244123456'])->assertSessionHasErrors('sender_id');
    }

    public function test_the_owner_can_approve_and_then_decline_it(): void
    {
        $me = $this->makeUser('user', 10);
        $s = SenderId::create(['user_id' => $me->id, 'name' => 'MyShop', 'status' => 'approved', 'review_status' => 'pending']);
        $admin = $this->makeAdmin();

        $this->actingAs($admin)->get('/sender-ids')->assertOk()->assertSee('Waiting for your approval');
        $this->post("/admin/sender-ids/{$s->id}/approve")->assertRedirect();
        $this->assertTrue(SenderId::approved()->where('name', 'MyShop')->exists());
        $this->assertTrue((bool) $s->fresh()->is_default);

        $this->post("/admin/sender-ids/{$s->id}/decline", ['note' => 'Not a real brand'])->assertRedirect();
        $s->refresh();
        $this->assertSame(['declined', 'Not a real brand', false], [$s->review_status, $s->review_note, $s->is_default]);
        $this->assertSame('Declined by admin', $s->status_label);
        $this->assertFalse(SenderId::approved()->exists());
    }

    public function test_customers_cannot_approve_their_own_request(): void
    {
        $me = $this->makeUser('user', 10);
        $s = SenderId::create(['user_id' => $me->id, 'name' => 'MyShop', 'status' => 'approved', 'review_status' => 'pending']);

        $this->actingAs($me)->post("/admin/sender-ids/{$s->id}/approve")->assertForbidden();
        $this->assertSame('pending', $s->fresh()->review_status);
    }

    public function test_the_owners_own_sender_ids_need_no_review_and_no_alert(): void
    {
        $this->live();
        Setting::put('admin_alert_phone', '0244000111');
        Http::fake(['*' => Http::response(['status' => 'success', 'code' => '2000', 'summary' => ['status' => 'Pending']])]);

        $this->actingAs($this->makeAdmin())->post('/sender-ids', ['name' => 'OWNERS', 'purpose' => 'x'])->assertSessionHasNoErrors();

        $this->assertSame('approved', SenderId::first()->review_status);
        Http::assertNotSent(fn (Request $r) => str_contains($r->url(), 'sms/quick'));
    }

    public function test_a_missing_alert_phone_or_failed_sms_never_blocks_the_request(): void
    {
        $this->live();
        Http::fake(['*' => Http::response(['status' => 'success', 'code' => '2000', 'summary' => ['status' => 'Pending']])]);

        $this->actingAs($this->makeUser('user', 10))->post('/sender-ids', ['name' => 'MyShop', 'purpose' => 'x'])->assertSessionHasNoErrors();

        $this->assertSame('pending', SenderId::first()->review_status);
        Http::assertNotSent(fn (Request $r) => str_contains($r->url(), 'sms/quick'));
    }

    public function test_the_owner_saves_the_alert_phone_in_settings(): void
    {
        $this->actingAs($this->makeAdmin())->post('/admin/settings', ['sandbox_mode' => '1', 'admin_alert_phone' => '024 400 0111'])->assertSessionHasNoErrors();
        $this->assertSame('233244000111', Setting::get('admin_alert_phone'));

        $this->post('/admin/settings', ['sandbox_mode' => '1', 'admin_alert_phone' => 'abc'])->assertSessionHasErrors('admin_alert_phone');
    }
}
