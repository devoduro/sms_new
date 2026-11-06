<?php

namespace Tests\Feature;

use App\Models\Campaign;
use App\Models\Contact;
use App\Models\ContactGroup;
use App\Models\Message;
use App\Models\SenderId;
use App\Models\SmsTemplate;
use App\Models\User;
use Illuminate\Foundation\Testing\RefreshDatabase;
use Illuminate\Http\Client\Request;
use Illuminate\Support\Facades\Http;
use Tests\TestCase;

class BmsImportTest extends TestCase
{
    use RefreshDatabase;

    private function owner(): User
    {
        $u = User::create(['name' => 'Owner', 'email' => 'owner@example.com', 'password' => 'secret-pass-1']);
        $u->forceFill(['role' => 'admin'])->save();

        return $u;
    }

    private function fakeBms(): void
    {
        config(['services.mnotify.api_key' => 'k']);
        $page = fn (Request $r) => (int) (parse_url($r->url(), PHP_URL_QUERY) ? (function () use ($r) { parse_str(parse_url($r->url(), PHP_URL_QUERY), $q); return $q['page'] ?? 1; })() : 1);

        Http::fake([
            'api.mnotify.com/api/group*' => Http::response(['status' => 'success', 'group_list' => [
                ['_id' => 5, 'group_name' => 'Parliament', 'total_contacts' => 3],
                ['_id' => 6, 'group_name' => 'Empty', 'total_contacts' => 0],
            ]]),
            'api.mnotify.com/api/contact/group/5*' => fn (Request $r) => Http::response([
                'status' => 'success',
                'contacts_list' => $page($r) === 1
                    ? [['id' => 1, 'firstname' => 'Kofi', 'lastname' => 'Mensah', 'phone' => '0241111111', 'email' => 'k@x.com', 'date_of_birth' => null],
                       ['id' => 2, 'firstname' => 'Ama', 'lastname' => '', 'phone' => '0242222222', 'email' => '', 'date_of_birth' => null]]
                    : [['id' => 3, 'firstname' => 'Bad', 'lastname' => '', 'phone' => '123', 'email' => '', 'date_of_birth' => null]],
                'pagination' => ['total' => 3, 'per_page' => 2, 'current_page' => $page($r), 'last_page' => 2],
            ]),
            'api.mnotify.com/api/template*' => Http::response(['status' => 'success', 'template_list' => [['_id' => 1, 'title' => 'Hello', 'content' => 'Hi there']]]),
            'api.mnotify.com/api/report*' => fn (Request $r) => Http::response([
                'status' => 'success',
                'report' => [
                    ['_id' => 11, 'recipient' => '233241111111', 'message' => 'Notice', 'sender' => 'ACME', 'status' => 'DELIVERED', 'date_sent' => now()->subDays(2)->toDateTimeString(), 'campaign_id' => 'C1'],
                    ['_id' => 12, 'recipient' => '233242222222', 'message' => 'Notice', 'sender' => 'ACME', 'status' => 'NOT_DELIVERED', 'date_sent' => now()->subDays(2)->toDateTimeString(), 'campaign_id' => 'C1'],
                ],
                'pagination' => ['total' => 2, 'per_page' => 1000, 'current_page' => 1, 'last_page' => 1],
            ]),
            'api.mnotify.com/api/senderid/status*' => Http::response(['status' => 'success', 'summary' => ['sender_name' => 'ACME', 'status' => 'approved']]),
        ]);
    }

    public function test_import_brings_in_groups_contacts_templates_senders_and_history(): void
    {
        $this->fakeBms();
        $owner = $this->owner();
        $this->actingAs($owner);

        $this->post('/admin/import', ['contacts' => 1, 'templates' => 1, 'senders' => 1, 'history_days' => 30])->assertRedirect('/admin/import');

        $this->assertSame(['Empty', 'Parliament'], ContactGroup::orderBy('name')->pluck('name')->all());
        $this->assertSame(2, Contact::count()); // the invalid number is skipped
        $kofi = Contact::where('phone', '233241111111')->first();
        $this->assertSame('Kofi Mensah', $kofi->name);
        $this->assertSame(['Parliament'], $kofi->groups->pluck('name')->all());
        $this->assertSame('bms', $kofi->source);
        $this->assertSame('Hi there', SmsTemplate::where('title', 'Hello')->value('body'));

        $sender = SenderId::where('name', 'ACME')->first();
        $this->assertSame('approved', $sender->status);
        $this->assertSame($owner->id, $sender->user_id);

        $c = Campaign::where('origin', 'imported')->first();
        $this->assertSame(2, $c->total_recipients);
        $this->assertSame(1, $c->delivered_count);
        $this->assertSame(1, $c->failed_count);
        $this->assertSame(0, \App\Models\CreditTransaction::count(), 'imported history must not charge credits');
    }

    public function test_import_is_idempotent(): void
    {
        $this->fakeBms();
        $this->actingAs($this->owner());

        $this->post('/admin/import', ['contacts' => 1, 'templates' => 1, 'senders' => 1, 'history_days' => 30]);
        $this->post('/admin/import', ['contacts' => 1, 'templates' => 1, 'senders' => 1, 'history_days' => 30]);

        $this->assertSame(2, Contact::count());
        $this->assertSame(1, SmsTemplate::count());
        $this->assertSame(1, SenderId::count());
        $this->assertSame(1, Campaign::where('origin', 'imported')->count());
        $this->assertSame(2, Message::count());
    }

    public function test_import_goes_into_the_owners_account_not_other_users(): void
    {
        $this->fakeBms();
        $other = User::create(['name' => 'Other', 'email' => 'o@example.com', 'password' => 'secret-pass-1']);
        $this->actingAs($this->owner());
        $this->post('/admin/import', ['contacts' => 1]);

        $this->assertSame(0, Contact::withoutGlobalScopes()->where('user_id', $other->id)->count());
        $this->assertSame(2, Contact::withoutGlobalScopes()->where('user_id', auth()->id())->count());
    }

    public function test_command_line_import_works_without_a_signed_in_user(): void
    {
        $this->fakeBms();
        $owner = $this->owner();

        $this->artisan('bms:import', ['--history' => 30])->assertSuccessful();

        $this->assertSame(2, Contact::withoutGlobalScopes()->where('user_id', $owner->id)->count());
    }

    public function test_a_failing_api_stops_with_a_clear_message(): void
    {
        config(['services.mnotify.api_key' => 'k']);
        Http::fake(['api.mnotify.com/*' => Http::response(['status' => 'error', 'message' => 'invalid key'], 401)]);
        $this->actingAs($this->owner());

        $this->post('/admin/import', ['contacts' => 1])->assertSessionHasErrors('contacts');
        $this->assertSame(0, Contact::count());
    }
}
