<?php

namespace Tests\Unit;

use App\Models\Campaign;
use App\Models\Contact;
use App\Models\ContactGroup;
use App\Models\CreditTransaction;
use App\Models\Message;
use App\Models\SenderId;
use App\Models\SmsTemplate;
use App\Models\User;
use App\Services\BmsImporter;
use App\Services\ContactImporter;
use App\Services\InsufficientCredits;
use App\Services\SmsDispatcher;
use App\Services\SpreadsheetReader;
use Illuminate\Foundation\Testing\RefreshDatabase;
use Illuminate\Http\Client\Request;
use Illuminate\Support\Facades\Http;
use PhpOffice\PhpSpreadsheet\Spreadsheet;
use PhpOffice\PhpSpreadsheet\Writer\Xlsx;
use Tests\Concerns\MakesData;
use Tests\TestCase;

class DispatcherAndImportersTest extends TestCase
{
    use MakesData, RefreshDatabase;

    private function rows(array $phones, string $body = 'Hi'): \Illuminate\Support\Collection
    {
        return collect($phones)->map(fn ($p) => ['phone' => $p, 'name' => null, 'body' => $body, 'contact_id' => null]);
    }

    private function dispatcher(): SmsDispatcher
    {
        return app(SmsDispatcher::class);
    }

    private function csv(string $content, string $ext = 'csv'): string
    {
        $path = tempnam(sys_get_temp_dir(), 'sp') . ".{$ext}";
        file_put_contents($path, $content);

        return $path;
    }

    // ── resolveRecipients ───────────────────────────────────────────────────

    public function test_resolve_recipients_combines_groups_contacts_and_numbers_without_duplicates(): void
    {
        $u = $this->makeUser();
        $a = $this->makeContact($u, '233241111111', 'Kofi Mensah', ['custom1' => 'Accra']);
        $b = $this->makeContact($u, '233242222222', 'Ama Boateng');
        $g = $this->makeGroup($u, 'Team', [$a, $b]);
        $this->actingAs($u);

        $res = $this->dispatcher()->resolveRecipients('Hi {first_name} {custom1}', [$g->id], [], '0243333333, 0241111111 bad 0243333333');

        $this->assertSame(['233241111111' => 'Hi Kofi Accra', '233242222222' => 'Hi Ama', '233243333333' => 'Hi'], $res['rows']->pluck('body', 'phone')->all());
        $this->assertSame(['bad'], $res['invalid']);
        $this->assertSame(2, $res['duplicates']);
        $this->assertSame(0, $res['opted_out']);
    }

    public function test_resolve_recipients_can_pick_individual_contacts_by_id(): void
    {
        $u = $this->makeUser();
        $a = $this->makeContact($u, '233241111111');
        $this->makeContact($u, '233242222222');
        $this->actingAs($u);

        $res = $this->dispatcher()->resolveRecipients('Hi', [], [$a->id], '');

        $this->assertSame(['233241111111'], $res['rows']->pluck('phone')->all());
        $this->assertSame($a->id, $res['rows'][0]['contact_id']);
    }

    public function test_resolve_recipients_with_nothing_selected_is_empty(): void
    {
        $this->actingAs($this->makeUser());
        $res = $this->dispatcher()->resolveRecipients('Hi', [], [], '   ');
        $this->assertSame([0, [], 0, 0], [$res['rows']->count(), $res['invalid'], $res['opted_out'], $res['duplicates']]);
    }

    public function test_opted_out_contacts_are_skipped_however_they_are_reached(): void
    {
        $u = $this->makeUser();
        $out = $this->makeContact($u, '233241111111', 'Out', ['is_opted_out' => true]);
        $g = $this->makeGroup($u, 'Team', [$out]);
        $this->actingAs($u);

        $res = $this->dispatcher()->resolveRecipients('Hi', [$g->id], [$out->id], '0241111111');

        $this->assertSame(0, $res['rows']->count());
        $this->assertSame(1, $res['opted_out'], 'one person, reached by group, by id and by number, is counted once');
    }

    // ── createCampaign ──────────────────────────────────────────────────────

    public function test_creating_a_campaign_charges_the_owner_in_one_ledger_row(): void
    {
        $u = $this->makeUser('user', 10);
        $this->actingAs($u);

        $c = $this->dispatcher()->createCampaign(['name' => 'N', 'type' => 'quick', 'sender_id' => 'ACME', 'message' => 'Hi'], $this->rows(['233241111111', '233242222222'], str_repeat('a', 161)));

        $this->assertSame(6, $u->fresh()->credits);
        $this->assertSame([-4], CreditTransaction::pluck('credits')->all());
        $this->assertSame('campaign:' . $c->id, CreditTransaction::first()->reference);
        $this->assertSame(['draft', 2, 4, false], [$c->status, $c->total_recipients, $c->total_credits, $c->is_test === false]);
        $this->assertSame([true, true], Message::pluck('charged')->all());
    }

    public function test_not_enough_credits_rolls_everything_back(): void
    {
        $u = $this->makeUser('user', 1);
        $this->actingAs($u);

        $this->expectException(InsufficientCredits::class);
        try {
            $this->dispatcher()->createCampaign(['name' => 'N', 'type' => 'quick', 'sender_id' => 'ACME'], $this->rows(['233241111111', '233242222222']));
        } finally {
            $this->assertSame(0, Campaign::withoutGlobalScopes()->count());
            $this->assertSame(0, Message::count());
            $this->assertSame(1, $u->fresh()->credits);
        }
    }

    public function test_the_owner_is_not_charged_and_a_scheduled_campaign_is_marked_scheduled(): void
    {
        $admin = $this->makeAdmin();
        $this->actingAs($admin);
        $when = now()->addDay();

        $c = $this->dispatcher()->createCampaign(['name' => 'N', 'type' => 'quick', 'sender_id' => 'ACME'], $this->rows(['233241111111']), $when);

        $this->assertSame('scheduled', $c->status);
        $this->assertSame(0, CreditTransaction::count());
        $this->assertSame([false], Message::pluck('charged')->all());
    }

    public function test_a_campaign_can_be_created_for_a_named_user_without_anyone_signed_in(): void
    {
        $u = $this->makeUser('user', 5);
        $c = $this->dispatcher()->createCampaign(['name' => 'N', 'type' => 'quick', 'sender_id' => 'ACME', 'user_id' => $u->id], $this->rows(['233241111111']));
        $this->assertSame($u->id, $c->user_id);
        $this->assertSame(4, $u->fresh()->credits);
    }

    public function test_a_five_thousand_recipient_campaign_is_stored_in_chunks(): void
    {
        $u = $this->makeUser('user', 6000);
        $this->actingAs($u);
        $phones = array_map(fn ($i) => '23324' . str_pad((string) $i, 7, '0', STR_PAD_LEFT), range(1, 1200));

        $c = $this->dispatcher()->createCampaign(['name' => 'Big', 'type' => 'quick', 'sender_id' => 'ACME'], $this->rows($phones));

        $this->assertSame(1200, $c->total_recipients);
        $this->assertSame(4800, $u->fresh()->credits);
    }

    // ── dispatch ────────────────────────────────────────────────────────────

    public function test_dispatch_sends_one_request_per_distinct_text_and_never_more_than_500_numbers(): void
    {
        $this->goLive();
        $u = $this->makeAdmin();
        $this->actingAs($u);
        $phones = array_map(fn ($i) => '23324' . str_pad((string) $i, 7, '0', STR_PAD_LEFT), range(1, 1100));
        $rows = $this->rows($phones, 'Same text')->merge($this->rows(['233209999999'], 'Different text'));
        $this->fakeHttp(['api.mnotify.com/*' => Http::response(['status' => 'success', 'code' => '2000', 'summary' => ['_id' => 'R1']])]);

        $c = $this->dispatcher()->createCampaign(['name' => 'N', 'type' => 'quick', 'sender_id' => 'ACME'], $rows);
        $this->dispatcher()->dispatch($c);

        $sizes = [];
        Http::assertSent(function (Request $r) use (&$sizes) {
            $sizes[] = count($r['recipient']);

            return true;
        });
        sort($sizes);
        $this->assertSame([1, 100, 500, 500], $sizes, '1100 same-text numbers become 500+500+100, the other text is its own request');
        $this->assertSame('completed', $c->fresh()->status);
    }

    public function test_numbers_mnotify_did_not_accept_fail_and_are_refunded_individually(): void
    {
        $this->goLive();
        $u = $this->makeUser('user', 10);
        $this->actingAs($u);
        $this->fakeHttp(['api.mnotify.com/*' => Http::response(['status' => 'success', 'code' => '2000', 'summary' => ['_id' => 'R1', 'numbers_sent' => ['233241111111']]])]);

        $c = $this->dispatcher()->createCampaign(['name' => 'N', 'type' => 'quick', 'sender_id' => 'ACME'], $this->rows(['233241111111', '233242222222']));
        $this->dispatcher()->dispatch($c);

        $this->assertSame('submitted', Message::where('phone', '233241111111')->value('status'));
        $bad = Message::where('phone', '233242222222')->first();
        $this->assertSame('failed', $bad->status);
        $this->assertStringContainsString('Rejected by mNotify', $bad->error);
        $this->assertSame(9, $u->fresh()->credits, 'one of the two credits came back');
        $c->refresh();
        $this->assertSame(['partial', 1, 1], [$c->status, $c->submitted_count, $c->failed_count]);
    }

    public function test_a_wholly_failed_send_refunds_everything_and_records_the_reason(): void
    {
        $this->goLive();
        $u = $this->makeUser('user', 10);
        $this->actingAs($u);
        $this->fakeHttp(['api.mnotify.com/*' => Http::response(['status' => 'error', 'code' => '1003'])]);

        $c = $this->dispatcher()->createCampaign(['name' => 'N', 'type' => 'quick', 'sender_id' => 'ACME'], $this->rows(['233241111111', '233242222222']));
        $this->dispatcher()->dispatch($c);

        $c->refresh();
        $this->assertSame(['failed', 0, 2], [$c->status, $c->submitted_count, $c->failed_count]);
        $this->assertStringContainsString('Not enough SMS credit', $c->error);
        $this->assertSame(10, $u->fresh()->credits);
        $this->assertSame(0, $c->total_credits, 'a failed message used no credit');
    }

    public function test_dispatching_twice_does_not_resend_messages_already_sent(): void
    {
        $this->goLive();
        $this->actingAs($this->makeAdmin());
        $this->fakeHttp(['api.mnotify.com/*' => Http::response(['status' => 'success', 'code' => '2000', 'summary' => ['_id' => 'R1']])]);

        $c = $this->dispatcher()->createCampaign(['name' => 'N', 'type' => 'quick', 'sender_id' => 'ACME'], $this->rows(['233241111111']));
        $this->dispatcher()->dispatch($c);
        $this->dispatcher()->dispatch($c->fresh());

        Http::assertSentCount(1);
    }

    // ── scheduled campaigns ─────────────────────────────────────────────────

    public function test_run_due_sends_only_campaigns_whose_time_has_come(): void
    {
        $u = $this->makeUser('user', 10);
        $this->actingAs($u);
        $due = $this->dispatcher()->createCampaign(['name' => 'Due', 'type' => 'quick', 'sender_id' => 'ACME'], $this->rows(['233241111111']), now()->subMinute());
        $later = $this->dispatcher()->createCampaign(['name' => 'Later', 'type' => 'quick', 'sender_id' => 'ACME'], $this->rows(['233242222222']), now()->addHour());
        $sent = $this->campaignFor($u, ['name' => 'Already sent', 'status' => 'completed', 'scheduled_at' => now()->subDay()]);

        $this->assertSame(1, $this->dispatcher()->runDue());
        $this->assertSame(['completed', 'scheduled', 'completed'], [$due->fresh()->status, $later->fresh()->status, $sent->fresh()->status]);
        $this->assertSame(0, $this->dispatcher()->runDue(), 'nothing more is due');
    }

    // ── delivery refresh ────────────────────────────────────────────────────

    public function test_refresh_delivery_updates_each_message_and_leaves_pending_ones_alone(): void
    {
        $this->goLive();
        $u = $this->makeAdmin();
        $this->actingAs($u);
        $c = $this->campaignFor($u, ['status' => 'completed']);
        foreach (['233241111111', '233242222222', '233243333333'] as $p) {
            Message::create(['campaign_id' => $c->id, 'phone' => $p, 'body' => 'x', 'parts' => 1, 'status' => 'submitted', 'provider_ref' => 'REF1']);
        }
        $this->fakeHttp(['api.mnotify.com/*' => Http::response(['status' => 'success', 'report' => [
            ['recipient' => '233241111111', 'status' => 'DELIVERED'],
            ['recipient' => '233242222222', 'status' => 'NOT_DELIVERED'],
            ['recipient' => '233243333333', 'status' => 'SUBMITTED'],
        ]])]);

        $err = $this->dispatcher()->refreshDelivery($c);

        $this->assertNull($err);
        $this->assertSame(['delivered', 'failed', 'submitted'], Message::orderBy('id')->pluck('status')->all());
        $this->assertSame('Not delivered (network report)', Message::where('phone', '233242222222')->value('error'));
        $c->refresh();
        $this->assertSame([1, 2, 1], [$c->delivered_count, $c->submitted_count, $c->failed_count]);
    }

    public function test_refresh_delivery_returns_the_problem_when_mnotify_has_no_report_yet(): void
    {
        $this->goLive();
        $u = $this->makeAdmin();
        $c = $this->campaignFor($u);
        Message::create(['campaign_id' => $c->id, 'phone' => '233241111111', 'body' => 'x', 'parts' => 1, 'status' => 'submitted', 'provider_ref' => 'REF1']);
        $this->fakeHttp(['api.mnotify.com/*' => Http::response(['status' => 'error', 'message' => 'report not ready'], 404)]);

        $this->assertSame('report not ready', $this->dispatcher()->refreshDelivery($c));
        $this->assertSame('submitted', Message::first()->status);
    }

    // ── ContactImporter ─────────────────────────────────────────────────────

    public function test_contact_importer_adds_updates_and_counts_invalid_rows(): void
    {
        $u = $this->makeUser();
        $this->makeContact($u, '233241111111', 'Old', ['email' => 'keep@x.com']);

        $stats = app(ContactImporter::class)->import([
            ['phone' => '0241111111', 'name' => 'New Name'],
            ['phone' => '0202222222', 'name' => 'Fresh', 'email' => 'f@x.com', 'custom1' => 'c1', 'custom2' => 'c2'],
            ['phone' => 'junk'],
            ['phone' => null],
        ], [], 'import', $u);

        $this->assertSame(['created' => 1, 'updated' => 1, 'invalid' => 2, 'total' => 4], $stats);
        $old = Contact::withoutGlobalScopes()->where('phone', '233241111111')->first();
        $this->assertSame(['New Name', 'keep@x.com', 'manual'], [$old->name, $old->email, $old->source], 'blank fields never erase what is there; the original source is kept');
        $new = Contact::withoutGlobalScopes()->where('phone', '233202222222')->first();
        $this->assertSame(['Fresh', 'f@x.com', 'c1', 'c2', 'import', $u->id], [$new->name, $new->email, $new->custom1, $new->custom2, $new->source, $new->user_id]);
    }

    public function test_when_a_number_repeats_in_one_file_the_last_row_wins(): void
    {
        $u = $this->makeUser();
        $stats = app(ContactImporter::class)->import([['phone' => '0241111111', 'name' => 'First'], ['phone' => '233241111111', 'name' => 'Second']], [], 'import', $u);
        $this->assertSame(1, $stats['created']);
        $this->assertSame('Second', Contact::withoutGlobalScopes()->value('name'));
    }

    public function test_contact_importer_attaches_shared_and_per_row_groups_without_duplicating_links(): void
    {
        $u = $this->makeUser();
        $all = $this->makeGroup($u, 'All');
        $vip = $this->makeGroup($u, 'VIP');
        $imp = app(ContactImporter::class);

        $imp->import([['phone' => '0241111111', 'groups' => [$vip->id]], ['phone' => '0242222222']], [$all->id], 'import', $u);
        $imp->import([['phone' => '0241111111']], [$all->id], 'import', $u); // again

        $this->assertSame(2, $all->contacts()->count());
        $this->assertSame(1, $vip->contacts()->count());
        $this->assertSame(3, \DB::table('contact_contact_group')->count());
    }

    public function test_contact_importer_trims_long_values_and_handles_thousands_of_rows(): void
    {
        $u = $this->makeUser();
        $records = array_map(fn ($i) => ['phone' => '23324' . str_pad((string) $i, 7, '0', STR_PAD_LEFT), 'name' => $i === 1 ? str_repeat('n', 400) : "P{$i}"], range(1, 1300));

        $stats = app(ContactImporter::class)->import($records, [], 'import', $u);

        $this->assertSame(1300, $stats['created']);
        $this->assertSame(1300, Contact::withoutGlobalScopes()->count());
        $this->assertSame(250, mb_strlen(Contact::withoutGlobalScopes()->where('phone', '233240000001')->value('name')));
    }

    public function test_contact_importer_never_touches_another_users_contact_with_the_same_number(): void
    {
        $a = $this->makeUser();
        $b = $this->makeUser();
        $this->makeContact($b, '233241111111', 'B contact');

        app(ContactImporter::class)->import([['phone' => '0241111111', 'name' => 'A contact']], [], 'import', $a);

        $this->assertSame(['B contact', 'A contact'], Contact::withoutGlobalScopes()->orderBy('id')->pluck('name')->all());
    }

    public function test_contact_importer_defaults_to_the_signed_in_user(): void
    {
        $u = $this->makeUser();
        $this->actingAs($u);
        app(ContactImporter::class)->import([['phone' => '0241111111']]);
        $this->assertSame($u->id, Contact::first()->user_id);
    }

    // ── SpreadsheetReader ───────────────────────────────────────────────────

    public function test_reader_handles_comma_semicolon_and_tab_files(): void
    {
        foreach ([',' => "a,b\n1,2\n", ';' => "a;b\n1;2\n", "\t" => "a\tb\n1\t2\n"] as $sep => $content) {
            $r = SpreadsheetReader::read($this->csv($content));
            $this->assertSame(['a', 'b'], $r['headers'], 'separator ' . json_encode($sep));
            $this->assertSame([['a' => '1', 'b' => '2']], $r['rows']);
        }
    }

    public function test_reader_is_not_fooled_by_spaces_in_headers_or_values(): void
    {
        $r = SpreadsheetReader::read($this->csv("Phone Number,Full Name\n0241111111,Kofi Mensah\n"));
        $this->assertSame(['Phone Number', 'Full Name'], $r['headers']);
        $this->assertSame('Kofi Mensah', $r['rows'][0]['Full Name']);
    }

    public function test_reader_handles_quotes_a_bom_and_windows_line_endings(): void
    {
        $r = SpreadsheetReader::read($this->csv("\xEF\xBB\xBFname,notes\r\n\"Mensah, Kofi\",\"said \"\"hi\"\"\"\r\n"));
        $this->assertSame(['name', 'notes'], $r['headers'], 'the byte-order mark is not part of the first header');
        $this->assertSame(['name' => 'Mensah, Kofi', 'notes' => 'said "hi"'], $r['rows'][0]);
    }

    public function test_reader_names_blank_and_duplicate_headers_and_skips_blank_rows(): void
    {
        $r = SpreadsheetReader::read($this->csv("name,,name\nA,B,C\n,,\n  , ,\nD,E,F\n"));
        $this->assertSame(['name', 'Column 2', 'name_'], $r['headers']);
        $this->assertSame([['name' => 'A', 'Column 2' => 'B', 'name_' => 'C'], ['name' => 'D', 'Column 2' => 'E', 'name_' => 'F']], $r['rows']);
    }

    public function test_reader_trims_values_and_tolerates_short_rows(): void
    {
        $r = SpreadsheetReader::read($this->csv("a,b,c\n  x  ,y\n"));
        $this->assertSame(['a' => 'x', 'b' => 'y', 'c' => ''], $r['rows'][0]);
    }

    public function test_reader_returns_no_rows_for_a_header_only_file(): void
    {
        $this->assertSame([], SpreadsheetReader::read($this->csv("phone,name\n"))['rows']);
    }

    public function test_reader_reads_the_first_sheet_of_an_excel_file(): void
    {
        $book = new Spreadsheet();
        $book->getActiveSheet()->fromArray([['phone', 'name'], [241111111, 'Kofi'], ['0202222222', 'Ama']]);
        $book->createSheet()->setTitle('Other')->fromArray([['ignored'], ['x']]);
        $path = tempnam(sys_get_temp_dir(), 'xl') . '.xlsx';
        (new Xlsx($book))->save($path);

        $r = SpreadsheetReader::read($path);

        $this->assertSame(['phone', 'name'], $r['headers']);
        $this->assertSame(['241111111', '0202222222'], array_column($r['rows'], 'phone'));
    }

    public function test_the_delimiter_sniffer_prefers_the_most_common_separator(): void
    {
        $this->assertSame(',', SpreadsheetReader::sniffDelimiter($this->csv("a,b,c;d\n")));
        $this->assertSame(';', SpreadsheetReader::sniffDelimiter($this->csv("a;b;c,d\n")));
        $this->assertSame("\t", SpreadsheetReader::sniffDelimiter($this->csv("a\tb\tc\n")));
        $this->assertSame(',', SpreadsheetReader::sniffDelimiter($this->csv("single\n")), 'no separator at all: comma');
    }

    public function test_column_guessing(): void
    {
        $g = SpreadsheetReader::guessColumns(['Full Name', 'Mobile Number', 'E-mail', 'SMS Text']);
        $this->assertSame(['phone' => 'Mobile Number', 'name' => 'Full Name', 'email' => 'E-mail', 'message' => 'SMS Text'], $g);

        $none = SpreadsheetReader::guessColumns(['a', 'b']);
        $this->assertSame([null, null, null, null], array_values($none));

        $this->assertSame('MSISDN', SpreadsheetReader::guessColumns(['id', 'MSISDN'])['phone']);
        $this->assertSame('Tel', SpreadsheetReader::guessColumns(['Tel'])['phone']);
    }

    // ── BmsImporter details ─────────────────────────────────────────────────

    private function importer(): BmsImporter
    {
        return app(BmsImporter::class);
    }

    public function test_bms_contacts_map_name_title_birthday_and_trim_group_names(): void
    {
        config(['services.mnotify.api_key' => 'k']);
        $owner = $this->makeAdmin();
        Http::fake([
            'api.mnotify.com/api/group*' => Http::response(['status' => 'success', 'group_list' => [['_id' => 7, 'group_name' => '  Parliament  ', 'total_contacts' => 1]]]),
            'api.mnotify.com/api/contact/group/7*' => Http::response(['status' => 'success', 'contacts_list' => [
                ['id' => 1, 'title' => 'Hon.', 'firstname' => 'Kofi', 'lastname' => 'Mensah', 'phone' => '0241111111', 'email' => 'k@x.com', 'date_of_birth' => '1980-01-02'],
            ], 'pagination' => ['current_page' => 1, 'last_page' => 1]]),
        ]);

        $stats = $this->importer()->run($owner, ['contacts' => true, 'templates' => false, 'senders' => false]);

        $c = Contact::withoutGlobalScopes()->first();
        $this->assertSame(['Kofi Mensah', 'k@x.com', 'Hon.', '1980-01-02', 'bms'], [$c->name, $c->email, $c->custom1, $c->custom2, $c->source]);
        $this->assertSame('Parliament', ContactGroup::withoutGlobalScopes()->first()->name);
        $this->assertSame(['groups' => 1, 'contacts_created' => 1, 'contacts_updated' => 0, 'contacts_skipped' => 0], $stats);
    }

    public function test_bms_empty_groups_are_created_without_asking_for_their_contacts(): void
    {
        config(['services.mnotify.api_key' => 'k']);
        Http::fake(['api.mnotify.com/api/group*' => Http::response(['status' => 'success', 'group_list' => [['_id' => 7, 'group_name' => 'Empty', 'total_contacts' => 0], ['_id' => 8, 'group_name' => '', 'total_contacts' => 3]]])]);

        $this->importer()->run($this->makeAdmin(), ['contacts' => true, 'templates' => false, 'senders' => false]);

        $this->assertSame(['Empty'], ContactGroup::withoutGlobalScopes()->pluck('name')->all(), 'a nameless group is skipped');
        Http::assertSentCount(1);
    }

    public function test_bms_templates_skip_blank_ones_and_do_not_duplicate_on_rerun(): void
    {
        config(['services.mnotify.api_key' => 'k']);
        Http::fake(['api.mnotify.com/api/template*' => Http::response(['status' => 'success', 'template_list' => [
            ['_id' => 1, 'title' => 'Hello', 'content' => 'Hi there'], ['_id' => 2, 'title' => '', 'content' => 'no title'], ['_id' => 3, 'title' => 'Empty', 'content' => ''],
        ]])]);
        $owner = $this->makeAdmin();

        $first = $this->importer()->run($owner, ['contacts' => false, 'templates' => true, 'senders' => false]);
        $second = $this->importer()->run($owner, ['contacts' => false, 'templates' => true, 'senders' => false]);

        $this->assertSame([1, 0], [$first['templates'], $second['templates']]);
        $this->assertSame(1, SmsTemplate::withoutGlobalScopes()->count());
    }

    public function test_bms_sender_lookup_adds_known_names_updates_existing_and_skips_unknown_ones(): void
    {
        config(['services.mnotify.api_key' => 'k']);
        $owner = $this->makeAdmin();
        $this->makeSender($owner, 'EXISTING', 'pending', false);
        Http::fake(['api.mnotify.com/api/senderid/status*' => function (Request $r) {
            return match ($r['sender_name']) {
                'GOOD' => Http::response(['status' => 'success', 'summary' => ['status' => 'approved']]),
                'EXISTING' => Http::response(['status' => 'success', 'summary' => ['status' => 'approved']]),
                'WAITING' => Http::response(['status' => 'success', 'summary' => ['status' => 'pending']]),
                default => Http::response(['status' => 'error', 'message' => 'sender id not found'], 404),
            };
        }]);
        $log = [];

        $stats = $this->importer()->run($owner, ['contacts' => false, 'templates' => false, 'senders' => true, 'extra_senders' => ['GOOD', 'EXISTING', 'WAITING', 'GHOST', 'WAY_TOO_LONG_NAME', '  ']], function ($l) use (&$log) {
            $log[] = $l;
        });

        $this->assertSame(2, $stats['senders'], 'GOOD and WAITING are new');
        $this->assertSame(['approved', 'approved', 'pending'], [SenderId::where('name', 'EXISTING')->value('status'), SenderId::where('name', 'GOOD')->value('status'), SenderId::where('name', 'WAITING')->value('status')]);
        $this->assertNull(SenderId::where('name', 'GHOST')->first());
        $this->assertStringContainsString('GHOST', implode(' ', $log));
        $this->assertTrue((bool) SenderId::where('user_id', $owner->id)->where('is_default', true)->exists(), 'an approved one becomes the default');
    }

    public function test_bms_history_maps_every_status_and_names_the_campaign(): void
    {
        config(['services.mnotify.api_key' => 'k']);
        $owner = $this->makeAdmin();
        $day = now()->subDay()->toDateTimeString();
        $row = fn ($id, $status) => ['_id' => $id, 'recipient' => '233241111111', 'message' => 'Notice', 'sender' => 'ACME', 'status' => $status, 'date_sent' => $day, 'campaign_id' => 'C-1'];
        Http::fake(['api.mnotify.com/api/report*' => Http::response(['status' => 'success', 'report' => [
            $row(1, 'DELIVERED'), $row(2, 'NOT_DELIVERED'), $row(3, 'REJECTED'), $row(4, 'EXPIRED'), $row(5, 'SUBMITTED'), $row(6, 'PENDING'), $row(7, 'UNDELIVERED'),
        ], 'pagination' => ['current_page' => 1, 'last_page' => 1]])]);

        $this->importer()->run($owner, ['contacts' => false, 'templates' => false, 'senders' => false, 'history_days' => 10]);

        $this->assertSame(['delivered', 'failed', 'failed', 'failed', 'submitted', 'submitted', 'failed'], Message::orderBy('external_id')->pluck('status')->all());
        $c = Campaign::withoutGlobalScopes()->first();
        $this->assertSame(['imported', 'ACME', 'completed', 7, 1, 4], [$c->origin, $c->sender_id, $c->status, $c->total_recipients, $c->delivered_count, $c->failed_count]);
        $this->assertStringStartsWith('Imported ', $c->name);
        $this->assertStringContainsString('ACME', $c->name);
        $this->assertSame(0, CreditTransaction::count());
        $this->assertSame([false], Message::distinct()->pluck('charged')->all());
    }

    public function test_bms_history_rows_with_the_same_id_are_imported_once_even_within_one_run(): void
    {
        config(['services.mnotify.api_key' => 'k']);
        $day = now()->subDay()->toDateTimeString();
        $same = ['_id' => 5, 'recipient' => '233241111111', 'message' => 'N', 'sender' => 'ACME', 'status' => 'DELIVERED', 'date_sent' => $day, 'campaign_id' => 'C-9'];
        Http::fake(['api.mnotify.com/api/report*' => Http::response(['status' => 'success', 'report' => [$same], 'pagination' => ['current_page' => 1, 'last_page' => 1]])]);
        $owner = $this->makeAdmin();

        $this->importer()->run($owner, ['contacts' => false, 'templates' => false, 'senders' => false, 'history_days' => 40]); // three 15-day windows return the same row
        $this->assertSame(1, Message::count());
        $this->assertSame(1, Campaign::withoutGlobalScopes()->count());
    }

    public function test_bms_import_stops_with_a_clear_message_when_groups_cannot_be_read(): void
    {
        config(['services.mnotify.api_key' => 'k']);
        Http::fake(['api.mnotify.com/*' => Http::response([], 500)]);
        $this->expectException(\RuntimeException::class);
        $this->expectExceptionMessage('Could not read the group list from mNotify');
        $this->importer()->run($this->makeAdmin(), ['contacts' => true]);
    }

    public function test_bms_import_reports_progress_through_the_log_callback(): void
    {
        config(['services.mnotify.api_key' => 'k']);
        Http::fake(['api.mnotify.com/api/group*' => Http::response(['status' => 'success', 'group_list' => []]), 'api.mnotify.com/api/template*' => Http::response(['status' => 'success', 'template_list' => []])]);
        $log = [];
        $this->importer()->run($this->makeAdmin(), ['contacts' => true, 'templates' => true, 'senders' => false], function ($l) use (&$log) {
            $log[] = $l;
        });
        $this->assertSame(['Found 0 groups on mNotify', 'Templates: 0 new of 0'], $log);
    }
}
