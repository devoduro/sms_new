<?php

namespace Tests\Feature;

use App\Models\SenderId;
use App\Models\User;
use App\Services\MNotifyClient;
use App\Services\SenderImporter;
use Illuminate\Foundation\Testing\RefreshDatabase;
use Illuminate\Http\Client\Request;
use Illuminate\Support\Facades\Http;
use Tests\Concerns\MakesData;
use Tests\TestCase;

class SenderImportTest extends TestCase
{
    use MakesData, RefreshDatabase;

    private User $owner;

    protected function setUp(): void
    {
        parent::setUp();
        config(['services.mnotify.api_key' => 'k']);
        $this->owner = $this->makeAdmin(['phone' => '0244000000']);
    }

    private function row(int $id, string $name, string $status = 'approved', bool $otp = false, ?string $purpose = 'For sending SMS'): array
    {
        return ['_id' => $id, 'sender_name' => $name, 'purpose' => $purpose, 'status' => $status, 'is_otp' => $otp, 'otp_url' => $otp ? 'https://x.test/login' : null];
    }

    private function listIs(array $rows): void
    {
        $this->fakeHttp(['api.mnotify.com/api/senderid?*' => Http::response(['status' => 'success', 'code' => '2000', 'summary' => $rows])]);
    }

    private function customer(string $phone, string $name = 'Cust'): User
    {
        return $this->makeUser('user', 0, ['name' => $name, 'phone' => $phone]);
    }

    private function importer(): SenderImporter
    {
        return app(SenderImporter::class);
    }

    private function claim(string $name, string $phone, string $status = 'Approved'): array
    {
        return ['name' => $name, 'phone' => $phone, 'status' => $status];
    }

    // ── the list call ───────────────────────────────────────────────────────

    public function test_the_sender_list_is_read_from_the_documented_host_with_the_key(): void
    {
        $this->listIs([$this->row(1, 'ACME')]);
        $rows = app(MNotifyClient::class)->senderList();
        $this->assertSame('ACME', $rows[0]['sender_name']);
        Http::assertSent(fn (Request $r) => $r->method() === 'GET' && str_starts_with($r->url(), 'https://api.mnotify.com/api/senderid?key=k'));
    }

    public function test_the_sender_list_is_null_when_unreadable_or_without_a_key(): void
    {
        $this->fakeHttp(['api.mnotify.com/*' => Http::response(['status' => 'error', 'message' => 'invalid key'], 401)]);
        $this->assertNull(app(MNotifyClient::class)->senderList());

        $this->fakeHttp(['api.mnotify.com/*' => Http::response(['status' => 'success', 'summary' => 'not a list'])]);
        $this->assertNull(app(MNotifyClient::class)->senderList());

        $this->fakeHttp(['api.mnotify.com/*' => Http::response('', 500)]);
        $this->assertNull(app(MNotifyClient::class)->senderList());

        config(['services.mnotify.api_key' => null]);
        $this->assertNull(app(MNotifyClient::class)->senderList());
    }

    public static function statusWords(): array
    {
        return [['approved', 'approved'], ['Approved', 'approved'], ['declined', 'rejected'], ['Rejected', 'rejected'], ['Disapproved', 'rejected'], ['not approved', 'rejected'],
            ['On Hold', 'on_hold'], ['suspended', 'on_hold'], ['Pending', 'pending'], ['under review', 'pending'], ['', null], [null, null], ['banana', null]];
    }

    #[\PHPUnit\Framework\Attributes\DataProvider('statusWords')]
    public function test_mnotify_status_words_are_mapped(?string $raw, ?string $expected): void
    {
        $this->assertSame($expected, MNotifyClient::mapSenderStatus($raw));
    }

    // ── importing ───────────────────────────────────────────────────────────

    public function test_every_sender_on_the_account_is_imported_with_its_real_status_and_purpose(): void
    {
        $this->listIs([$this->row(1, 'ACME'), $this->row(2, 'WAITING', 'pending'), $this->row(3, 'NOPE', 'declined', false, null)]);

        $r = $this->importer()->import($this->owner);

        $this->assertSame([3, 3, 0], [$r['listed'], $r['created'], $r['updated']]);
        $this->assertSame(['approved', 'pending', 'rejected'], SenderId::orderBy('id')->pluck('status')->all());
        $this->assertSame('For sending SMS', SenderId::where('name', 'ACME')->value('purpose'));
        $this->assertNull(SenderId::where('name', 'NOPE')->value('purpose'));
        $this->assertSame([$this->owner->id], SenderId::pluck('user_id')->unique()->values()->all());
        $this->assertNotNull(SenderId::first()->last_checked_at);
    }

    public function test_a_name_listed_twice_keeps_the_plain_approved_one_and_not_the_otp_variant(): void
    {
        $this->listIs([$this->row(2479, 'Pastech', 'approved', true), $this->row(2405, 'Pastech'), $this->row(9, 'Other', 'approved', true), $this->row(8, 'Other', 'approved', true)]);

        $r = $this->importer()->import($this->owner);

        $this->assertSame(2, $r['created']);
        $this->assertSame(2, $r['otp_variants_skipped']);
        $this->assertSame(['Other', 'Pastech'], SenderId::orderBy('name')->pluck('name')->all());
    }

    public function test_an_approved_variant_beats_a_pending_one_of_the_same_name(): void
    {
        $this->listIs([$this->row(1, 'ACME', 'pending'), $this->row(2, 'ACME', 'approved')]);
        $this->importer()->import($this->owner);
        $this->assertSame('approved', SenderId::where('name', 'ACME')->value('status'));
    }

    public function test_names_that_cannot_be_used_are_skipped(): void
    {
        $this->listIs([$this->row(1, 'WAY_TOO_LONG_NAME'), $this->row(2, '   '), $this->row(3, 'GOOD')]);
        $this->assertSame(1, $this->importer()->import($this->owner)['created']);
    }

    public function test_the_owner_gets_a_default_sender_when_there_is_none(): void
    {
        $this->listIs([$this->row(1, 'WAIT', 'pending'), $this->row(2, 'FIRST'), $this->row(3, 'SECOND')]);
        $this->importer()->import($this->owner);
        $this->assertSame(['FIRST'], SenderId::where('is_default', true)->pluck('name')->all());
    }

    // ── linking to customers ────────────────────────────────────────────────

    public function test_a_sender_with_one_clear_owner_is_linked_to_that_customer_and_becomes_their_default(): void
    {
        $ama = $this->customer('233244408763', 'Ama');
        $this->listIs([$this->row(1, 'AMASHOP'), $this->row(2, 'OTHER')]);

        $r = $this->importer()->import($this->owner, [$this->claim('AMASHOP', '233244408763')]);

        $s = SenderId::where('name', 'AMASHOP')->first();
        $this->assertSame([$ama->id, true], [$s->user_id, (bool) $s->is_default]);
        $this->assertSame($this->owner->id, SenderId::where('name', 'OTHER')->value('user_id'));
        $this->assertSame([['name' => 'AMASHOP', 'user' => 'Ama', 'email' => $ama->email]], $r['linked']);
        $this->assertSame('no owner on record', $r['kept_with_owner'][0]['reason']);
    }

    public function test_the_phone_matches_however_it_is_written(): void
    {
        $ama = $this->customer('0244408763', 'Ama');
        foreach (['233244408763', '+233 24 440 8763', '00233244408763', '0244408763', '244408763'] as $i => $phone) {
            SenderId::query()->delete();
            $this->listIs([$this->row(1, 'AMASHOP')]);
            $this->importer()->import($this->owner, [$this->claim('AMASHOP', $phone)]);
            $this->assertSame($ama->id, SenderId::first()->user_id, "claimed phone: {$phone}");
        }
    }

    public function test_names_match_ignoring_case_spaces_and_punctuation(): void
    {
        $ama = $this->customer('233244408763');
        $this->listIs([$this->row(1, 'PCG PMCB'), $this->row(2, 'SLCE SRC')]);

        $this->importer()->import($this->owner, [$this->claim('PCG - PMCB', '233244408763'), $this->claim('slce-src', '233244408763')]);

        $this->assertSame([$ama->id, $ama->id], SenderId::orderBy('id')->pluck('user_id')->all());
    }

    public function test_the_same_customer_claiming_a_name_twice_is_still_one_owner(): void
    {
        $ama = $this->customer('233244408763');
        $this->listIs([$this->row(1, 'CHURCHCLIQ')]);
        $this->importer()->import($this->owner, [$this->claim('ChurchCliq', '233244408763'), $this->claim('CHURCHCLIQ', '0244408763')]);
        $this->assertSame($ama->id, SenderId::first()->user_id);
    }

    public function test_a_sender_claimed_by_two_different_accounts_is_not_guessed(): void
    {
        $a = $this->customer('233244000001');
        $b = $this->customer('233244000002');
        $this->listIs([$this->row(1, 'SHARED')]);

        $r = $this->importer()->import($this->owner, [$this->claim('SHARED', '233244000001'), $this->claim('SHARED', '233244000002')]);

        $this->assertSame($this->owner->id, SenderId::first()->user_id);
        $this->assertSame([], $r['linked']);
        $this->assertStringContainsString('2 different accounts', $r['kept_with_owner'][0]['reason']);
    }

    public function test_a_declined_request_is_not_ownership(): void
    {
        $this->customer('233244000001');
        $this->listIs([$this->row(1, 'ACME')]);
        $r = $this->importer()->import($this->owner, [$this->claim('ACME', '233244000001', 'Declined')]);
        $this->assertSame($this->owner->id, SenderId::first()->user_id);
        $this->assertSame([], $r['linked']);
    }

    public function test_a_claim_with_an_unknown_or_ambiguous_phone_leaves_the_sender_with_the_owner(): void
    {
        $this->customer('233244000001');
        $this->customer('0244000001', 'Twin'); // same number, different spelling: ambiguous
        $this->listIs([$this->row(1, 'GHOST'), $this->row(2, 'TWINS')]);

        $r = $this->importer()->import($this->owner, [$this->claim('GHOST', '233200999999'), $this->claim('TWINS', '233244000001')]);

        $this->assertSame([$this->owner->id, $this->owner->id], SenderId::orderBy('id')->pluck('user_id')->all());
        $this->assertStringContainsString('not a customer here', $r['kept_with_owner'][0]['reason']);
        $this->assertStringContainsString('several customers', $r['kept_with_owner'][1]['reason']);
    }

    public function test_an_owner_account_is_never_treated_as_a_customer_to_link_to(): void
    {
        $other = $this->makeAdmin(['phone' => '233244999999']);
        $this->listIs([$this->row(1, 'BOSSID')]);
        $this->importer()->import($this->owner, [$this->claim('BOSSID', '233244999999')]);
        $this->assertSame($this->owner->id, SenderId::first()->user_id);
    }

    // ── re-running ──────────────────────────────────────────────────────────

    public function test_running_it_twice_creates_nothing_new_and_keeps_the_links(): void
    {
        $ama = $this->customer('233244408763');
        $this->listIs([$this->row(1, 'AMASHOP'), $this->row(2, 'OTHER')]);
        $claims = [$this->claim('AMASHOP', '233244408763')];

        $this->importer()->import($this->owner, $claims);
        $second = $this->importer()->import($this->owner, $claims);

        $this->assertSame([0, 2], [$second['created'], $second['updated']]);
        $this->assertSame(2, SenderId::count());
        $this->assertSame($ama->id, SenderId::where('name', 'AMASHOP')->value('user_id'));
        $this->assertSame(1, count($second['linked']));
    }

    public function test_a_sender_already_given_to_a_customer_is_never_taken_away(): void
    {
        $a = $this->customer('233244000001', 'A');
        $b = $this->customer('233244000002', 'B');
        SenderId::create(['user_id' => $a->id, 'name' => 'ACME', 'status' => 'approved']);
        $this->listIs([$this->row(1, 'ACME')]);

        $this->importer()->import($this->owner, [$this->claim('ACME', '233244000002')]);

        $this->assertSame($a->id, SenderId::first()->user_id);
    }

    public function test_a_sender_still_with_the_owner_is_moved_to_its_customer_on_a_later_run(): void
    {
        $ama = $this->customer('233244408763');
        SenderId::create(['user_id' => $this->owner->id, 'name' => 'AMASHOP', 'status' => 'approved', 'is_default' => true]);
        $this->listIs([$this->row(1, 'AMASHOP')]);

        $this->importer()->import($this->owner, [$this->claim('AMASHOP', '233244408763')]);

        $s = SenderId::first();
        $this->assertSame($ama->id, $s->user_id);
        $this->assertTrue((bool) $s->is_default, 'the customer now has it as their default');
        $this->assertSame(1, SenderId::count());
    }

    public function test_the_status_of_an_existing_sender_follows_mnotify_and_it_is_matched_case_insensitively(): void
    {
        SenderId::create(['user_id' => $this->owner->id, 'name' => 'acme', 'status' => 'approved', 'is_default' => true]);
        $this->listIs([$this->row(1, 'ACME', 'declined')]);

        $this->importer()->import($this->owner);

        $this->assertSame(1, SenderId::count());
        $this->assertSame('rejected', SenderId::first()->status);
        $this->assertFalse((bool) SenderId::first()->is_default, 'a declined sender cannot stay the default');
    }

    public function test_a_dry_run_reports_but_writes_nothing(): void
    {
        $this->customer('233244408763');
        $this->listIs([$this->row(1, 'AMASHOP')]);

        $r = $this->importer()->import($this->owner, [$this->claim('AMASHOP', '233244408763')], true);

        $this->assertSame([1, 1, true], [$r['created'], count($r['linked']), $r['dry_run']]);
        $this->assertSame(0, SenderId::count());
    }

    public function test_an_unreadable_list_stops_with_a_clear_message_and_changes_nothing(): void
    {
        $this->fakeHttp(['api.mnotify.com/*' => Http::response([], 500)]);
        try {
            $this->importer()->import($this->owner);
            $this->fail('should have thrown');
        } catch (\RuntimeException $e) {
            $this->assertStringContainsString('Could not read the sender ID list', $e->getMessage());
        }
        $this->assertSame(0, SenderId::count());
    }

    // ── what the customer can then do ───────────────────────────────────────

    public function test_a_customer_can_send_with_their_linked_sender_and_others_cannot(): void
    {
        $ama = $this->makeUser('user', 10, ['phone' => '233244408763']);
        $kofi = $this->makeUser('user', 10, ['phone' => '233201234567']);
        $this->listIs([$this->row(1, 'AMASHOP')]);
        $this->importer()->import($this->owner, [$this->claim('AMASHOP', '233244408763')]);

        $this->actingAs($ama)->get('/sender-ids')->assertSee('AMASHOP');
        $this->post('/send', ['sender_id' => 'AMASHOP', 'numbers' => '0241111111', 'message' => 'Hi'])->assertSessionHasNoErrors();
        $this->assertSame(9, $ama->fresh()->credits);

        $this->actingAs($kofi)->get('/sender-ids')->assertDontSee('AMASHOP');
        $this->post('/send', ['sender_id' => 'AMASHOP', 'numbers' => '0241111111', 'message' => 'Hi'])->assertSessionHasErrors('sender_id');
        $this->assertSame(10, $kofi->fresh()->credits);
    }

    public function test_the_owner_sees_who_each_sender_belongs_to(): void
    {
        $this->customer('233244408763', 'Ama Boateng');
        $this->listIs([$this->row(1, 'AMASHOP'), $this->row(2, 'PLAIN')]);
        $this->importer()->import($this->owner, [$this->claim('AMASHOP', '233244408763')]);

        $this->actingAs($this->owner)->get('/sender-ids')->assertOk()->assertSee('AMASHOP')->assertSee('Ama Boateng')->assertSee('PLAIN')->assertSee($this->owner->name);
    }

    // ── the admin page and the command ──────────────────────────────────────

    public function test_the_admin_bms_import_brings_in_the_full_sender_list_too(): void
    {
        $this->fakeHttp([
            'api.mnotify.com/api/senderid?*' => Http::response(['status' => 'success', 'summary' => [$this->row(1, 'ACME'), $this->row(2, 'BETA')]]),
        ]);
        $this->actingAs($this->owner)->post('/admin/import', ['senders' => 1])->assertRedirect('/admin/import');
        $this->assertEqualsCanonicalizing(['ACME', 'BETA'], SenderId::pluck('name')->all());
    }

    public function test_the_command_imports_links_and_reports(): void
    {
        $ama = $this->customer('233244408763', 'Ama Boateng');
        $this->listIs([$this->row(1, 'AMASHOP'), $this->row(2, 'PLAIN')]);
        $file = tempnam(sys_get_temp_dir(), 'ow') . '.csv';
        file_put_contents($file, "name,phone,status\nAMASHOP,233244408763,Approved\n");

        $this->artisan('senders:import', ['--owners' => $file])
            ->expectsOutputToContain('Import finished')
            ->expectsOutputToContain('AMASHOP -> Ama Boateng')
            ->expectsOutputToContain('PLAIN: no owner on record')
            ->assertSuccessful();

        $this->assertSame($ama->id, SenderId::where('name', 'AMASHOP')->value('user_id'));
    }

    public function test_the_command_dry_run_and_error_paths(): void
    {
        $this->listIs([$this->row(1, 'ACME')]);
        $this->artisan('senders:import', ['--dry-run' => true])->expectsOutputToContain('Dry run')->assertSuccessful();
        $this->assertSame(0, SenderId::count());

        $this->artisan('senders:import', ['--owners' => '/no/such/file.csv'])->assertFailed();

        $bad = tempnam(sys_get_temp_dir(), 'ow') . '.csv';
        file_put_contents($bad, "a,b\n1,2\n");
        $this->artisan('senders:import', ['--owners' => $bad])->expectsOutputToContain('needs "name" and "phone"')->assertFailed();

        $this->artisan('senders:import', ['--email' => 'nobody@x.test'])->assertFailed();

        $this->fakeHttp(['api.mnotify.com/*' => Http::response([], 500)]);
        $this->artisan('senders:import')->expectsOutputToContain('Could not read the sender ID list')->assertFailed();
    }
}
