<?php

namespace Tests\Feature;

use App\Models\Contact;
use App\Models\ContactGroup;
use App\Models\User;
use Illuminate\Foundation\Testing\RefreshDatabase;
use Illuminate\Http\UploadedFile;
use PhpOffice\PhpSpreadsheet\Spreadsheet;
use PhpOffice\PhpSpreadsheet\Writer\Xlsx;
use Tests\Concerns\MakesData;
use Tests\TestCase;

class ContactsTest extends TestCase
{
    use MakesData, RefreshDatabase;

    private User $me;

    protected function setUp(): void
    {
        parent::setUp();
        $this->me = $this->makeUser();
        $this->actingAs($this->me);
    }

    // ── listing & search ────────────────────────────────────────────────────

    public function test_the_list_shows_only_my_contacts_and_paginates(): void
    {
        $other = $this->makeUser();
        $this->makeContact($other, '233209999999', 'Stranger Danger');
        foreach (range(1, 30) as $i) {
            $this->makeContact($this->me, '23324' . str_pad((string) $i, 7, '0', STR_PAD_LEFT), "Person {$i}");
        }

        $r = $this->get('/contacts')->assertOk()->assertSee('30 contact(s)')->assertDontSee('Stranger Danger');
        $this->assertCount(25, $r->viewData('contacts'));
        $this->assertCount(5, $this->get('/contacts?page=2')->viewData('contacts'));
    }

    public function test_search_matches_name_email_and_phone_in_any_format(): void
    {
        $this->makeContact($this->me, '233241234567', 'Kofi Mensah', ['email' => 'kofi@shop.test']);
        $this->makeContact($this->me, '233205550000', 'Ama Boateng');

        $names = fn (string $q) => $this->get('/contacts?q=' . urlencode($q))->viewData('contacts')->pluck('name')->all();

        $this->assertSame(['Kofi Mensah'], $names('mensah'));
        $this->assertSame(['Kofi Mensah'], $names('kofi@shop'));
        $this->assertSame(['Kofi Mensah'], $names('0241234567'));
        $this->assertSame(['Kofi Mensah'], $names('241234567'));
        $this->assertSame(['Kofi Mensah'], $names('+233 24 123 4567'));
        $this->assertSame(['Ama Boateng'], $names('0205550000'));
        $this->assertSame([], $names('zzz'));
    }

    public function test_filters_by_group_and_by_opt_out_status(): void
    {
        $a = $this->makeContact($this->me, '233241111111', 'In group');
        $b = $this->makeContact($this->me, '233242222222', 'Opted out', ['is_opted_out' => true]);
        $g = $this->makeGroup($this->me, 'VIP', [$a]);

        $list = fn (string $qs) => $this->get("/contacts?{$qs}")->viewData('contacts')->pluck('name')->all();

        $this->assertSame(['In group'], $list("group={$g->id}"));
        $this->assertSame(['Opted out'], $list('status=opted_out'));
        $this->assertSame(['In group'], $list('status=active'));
        $this->assertEqualsCanonicalizing(['In group', 'Opted out'], $list(''));
    }

    // ── add / edit / delete ─────────────────────────────────────────────────

    public function test_adding_a_contact_normalises_the_phone_and_saves_groups_and_extras(): void
    {
        $g = $this->makeGroup($this->me);
        $this->post('/contacts', ['name' => 'Kofi', 'phone' => '+233 24 111 1111', 'email' => 'k@x.com', 'custom1' => 'Accra', 'custom2' => 'VIP', 'group_ids' => [$g->id]])->assertSessionHasNoErrors();

        $c = Contact::firstOrFail();
        $this->assertSame(['233241111111', 'Kofi', 'k@x.com', 'Accra', 'VIP', 'manual', false], [$c->phone, $c->name, $c->email, $c->custom1, $c->custom2, $c->source, $c->is_opted_out]);
        $this->assertSame($this->me->id, $c->user_id);
        $this->assertSame(['Team'], $c->groups->pluck('name')->all());
    }

    public function test_name_is_optional_but_a_valid_phone_is_required(): void
    {
        $this->post('/contacts', ['phone' => '0241111111'])->assertSessionHasNoErrors();
        $this->post('/contacts', ['name' => 'No phone'])->assertSessionHasErrors('phone');
        $this->post('/contacts', ['phone' => 'abc'])->assertSessionHasErrors('phone');
        $this->post('/contacts', ['phone' => '12345'])->assertSessionHasErrors('phone');
        $this->post('/contacts', ['phone' => '0241111112', 'email' => 'bad'])->assertSessionHasErrors('email');
        $this->assertSame(1, Contact::count());
    }

    public function test_the_same_number_cannot_be_added_twice_in_any_format(): void
    {
        $this->post('/contacts', ['phone' => '0241111111']);
        $this->post('/contacts', ['phone' => '233241111111'])->assertSessionHasErrors('phone');
        $this->post('/contacts', ['phone' => '+233 24 111 1111'])->assertSessionHasErrors('phone');
        $this->assertSame(1, Contact::count());
    }

    public function test_a_contact_cannot_be_put_into_someone_elses_group(): void
    {
        $theirs = $this->makeGroup($this->makeUser(), 'Theirs');
        $this->post('/contacts', ['phone' => '0241111111', 'group_ids' => [$theirs->id]])->assertSessionHasErrors('group_ids.0');
        $this->assertSame(0, Contact::count());
    }

    public function test_editing_a_contact_updates_fields_and_replaces_its_groups(): void
    {
        $c = $this->makeContact($this->me);
        $old = $this->makeGroup($this->me, 'Old', [$c]);
        $new = $this->makeGroup($this->me, 'New');

        $this->put("/contacts/{$c->id}", ['name' => 'Renamed', 'phone' => '0201112222', 'email' => 'r@x.com', 'group_ids' => [$new->id]])->assertSessionHasNoErrors();

        $c->refresh();
        $this->assertSame(['Renamed', '233201112222'], [$c->name, $c->phone]);
        $this->assertSame(['New'], $c->groups->pluck('name')->all());
    }

    public function test_editing_may_keep_its_own_number_but_not_take_anothers(): void
    {
        $a = $this->makeContact($this->me, '233241111111');
        $b = $this->makeContact($this->me, '233242222222');

        $this->put("/contacts/{$a->id}", ['phone' => '0241111111', 'name' => 'Same number'])->assertSessionHasNoErrors();
        $this->put("/contacts/{$a->id}", ['phone' => '0242222222'])->assertSessionHasErrors('phone');
        $this->put("/contacts/{$a->id}", ['phone' => 'nope'])->assertSessionHasErrors('phone');
        $this->assertSame('233241111111', $a->fresh()->phone);
    }

    public function test_deleting_a_contact_removes_it_and_its_group_links_but_not_the_group(): void
    {
        $c = $this->makeContact($this->me);
        $g = $this->makeGroup($this->me, 'Team', [$c]);

        $this->delete("/contacts/{$c->id}")->assertRedirect();

        $this->assertSame(0, Contact::count());
        $this->assertSame(0, \DB::table('contact_contact_group')->count());
        $this->assertNotNull(ContactGroup::find($g->id));
    }

    // ── bulk actions ────────────────────────────────────────────────────────

    public function test_bulk_actions_apply_to_the_selected_contacts_only(): void
    {
        $a = $this->makeContact($this->me, '233241111111', 'A');
        $b = $this->makeContact($this->me, '233242222222', 'B');
        $c = $this->makeContact($this->me, '233243333333', 'C');
        $g = $this->makeGroup($this->me, 'Team');

        $this->post('/contacts/bulk', ['ids' => [$a->id, $b->id], 'action' => 'add_group', 'group_id' => $g->id]);
        $this->assertSame(2, $g->contacts()->count());

        $this->post('/contacts/bulk', ['ids' => [$a->id], 'action' => 'remove_group', 'group_id' => $g->id]);
        $this->assertSame([$b->id], $g->contacts()->pluck('contacts.id')->all());

        $this->post('/contacts/bulk', ['ids' => [$a->id, $c->id], 'action' => 'opt_out']);
        $this->assertSame([true, false, true], [$a->fresh()->is_opted_out, $b->fresh()->is_opted_out, $c->fresh()->is_opted_out]);

        $this->post('/contacts/bulk', ['ids' => [$a->id], 'action' => 'opt_in']);
        $this->assertFalse($a->fresh()->is_opted_out);

        $this->post('/contacts/bulk', ['ids' => [$b->id, $c->id], 'action' => 'delete']);
        $this->assertSame([$a->id], Contact::pluck('id')->all());
    }

    public function test_bulk_actions_validate_their_input(): void
    {
        $a = $this->makeContact($this->me);
        $this->post('/contacts/bulk', ['action' => 'delete'])->assertSessionHasErrors('ids');
        $this->post('/contacts/bulk', ['ids' => [$a->id], 'action' => 'explode'])->assertSessionHasErrors('action');
        $this->post('/contacts/bulk', ['ids' => [$a->id], 'action' => 'add_group'])->assertSessionHasErrors('group_id');
        $this->post('/contacts/bulk', ['ids' => [$a->id], 'action' => 'add_group', 'group_id' => $this->makeGroup($this->makeUser(), 'X')->id])->assertSessionHasErrors('group_id');
        $this->assertSame(1, Contact::count());
    }

    public function test_bulk_actions_cannot_touch_other_peoples_contacts(): void
    {
        $theirs = $this->makeContact($this->makeUser(), '233249999999');
        $this->post('/contacts/bulk', ['ids' => [$theirs->id], 'action' => 'delete']);
        $this->post('/contacts/bulk', ['ids' => [$theirs->id], 'action' => 'opt_out']);

        $this->assertSame(1, Contact::withoutGlobalScopes()->count());
        $this->assertFalse(Contact::withoutGlobalScopes()->first()->is_opted_out);
    }

    // ── export ──────────────────────────────────────────────────────────────

    public function test_export_gives_a_csv_of_my_contacts_with_local_numbers_and_groups(): void
    {
        $a = $this->makeContact($this->me, '233241111111', 'Kofi, "KK" Mensah', ['email' => 'k@x.com', 'custom1' => 'Accra']);
        $this->makeGroup($this->me, 'VIP', [$a]);
        $this->makeGroup($this->me, 'Staff', [$a]);
        $this->makeContact($this->makeUser(), '233249999999', 'Not mine');

        $res = $this->get('/contacts/export');
        $rows = array_map('str_getcsv', array_filter(explode("\n", $res->streamedContent())));

        $res->assertHeader('content-type', 'text/csv; charset=UTF-8');
        $this->assertSame(['name', 'phone', 'email', 'custom1', 'custom2', 'groups', 'opted_out'], $rows[0]);
        $this->assertCount(2, $rows, 'header + my one contact');
        $this->assertSame(['Kofi, "KK" Mensah', '0241111111', 'k@x.com', 'Accra', ''], array_slice($rows[1], 0, 5));
        $this->assertEqualsCanonicalizing(['VIP', 'Staff'], array_map('trim', explode(';', $rows[1][5])));
        $this->assertSame('no', $rows[1][6]);
    }

    public function test_export_writes_foreign_numbers_in_international_form_not_as_garbage(): void
    {
        $this->makeContact($this->me, '447911123456', 'UK friend');
        $row = str_getcsv(explode("\n", $this->get('/contacts/export')->streamedContent())[1]);
        $this->assertSame('+447911123456', $row[1]);
    }

    public function test_export_respects_the_current_filters(): void
    {
        $this->makeContact($this->me, '233241111111', 'Keep');
        $this->makeContact($this->me, '233242222222', 'Skip');
        $csv = $this->get('/contacts/export?q=Keep')->streamedContent();
        $this->assertStringContainsString('Keep', $csv);
        $this->assertStringNotContainsString('Skip', $csv);
    }

    // ── import ──────────────────────────────────────────────────────────────

    public function test_import_page_and_sample_file(): void
    {
        $this->get('/contacts/import')->assertOk()->assertSee('Import contacts');
        $sample = $this->get('/contacts/import/sample');
        $sample->assertOk();
        $this->assertStringStartsWith('name,phone,email,group,custom1,custom2', $sample->getContent());
    }

    public function test_the_sample_file_imports_cleanly(): void
    {
        $csv = $this->get('/contacts/import/sample')->getContent();
        $this->post('/contacts/import', ['file' => UploadedFile::fake()->createWithContent('sample.csv', $csv)])->assertRedirect('/contacts');
        $this->assertSame(2, Contact::count());
        $this->assertSame(['Customers'], ContactGroup::pluck('name')->all());
    }

    public function test_import_adds_updates_skips_and_reports(): void
    {
        $this->makeContact($this->me, '233241111111', 'Old Name');
        $csv = "Name,Mobile Number,Email\nNew Name,0241111111,n@x.com\nFresh One,0202222222,\nBad,123,\n\n";

        $this->post('/contacts/import', ['file' => UploadedFile::fake()->createWithContent('c.csv', $csv)])
            ->assertSessionHas('toast.message', 'Import finished: 1 added, 1 updated, 1 skipped (invalid number).');

        $this->assertSame(2, Contact::count());
        $this->assertSame(['New Name', 'n@x.com'], [Contact::where('phone', '233241111111')->value('name'), Contact::where('phone', '233241111111')->value('email')]);
    }

    public function test_import_creates_groups_from_a_group_column_and_a_new_group_name(): void
    {
        $csv = "phone,group\n0241111111,Alpha;Beta\n0242222222,Alpha\n";
        $this->post('/contacts/import', ['file' => UploadedFile::fake()->createWithContent('c.csv', $csv), 'new_group' => 'Everyone']);

        $byName = ContactGroup::withCount('contacts')->get()->pluck('contacts_count', 'name')->all();
        ksort($byName);
        $this->assertSame(['Alpha' => 2, 'Beta' => 1, 'Everyone' => 2], $byName);
    }

    public function test_import_keeps_extra_columns_custom1_and_custom2(): void
    {
        $csv = "phone,custom1,custom2\n0241111111,Accra,Gold\n";
        $this->post('/contacts/import', ['file' => UploadedFile::fake()->createWithContent('c.csv', $csv)]);
        $this->assertSame(['Accra', 'Gold'], [Contact::first()->custom1, Contact::first()->custom2]);
    }

    public function test_import_reads_excel_files_even_when_excel_dropped_the_leading_zero(): void
    {
        $sheet = new Spreadsheet();
        $sheet->getActiveSheet()->fromArray([['Name', 'Phone'], ['Kofi', 241111111], ['Ama', '0202222222']]);
        $path = tempnam(sys_get_temp_dir(), 'xl') . '.xlsx';
        (new Xlsx($sheet))->save($path);

        $this->post('/contacts/import', ['file' => new UploadedFile($path, 'people.xlsx', null, null, true)])->assertSessionHasNoErrors();

        $this->assertEqualsCanonicalizing(['233241111111', '233202222222'], Contact::pluck('phone')->all());
    }

    public function test_import_rejects_files_with_no_phone_column_or_the_wrong_type(): void
    {
        $this->post('/contacts/import', ['file' => UploadedFile::fake()->createWithContent('c.csv', "name,city\nKofi,Accra\n")])->assertSessionHasErrors('file');
        $this->post('/contacts/import', ['file' => UploadedFile::fake()->create('doc.pdf', 10, 'application/pdf')])->assertSessionHasErrors('file');
        $this->post('/contacts/import', [])->assertSessionHasErrors('file');
        $this->assertSame(0, Contact::count());
    }

    public function test_import_cannot_use_someone_elses_group(): void
    {
        $theirs = $this->makeGroup($this->makeUser(), 'Theirs');
        $this->post('/contacts/import', ['file' => UploadedFile::fake()->createWithContent('c.csv', "phone\n0241111111\n"), 'group_ids' => [$theirs->id]])->assertSessionHasErrors('group_ids.0');
        $this->assertSame(0, Contact::count());
    }

    public function test_importing_the_same_numbers_as_another_user_does_not_collide(): void
    {
        $this->makeContact($this->makeUser(), '233241111111', 'Theirs');
        $this->post('/contacts/import', ['file' => UploadedFile::fake()->createWithContent('c.csv', "phone,name\n0241111111,Mine\n")]);
        $this->assertSame(['Mine'], Contact::pluck('name')->all());
        $this->assertSame('Theirs', Contact::withoutGlobalScopes()->where('user_id', '!=', $this->me->id)->value('name'));
    }
}
