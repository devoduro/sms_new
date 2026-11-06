<?php

namespace Tests\Feature;

use App\Models\Campaign;
use App\Models\CreditTransaction;
use App\Models\Message;
use App\Models\SenderId;
use App\Models\Setting;
use App\Models\User;
use App\Services\MNotifyClient;
use App\Services\SenderVerifier;
use Illuminate\Foundation\Testing\RefreshDatabase;
use Illuminate\Http\Client\ConnectionException;
use Illuminate\Http\Client\Request;
use Illuminate\Support\Facades\Cache;
use Illuminate\Support\Facades\Http;
use Tests\TestCase;

class SenderVerificationTest extends TestCase
{
    use RefreshDatabase;

    private function user(string $role = 'user', int $credits = 0): User
    {
        $u = User::create(['name' => 'U', 'email' => $role . '@example.com', 'password' => 'secret-pass-1']);
        $u->forceFill(['role' => $role, 'credits' => $credits])->save();

        return $u;
    }

    private function live(): void
    {
        config(['services.mnotify.api_key' => 'test-key']);
        Setting::put('sandbox_mode', '0');
        Cache::put('mnotify.balance', ['ok' => true, 'sms' => 100000, 'bonus' => 0, 'error' => null], 60);
    }

    private function senderReply(string $status): array
    {
        return ['status' => 'success', 'code' => '2000', 'summary' => ['_id' => 1, 'sender_name' => 'ACME', 'purpose' => 'hold pending approved', 'status' => $status, 'is_otp' => false, 'otp_url' => null]];
    }

    // ── what mNotify says → what we store ───────────────────────────────────

    public static function replies(): array
    {
        return [
            'approved (lowercase, as the live API sends it)' => ['approved', 'approved'],
            'Approved (as the docs show it)' => ['Approved', 'approved'],
            'pending' => ['Pending', 'pending'],
            'on hold' => ['On Hold', 'on_hold'],
            'declined' => ['Declined', 'rejected'],
            'rejected' => ['rejected', 'rejected'],
            'disapproved' => ['Disapproved', 'rejected'],
        ];
    }

    #[\PHPUnit\Framework\Attributes\DataProvider('replies')]
    public function test_status_text_is_mapped_correctly(string $raw, string $expected): void
    {
        $this->live();
        Http::fake(['api.mnotify.com/api/senderid/status*' => Http::response($this->senderReply($raw))]);

        $res = app(MNotifyClient::class)->senderStatus('ACME');

        $this->assertTrue($res['ok']);
        $this->assertSame($expected, $res['status'], 'purpose text containing "hold"/"pending" must not influence the result');
    }

    public function test_the_request_matches_the_documented_endpoint(): void
    {
        $this->live();
        Http::fake(['api.mnotify.com/*' => Http::response($this->senderReply('approved'))]);

        app(MNotifyClient::class)->senderStatus('My Brand');

        Http::assertSent(fn (Request $r) => $r->method() === 'POST'
            && str_starts_with($r->url(), 'https://api.mnotify.com/api/senderid/status?key=test-key')
            && $r['sender_name'] === 'My Brand');
    }

    public function test_an_unknown_name_is_reported_as_not_found_not_as_an_error(): void
    {
        $this->live();
        Http::fake(['api.mnotify.com/*' => Http::response(['status' => 'error', 'message' => 'sender id not found'], 404)]);

        $this->assertSame(['ok' => true, 'status' => 'not_found', 'error' => null], app(MNotifyClient::class)->senderStatus('Nope'));
    }

    public function test_an_unreadable_reply_or_outage_is_not_treated_as_an_answer(): void
    {
        $this->live();
        Http::fake(['api.mnotify.com/*' => Http::response($this->senderReply('Banana'))]);
        $this->assertFalse(app(MNotifyClient::class)->senderStatus('ACME')['ok']);

        Http::fake(['api.mnotify.com/*' => fn () => throw new ConnectionException('timeout')]);
        $res = app(MNotifyClient::class)->senderStatus('ACME');
        $this->assertFalse($res['ok']);
        $this->assertStringContainsString('Could not reach mNotify', $res['error']);
    }

    public function test_sandbox_with_a_key_still_checks_for_real_but_without_a_key_it_simulates(): void
    {
        config(['services.mnotify.api_key' => 'test-key']); // sandbox is the default mode
        Http::fake(['api.mnotify.com/*' => Http::response(['status' => 'error', 'message' => 'sender id not found'], 404)]);
        $this->assertSame('not_found', app(MNotifyClient::class)->senderStatus('Made up')['status']);

        config(['services.mnotify.api_key' => null]);
        Http::fake();
        $res = app(MNotifyClient::class)->senderStatus('Made up');
        $this->assertTrue($res['simulated'] ?? false);
        Http::assertNothingSent();
    }

    // ── keeping our copy in step ────────────────────────────────────────────

    public function test_verify_saves_the_new_status_and_picks_a_new_default(): void
    {
        $this->live();
        $u = $this->user();
        $a = SenderId::create(['user_id' => $u->id, 'name' => 'OLDONE', 'status' => 'approved', 'is_default' => true]);
        $b = SenderId::create(['user_id' => $u->id, 'name' => 'NEWONE', 'status' => 'approved']);
        Http::fake(['api.mnotify.com/*' => fn (Request $r) => Http::response($this->senderReply($r['sender_name'] === 'OLDONE' ? 'Declined' : 'approved'))]);

        $r = app(SenderVerifier::class)->verify($a, true);

        $this->assertTrue($r['changed']);
        $this->assertSame('rejected', $a->fresh()->status);
        $this->assertNotNull($a->fresh()->last_checked_at);
        $this->assertTrue($b->fresh()->is_default, 'the default moves to a sender that is still approved');
        $this->assertFalse($a->fresh()->is_default);
    }

    public function test_a_failed_lookup_leaves_the_saved_status_alone(): void
    {
        $this->live();
        $s = SenderId::create(['user_id' => $this->user()->id, 'name' => 'ACME', 'status' => 'approved']);
        Http::fake(['api.mnotify.com/*' => Http::response('oops', 500)]);

        $r = app(SenderVerifier::class)->verify($s, true);

        $this->assertFalse($r['ok']);
        $this->assertSame('approved', $s->fresh()->status);
    }

    public function test_a_recent_answer_is_reused_instead_of_asking_mnotify_every_send(): void
    {
        $this->live();
        $s = SenderId::create(['user_id' => $this->user()->id, 'name' => 'ACME', 'status' => 'pending']);
        Http::fake(['api.mnotify.com/*' => Http::response($this->senderReply('approved'))]);
        $v = app(SenderVerifier::class);

        $v->verify($s);
        $v->verify($s);
        Http::assertSentCount(1);

        $v->verify($s, true);
        Http::assertSentCount(2);
    }

    public function test_the_artisan_command_updates_every_sender(): void
    {
        $this->live();
        $u = $this->user();
        SenderId::create(['user_id' => $u->id, 'name' => 'GOOD', 'status' => 'pending']);
        SenderId::create(['user_id' => $u->id, 'name' => 'GONE', 'status' => 'approved']);
        Http::fake(['api.mnotify.com/*' => fn (Request $r) => $r['sender_name'] === 'GONE'
            ? Http::response(['status' => 'error', 'message' => 'sender id not found'], 404)
            : Http::response($this->senderReply('approved'))]);

        $this->artisan('senders:verify')->assertSuccessful();

        $this->assertSame('approved', SenderId::where('name', 'GOOD')->value('status'));
        $this->assertSame('not_found', SenderId::where('name', 'GONE')->value('status'));
    }

    public function test_the_verify_button_checks_all_of_the_users_senders(): void
    {
        $this->live();
        $u = $this->user();
        SenderId::create(['user_id' => $u->id, 'name' => 'ACME', 'status' => 'pending']);
        Http::fake(['api.mnotify.com/*' => Http::response($this->senderReply('Approved'))]);

        $this->actingAs($u)->post('/sender-ids/refresh')->assertRedirect();

        $this->assertSame('approved', SenderId::first()->status);
    }

    public function test_switching_to_live_reverifies_senders_saved_during_testing(): void
    {
        config(['services.mnotify.api_key' => 'test-key']);
        $admin = $this->user('admin');
        SenderId::create(['user_id' => $admin->id, 'name' => 'FAKEID', 'status' => 'approved', 'is_default' => true]); // "approved" only in sandbox
        Http::fake(['api.mnotify.com/*' => Http::response(['status' => 'error', 'message' => 'sender id not found'], 404)]);

        $this->actingAs($admin)->post('/admin/settings', ['sandbox_mode' => '0'])->assertRedirect();

        $this->assertSame('not_found', SenderId::first()->status);
    }

    public function test_the_owner_cannot_add_an_existing_sender_that_mnotify_has_never_heard_of(): void
    {
        $this->live();
        Http::fake(['api.mnotify.com/*' => Http::response(['status' => 'error', 'message' => 'sender id not found'], 404)]);

        $this->actingAs($this->user('admin'))->post('/sender-ids', ['name' => 'Ghost', 'existing' => 1])->assertSessionHasErrors('name');

        $this->assertSame(0, SenderId::count());
    }

    // ── refusing to send with a sender mNotify no longer approves ───────────

    public function test_a_live_send_is_refused_when_mnotify_says_the_sender_is_no_longer_approved(): void
    {
        $this->live();
        $u = $this->user('user', 10);
        SenderId::create(['user_id' => $u->id, 'name' => 'ACME', 'status' => 'approved']);
        Http::fake(['api.mnotify.com/api/senderid/status*' => Http::response($this->senderReply('Declined')), 'api.mnotify.com/api/sms/quick*' => Http::response(['status' => 'success'])]);

        $this->actingAs($u)->post('/send', ['sender_id' => 'ACME', 'numbers' => '0241111111', 'message' => 'Hi'])
            ->assertSessionHasErrors(['sender_id' => 'Sender ID “ACME” was declined by mNotify.']);

        Http::assertNotSent(fn (Request $r) => str_contains($r->url(), 'sms/quick'));
        $this->assertSame(0, Campaign::count());
        $this->assertSame(10, $u->fresh()->credits);
        $this->assertSame('rejected', SenderId::first()->status);
    }

    public function test_a_live_send_goes_ahead_when_the_sender_is_confirmed(): void
    {
        $this->live();
        $u = $this->user('user', 10);
        SenderId::create(['user_id' => $u->id, 'name' => 'ACME', 'status' => 'approved']);
        Http::fake([
            'api.mnotify.com/api/senderid/status*' => Http::response($this->senderReply('approved')),
            'api.mnotify.com/api/sms/quick*' => Http::response(['status' => 'success', 'code' => '2000', 'summary' => ['_id' => 'X1']]),
        ]);

        $this->actingAs($u)->post('/send', ['sender_id' => 'ACME', 'numbers' => '0241111111', 'message' => 'Hi'])->assertSessionHasNoErrors();

        $this->assertSame('completed', Campaign::first()->status);
        $this->assertSame(9, $u->fresh()->credits);
    }

    public function test_an_mnotify_outage_does_not_block_sending(): void
    {
        $this->live();
        $u = $this->user('user', 10);
        SenderId::create(['user_id' => $u->id, 'name' => 'ACME', 'status' => 'approved']);
        Http::fake([
            'api.mnotify.com/api/senderid/status*' => fn () => throw new ConnectionException('down'),
            'api.mnotify.com/api/sms/quick*' => Http::response(['status' => 'success', 'code' => '2000', 'summary' => ['_id' => 'X2']]),
        ]);

        $this->actingAs($u)->post('/send', ['sender_id' => 'ACME', 'numbers' => '0241111111', 'message' => 'Hi'])->assertSessionHasNoErrors();

        $this->assertSame('completed', Campaign::first()->status);
    }

    public function test_a_scheduled_campaign_fails_and_refunds_if_its_sender_is_withdrawn_before_it_goes_out(): void
    {
        $u = $this->user('user', 10);
        SenderId::create(['user_id' => $u->id, 'name' => 'ACME', 'status' => 'approved']);
        $this->actingAs($u)->post('/send', ['sender_id' => 'ACME', 'numbers' => '0241111111', 'message' => 'Later', 'schedule' => 1, 'scheduled_at' => now()->addHour()->format('Y-m-d\TH:i')]);
        $c = Campaign::first();
        $this->assertSame(9, $u->fresh()->credits);

        // time passes; mNotify now says the ID is gone
        $this->live();
        Http::fake(['api.mnotify.com/*' => Http::response(['status' => 'error', 'message' => 'sender id not found'], 404)]);
        $c->update(['scheduled_at' => now()->subMinute()]);
        $this->artisan('sms:run-scheduled')->assertSuccessful();

        $c->refresh();
        $this->assertSame('failed', $c->status);
        $this->assertStringContainsString('not registered at mNotify', (string) Message::first()->error);
        $this->assertSame(10, $u->fresh()->credits, 'credits come back');
        $this->assertSame(['send', 'refund'], CreditTransaction::orderBy('id')->pluck('type')->all());
        Http::assertNotSent(fn (Request $r) => str_contains($r->url(), 'sms/quick'));
    }

    public function test_sandbox_sends_are_not_blocked_by_the_check(): void
    {
        config(['services.mnotify.api_key' => 'test-key']); // sandbox on
        $u = $this->user('user', 10);
        SenderId::create(['user_id' => $u->id, 'name' => 'ACME', 'status' => 'approved']);
        Http::fake();

        $this->actingAs($u)->post('/send', ['sender_id' => 'ACME', 'numbers' => '0241111111', 'message' => 'Hi'])->assertSessionHasNoErrors();

        $this->assertSame('completed', Campaign::first()->status);
        Http::assertNothingSent();
    }
}
