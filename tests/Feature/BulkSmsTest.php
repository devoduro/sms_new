<?php

namespace Tests\Feature;

use App\Models\Campaign;
use App\Models\Contact;
use App\Models\ContactGroup;
use App\Models\Message;
use App\Models\SenderId;
use App\Models\Setting;
use App\Models\User;
use App\Services\SmsDispatcher;
use Illuminate\Foundation\Testing\RefreshDatabase;
use Illuminate\Http\Client\Request;
use Illuminate\Http\UploadedFile;
use Illuminate\Support\Facades\Cache;
use Illuminate\Support\Facades\Http;
use Tests\TestCase;

class BulkSmsTest extends TestCase
{
    use RefreshDatabase;

    private function login(): User
    {
        // The owner (admin) sends from the mNotify account directly, so these tests aren't affected by credits.
        $user = User::create(['name' => 'Tester', 'email' => 't@example.com', 'password' => 'secret-pass-1']);
        $user->forceFill(['role' => 'admin'])->save();
        $this->actingAs($user);

        return $user;
    }

    private function approvedSender(string $name = 'ACME'): SenderId
    {
        return SenderId::create(['user_id' => auth()->id(), 'name' => $name, 'status' => 'approved', 'is_default' => true]);
    }

    private function group(string $name, array $phones): ContactGroup
    {
        $g = ContactGroup::create(['name' => $name]);
        foreach ($phones as $name2 => $phone) {
            Contact::create(['name' => $name2, 'phone' => $phone])->groups()->attach($g);
        }

        return $g;
    }

    public function test_guests_are_sent_to_login(): void
    {
        $this->get('/dashboard')->assertRedirect('/login');
        $this->get('/send')->assertRedirect('/login');
    }

    public function test_all_pages_render(): void
    {
        $this->login();
        $this->approvedSender();
        foreach (['dashboard', 'send', 'file-sms', 'contacts', 'contacts/import', 'groups', 'sender-ids', 'templates', 'campaigns', 'reports', 'profile', 'credits',
            'admin/users', 'admin/orders', 'admin/bundles', 'admin/import', 'admin/settings'] as $uri) {
            $this->get("/{$uri}")->assertOk();
        }
    }

    public function test_sandbox_send_creates_campaign_without_calling_mnotify(): void
    {
        Http::fake();
        $this->login();
        $this->approvedSender();
        $g = $this->group('Staff', ['Kofi Mensah' => '233241111111', 'Ama Boateng' => '233242222222']);

        $this->post('/send', [
            'sender_id' => 'ACME', 'group_ids' => [$g->id], 'numbers' => '0243333333, 0241111111, 12',
            'message' => 'Hello {first_name}!',
        ])->assertRedirect();

        Http::assertNothingSent();
        $c = Campaign::first();
        $this->assertTrue($c->is_test);
        $this->assertSame('completed', $c->status);
        $this->assertSame(3, $c->total_recipients); // 2 in group + 1 new number; duplicate + invalid dropped
        $this->assertSame('Hello Kofi!', Message::where('phone', '233241111111')->value('body'));
        $this->assertSame('Hello !', Message::where('phone', '233243333333')->value('body'));
        $this->assertSame(3, $c->submitted_count);
    }

    public function test_live_send_posts_one_bulk_request_per_distinct_message(): void
    {
        Http::fake([
            'api.mnotify.com/api/balance/sms*' => Http::response(['status' => 'success', 'balance' => 100, 'bonus' => 0]),
            'api.mnotify.com/api/senderid/status*' => Http::response(['status' => 'success', 'summary' => ['status' => 'approved']]),
            'api.mnotify.com/api/sms/quick*' => Http::response([
            'status' => 'success', 'code' => '2000', 'message' => 'Message sent successfully',
            'summary' => ['_id' => 'abc123', 'type' => 'SMS', 'total_sent' => 2, 'contacts' => 2, 'total_rejected' => 0, 'numbers_sent' => ['233241111111', '233242222222'], 'credit_used' => 2, 'credit_left' => 98],
        ]),
        ]);
        Setting::put('sandbox_mode', '0');
        Setting::put('mnotify_api_key', 'test-key');
        $this->login();
        $this->approvedSender();
        $g = $this->group('Staff', ['Kofi' => '233241111111', 'Ama' => '233242222222']);

        $this->post('/send', ['sender_id' => 'ACME', 'group_ids' => [$g->id], 'message' => 'Meeting at 9am'])->assertRedirect();

        Http::assertSentCount(3); // balance pre-check + sender ID check + one bulk send
        Http::assertSent(function (Request $r) {
            if (!str_contains($r->url(), '/sms/quick')) {
                return false;
            }

            return str_contains($r->url(), 'key=test-key')
                && $r['sender'] === 'ACME' && $r['message'] === 'Meeting at 9am'
                && collect($r['recipient'])->sort()->values()->all() === ['233241111111', '233242222222'];
        });
        $c = Campaign::first();
        $this->assertFalse($c->is_test);
        $this->assertSame('completed', $c->status);
        $this->assertSame('abc123', Message::first()->provider_ref);
    }

    public function test_live_send_failure_is_recorded_and_can_be_retried(): void
    {
        Http::fake(['api.mnotify.com/api/sms/quick*' => Http::sequence()
            ->push(['status' => 'error', 'code' => '1003', 'message' => 'Insufficient balance'], 200)
            ->push(['status' => 'success', 'code' => '2000', 'summary' => ['_id' => 'zzz']])]);
        Setting::put('sandbox_mode', '0');
        Setting::put('mnotify_api_key', 'test-key');
        Cache::put('mnotify.balance', ['ok' => false, 'sms' => null, 'bonus' => null, 'error' => 'x'], 60); // skip pre-check
        $this->login();
        $this->approvedSender();

        $this->post('/send', ['sender_id' => 'ACME', 'numbers' => '0241111111', 'message' => 'Hi'])->assertRedirect();

        $c = Campaign::first();
        $this->assertSame('failed', $c->status);
        $this->assertSame(1, $c->failed_count);
        $this->assertStringContainsString('Not enough SMS credit', $c->error);

        $this->post("/campaigns/{$c->id}/retry")->assertRedirect();
        $this->assertSame('completed', $c->fresh()->status);
    }

    public function test_unapproved_sender_is_refused(): void
    {
        $this->login();
        SenderId::create(['name' => 'PENDING1', 'status' => 'pending']);
        $this->post('/send', ['sender_id' => 'PENDING1', 'numbers' => '0241111111', 'message' => 'Hi'])->assertSessionHasErrors('sender_id');
        $this->assertSame(0, Campaign::count());
    }

    public function test_scheduled_campaign_is_held_then_sent_when_due(): void
    {
        $this->login();
        $this->approvedSender();

        $this->post('/send', [
            'sender_id' => 'ACME', 'numbers' => '0241111111', 'message' => 'Later', 'schedule' => 1,
            'scheduled_at' => now()->addHour()->format('Y-m-d\TH:i'),
        ])->assertRedirect();

        $c = Campaign::first();
        $this->assertSame('scheduled', $c->status);
        $this->assertSame(0, app(SmsDispatcher::class)->runDue());

        $c->update(['scheduled_at' => now()->subMinute()]);
        $this->artisan('sms:run-scheduled')->assertSuccessful();
        $this->assertSame('completed', $c->fresh()->status);
    }

    public function test_past_schedule_is_rejected(): void
    {
        $this->login();
        $this->approvedSender();
        $this->post('/send', ['sender_id' => 'ACME', 'numbers' => '0241111111', 'message' => 'x', 'schedule' => 1, 'scheduled_at' => now()->subHour()->format('Y-m-d\TH:i')])
            ->assertSessionHasErrors('scheduled_at');
    }

    public function test_opted_out_contacts_are_skipped(): void
    {
        $this->login();
        $this->approvedSender();
        $g = $this->group('All', ['A' => '233241111111', 'B' => '233242222222']);
        Contact::where('phone', '233242222222')->update(['is_opted_out' => true]);

        $this->post('/send', ['sender_id' => 'ACME', 'group_ids' => [$g->id], 'message' => 'Hi'])->assertRedirect();
        $this->assertSame(['233241111111'], Message::pluck('phone')->all());
    }

    public function test_file_sms_personalises_each_row(): void
    {
        $this->login();
        $this->approvedSender();
        $csv = "phone,name,balance\n0241111111,Kofi Mensah,GHS 150\n20 222 2222,Ama,GHS 0\nnot-a-number,Bad,GHS 1\n";
        $file = UploadedFile::fake()->createWithContent('fees.csv', $csv);

        $res = $this->post('/file-sms', ['file' => $file]);
        $res->assertRedirect();
        $token = basename($res->headers->get('Location'));

        $this->post("/file-sms/{$token}", [
            'phone_column' => 'phone', 'name_column' => 'name', 'message_mode' => 'template',
            'template' => 'Dear {name}, you owe {balance}.', 'sender_id' => 'ACME',
        ])->assertRedirect();

        $this->assertSame(2, Message::count());
        $this->assertSame('Dear Kofi Mensah, you owe GHS 150.', Message::where('phone', '233241111111')->value('body'));
        $this->assertSame('Dear Ama, you owe GHS 0.', Message::where('phone', '233202222222')->value('body'));
    }

    public function test_contact_import_dedupes_and_assigns_groups(): void
    {
        $this->login();
        $csv = "name,mobile,group\nKofi,0241111111,Customers\nKofi Again,241111111,Customers;VIP\nBad,123,Customers\n";
        $this->post('/contacts/import', ['file' => UploadedFile::fake()->createWithContent('c.csv', $csv), 'new_group' => 'Imported'])->assertRedirect('/contacts');

        $this->assertSame(1, Contact::count());
        $c = Contact::first();
        $this->assertSame('Kofi Again', $c->name);
        $this->assertEqualsCanonicalizing(['Customers', 'VIP', 'Imported'], $c->groups->pluck('name')->all());
    }

    public function test_sender_id_registration_flow_in_sandbox(): void
    {
        $this->login();
        $this->post('/sender-ids', ['name' => 'MyBrand', 'purpose' => 'Notices'])->assertRedirect();
        $s = SenderId::first();
        $this->assertSame('pending', $s->status);
        $this->assertSame(auth()->id(), $s->user_id);

        $this->post("/sender-ids/{$s->id}/refresh")->assertRedirect();
        $this->assertSame('approved', $s->fresh()->status);
        $this->assertTrue($s->fresh()->is_default);
    }

    public function test_delivery_report_updates_statuses(): void
    {
        $this->login();
        $this->approvedSender();
        $this->post('/send', ['sender_id' => 'ACME', 'numbers' => '0241111111', 'message' => 'Hi'])->assertRedirect();
        $c = Campaign::first();

        $this->post("/campaigns/{$c->id}/refresh")->assertRedirect();
        $this->assertSame('delivered', Message::first()->status);
        $this->assertSame(1, $c->fresh()->delivered_count);
    }
}
