<?php

namespace Tests\Feature;

use App\Models\Contact;
use App\Models\ContactGroup;
use App\Models\User;
use App\Services\PastechContactImporter;
use Illuminate\Foundation\Testing\RefreshDatabase;
use Tests\Concerns\MakesData;
use Tests\TestCase;

class PastechContactImportTest extends TestCase
{
    use MakesData, RefreshDatabase;

    private function customer(string $email = 'ama@x.test', string $phone = '233244408763', string $name = 'Ama'): User
    {
        return $this->makeUser('user', 0, ['name' => $name, 'email' => $email, 'phone' => $phone]);
    }

    private function account(array $contacts = [], array $groups = [], array $over = []): array
    {
        return $over + ['pastech_id' => '100', 'name' => 'Ama', 'email' => 'ama@x.test', 'phone' => '233244408763', 'groups' => $groups, 'contacts' => $contacts];
    }

    private function contact(string $name, string $phone, ?string $group = null, array $more = []): array
    {
        return $more + ['name' => $name, 'phone' => $phone, 'group' => $group];
    }

    private function import(array $account, bool $dry = false): array
    {
        return app(PastechContactImporter::class)->importAccount($account, $dry);
    }

    private function mine(User $u)
    {
        return Contact::withoutGlobalScopes()->where('user_id', $u->id);
    }

    // ── finding the right customer ──────────────────────────────────────────

    public function test_contacts_go_into_the_customer_with_the_same_email_and_phone(): void
    {
        $ama = $this->customer();
        $other = $this->customer('kofi@x.test', '233201234567', 'Kofi');

        $r = $this->import($this->account([$this->contact('Yaw', '0241111111')]));

        $this->assertTrue($r['matched']);
        $this->assertSame('ama@x.test', $r['user']);
        $this->assertSame(['233241111111'], $this->mine($ama)->pluck('phone')->all());
        $this->assertSame(0, $this->mine($other)->count());
    }

    public function test_the_phone_may_be_written_differently_on_the_two_sides(): void
    {
        $ama = $this->customer('ama@x.test', '0244408763');
        $this->assertTrue($this->import($this->account([$this->contact('Yaw', '0241111111')], [], ['phone' => '00233244408763']))['matched']);
        $this->assertSame(1, $this->mine($ama)->count());
    }

    public function test_an_account_whose_email_was_shared_goes_to_its_plus_address_customer(): void
    {
        $first = $this->customer('dan@gmail.com', '233240000001', 'First');
        $second = $this->customer('dan+233240000002@gmail.com', '233240000002', 'Second');

        $this->import($this->account([$this->contact('A', '0241111111')], [], ['email' => 'dan@gmail.com', 'phone' => '233240000001']));
        $this->import($this->account([$this->contact('B', '0242222222')], [], ['email' => 'DAN@gmail.com', 'phone' => '233240000002']));

        $this->assertSame(['233241111111'], $this->mine($first)->pluck('phone')->all());
        $this->assertSame(['233242222222'], $this->mine($second)->pluck('phone')->all());
    }

    public function test_an_account_that_cannot_be_matched_is_skipped_and_nothing_is_created(): void
    {
        $this->customer();
        foreach ([['email' => 'nobody@x.test'], ['phone' => '233200999999'], ['email' => '', 'phone' => ''], ['email' => 'ama@x.test', 'phone' => '']] as $i => $wrong) {
            $r = $this->import($this->account([$this->contact('Yaw', '0241111111', 'G')], ['G'], $wrong));
            $this->assertFalse($r['matched'], "case {$i}");
        }
        $this->assertSame(0, Contact::withoutGlobalScopes()->count());
        $this->assertSame(0, ContactGroup::withoutGlobalScopes()->count());
    }

    public function test_owners_are_never_a_match(): void
    {
        $this->makeAdmin(['email' => 'ama@x.test', 'phone' => '233244408763']);
        $this->assertFalse($this->import($this->account([$this->contact('Yaw', '0241111111')]))['matched']);
        $this->assertSame(0, Contact::withoutGlobalScopes()->count());
    }

    public function test_a_deactivated_customer_still_gets_their_contacts(): void
    {
        $ama = $this->customer();
        $ama->forceFill(['is_active' => false])->save();
        $this->assertSame(1, $this->import($this->account([$this->contact('Yaw', '0241111111')]))['created']);
    }

    // ── contacts ────────────────────────────────────────────────────────────

    public function test_contacts_keep_their_name_email_birthday_and_are_marked_as_from_pastech(): void
    {
        $ama = $this->customer();
        $this->import($this->account([$this->contact('Kofi Mensah', '0241111111', null, ['email' => 'Kofi@Shop.test', 'dob' => '1995-09-24'])]));

        $c = $this->mine($ama)->first();
        $this->assertSame(['Kofi Mensah', '233241111111', 'kofi@shop.test', '1995-09-24', 'pastech', $ama->id], [$c->name, $c->phone, $c->email, $c->custom2, $c->source, $c->user_id]);
    }

    public function test_phone_numbers_are_normalised_and_impossible_ones_skipped(): void
    {
        $ama = $this->customer();
        $r = $this->import($this->account([
            $this->contact('A', '0241111111'), $this->contact('B', '233242222222'), $this->contact('C', '243333333'), $this->contact('D', '+233 24 444 4444'),
            $this->contact('E', '00'), $this->contact('F', '123'), $this->contact('G', ''), $this->contact('H', 'n/a'),
        ]));

        $this->assertSame([8, 4, 4], [$r['contacts_listed'], $r['contacts'], $r['invalid']]);
        $this->assertEqualsCanonicalizing(['233241111111', '233242222222', '233243333333', '233244444444'], $this->mine($ama)->pluck('phone')->all());
    }

    public function test_html_wrapped_values_from_the_old_tables_are_cleaned(): void
    {
        $ama = $this->customer();
        $this->import($this->account([[
            'name' => "\n  <td class=\"ps-1\">Bernice &amp; Co</td> ", 'phone' => "\n <td class=\"ps-1\">0554478708</td> ", 'email' => '<td class="ps-1"></td>',
            'dob' => '<td class="ps-1">1995-09-24</td>', 'group' => '<td class="ps-1">AUGUST 2023</td>',
        ]], [['name' => '<a href="x">AUGUST 2023</a>']]));

        $c = $this->mine($ama)->first();
        $this->assertSame(['Bernice & Co', '233554478708', null, '1995-09-24'], [$c->name, $c->phone, $c->email, $c->custom2]);
        $this->assertSame(['AUGUST 2023'], ContactGroup::withoutGlobalScopes()->pluck('name')->all());
    }

    public function test_a_last_name_is_added_only_when_the_first_name_does_not_already_contain_it(): void
    {
        $ama = $this->customer();
        $this->import($this->account([
            $this->contact('Bernice Brefo', '0241111111', null, ['last_name' => 'Brefo']),
            $this->contact('Kofi', '0242222222', null, ['last_name' => 'Mensah']),
            $this->contact('Yaw', '0243333333', null, ['last_name' => '']),
        ]));
        $this->assertEquals(['233241111111' => 'Bernice Brefo', '233242222222' => 'Kofi Mensah', '233243333333' => 'Yaw'], $this->mine($ama)->pluck('name', 'phone')->all());
    }

    public function test_bad_emails_and_empty_birthdays_are_dropped_not_stored(): void
    {
        $ama = $this->customer();
        $this->import($this->account([
            $this->contact('A', '0241111111', null, ['email' => 'not an email', 'dob' => '0000-00-00']),
            $this->contact('B', '0242222222', null, ['email' => '', 'dob' => 'null']),
        ]));
        $this->assertSame([null, null, null, null], [$this->mine($ama)->where('phone', '233241111111')->value('email'), $this->mine($ama)->where('phone', '233241111111')->value('custom2'),
            $this->mine($ama)->where('phone', '233242222222')->value('email'), $this->mine($ama)->where('phone', '233242222222')->value('custom2')]);
    }

    // ── groups ──────────────────────────────────────────────────────────────

    public function test_groups_are_created_for_the_customer_including_empty_ones(): void
    {
        $ama = $this->customer();
        $r = $this->import($this->account([$this->contact('A', '0241111111', 'AUGUST 2023')], [['name' => 'AUGUST 2023'], ['name' => 'Empty one']]));

        $this->assertSame([2, 2], [$r['groups'], $r['new_groups']]);
        $this->assertEqualsCanonicalizing(['AUGUST 2023', 'Empty one'], ContactGroup::withoutGlobalScopes()->where('user_id', $ama->id)->pluck('name')->all());
        $this->assertSame('Imported from Pastech', ContactGroup::withoutGlobalScopes()->first()->description);
    }

    public function test_a_group_that_only_appears_on_a_contact_is_still_created(): void
    {
        $ama = $this->customer();
        $this->import($this->account([$this->contact('A', '0241111111', 'Only on contact')], []));
        $this->assertSame(['Only on contact'], ContactGroup::withoutGlobalScopes()->where('user_id', $ama->id)->pluck('name')->all());
    }

    public function test_a_number_in_several_groups_is_one_contact_that_keeps_every_group(): void
    {
        $ama = $this->customer();
        $r = $this->import($this->account([
            $this->contact('Kofi', '0241111111', 'AUGUST 2023'), $this->contact('Kofi', '0241111111', 'Feb 2026'), $this->contact('Kofi M', '241111111', 'Try'),
            $this->contact('Ama', '0242222222', 'Feb 2026'),
        ]));

        $this->assertSame([4, 2, 2], [$r['contacts_listed'], $r['contacts'], $r['merged']]);
        $kofi = $this->mine($ama)->where('phone', '233241111111')->first();
        $this->assertEqualsCanonicalizing(['AUGUST 2023', 'Feb 2026', 'Try'], $kofi->groups->pluck('name')->all());
        $this->assertSame('Kofi', $kofi->name, 'the first listing\'s name wins');
        $this->assertSame(['Feb 2026'], $this->mine($ama)->where('phone', '233242222222')->first()->groups->pluck('name')->all());
    }

    public function test_group_member_counts_match_after_the_import(): void
    {
        $ama = $this->customer();
        $this->import($this->account([$this->contact('A', '0241111111', 'G1'), $this->contact('B', '0242222222', 'G1'), $this->contact('C', '0243333333', 'G2')], [['name' => 'G1'], ['name' => 'G2']]));
        $this->assertSame(['G1' => 2, 'G2' => 1], ContactGroup::withoutGlobalScopes()->withCount('contacts')->where('user_id', $ama->id)->pluck('contacts_count', 'name')->all());
    }

    public function test_null_and_overlong_group_names_are_handled(): void
    {
        $ama = $this->customer();
        $this->import($this->account([$this->contact('A', '0241111111', 'null'), $this->contact('B', '0242222222', str_repeat('g', 150)), $this->contact('C', '0243333333', '  ')]));
        $this->assertSame([str_repeat('g', 100)], ContactGroup::withoutGlobalScopes()->where('user_id', $ama->id)->pluck('name')->all());
        $this->assertSame(3, $this->mine($ama)->count());
    }

    // ── repeats, existing data and privacy ──────────────────────────────────

    public function test_importing_twice_creates_nothing_new(): void
    {
        $ama = $this->customer();
        $acc = $this->account([$this->contact('A', '0241111111', 'G1'), $this->contact('A', '0241111111', 'G2'), $this->contact('B', '0242222222', 'G1')], [['name' => 'G1'], ['name' => 'G2']]);

        $first = $this->import($acc);
        $second = $this->import($acc);

        $this->assertSame([2, 0, 2, 2], [$first['created'], $second['created'], $second['updated'], $first['new_groups']]);
        $this->assertSame(0, $second['new_groups']);
        $this->assertSame(2, $this->mine($ama)->count());
        $this->assertSame(2, ContactGroup::withoutGlobalScopes()->count());
        $this->assertSame(3, \DB::table('contact_contact_group')->count());
    }

    public function test_existing_contacts_and_groups_are_reused_and_blank_fields_never_erase_anything(): void
    {
        $ama = $this->customer();
        $group = $this->makeGroup($ama, 'Team');
        $existing = $this->makeContact($ama, '233241111111', 'Original', ['email' => 'keep@x.test', 'custom1' => 'Accra']);

        $r = $this->import($this->account([$this->contact('', '0241111111', 'Team'), $this->contact('New', '0242222222', 'Team')], [['name' => 'Team']]));

        $this->assertSame([1, 1, 0], [$r['created'], $r['updated'], $r['new_groups']]);
        $existing->refresh();
        $this->assertSame(['Original', 'keep@x.test', 'Accra', 'manual'], [$existing->name, $existing->email, $existing->custom1, $existing->source]);
        $this->assertSame(1, ContactGroup::withoutGlobalScopes()->count());
        $this->assertSame(2, $group->contacts()->count());
    }

    public function test_two_customers_can_hold_the_same_phone_number_without_touching_each_other(): void
    {
        $ama = $this->customer();
        $kofi = $this->customer('kofi@x.test', '233201234567', 'Kofi');
        $this->makeContact($kofi, '233241111111', 'Kofis own');

        $this->import($this->account([$this->contact('Amas copy', '0241111111', 'G')]));

        $this->assertSame('Kofis own', $this->mine($kofi)->value('name'));
        $this->assertSame('Amas copy', $this->mine($ama)->value('name'));
        $this->assertSame(0, \DB::table('contact_contact_group')->whereIn('contact_id', $this->mine($kofi)->pluck('id'))->count());
    }

    public function test_the_same_person_listed_as_two_old_accounts_ends_up_with_one_merged_address_book(): void
    {
        $ama = $this->customer();
        $this->import($this->account([$this->contact('A', '0241111111', 'G1')], [], ['pastech_id' => '1']));
        $this->import($this->account([$this->contact('A', '0241111111', 'G2'), $this->contact('B', '0242222222', 'G2')], [], ['pastech_id' => '2']));

        $this->assertSame(2, $this->mine($ama)->count());
        $this->assertEqualsCanonicalizing(['G1', 'G2'], $this->mine($ama)->where('phone', '233241111111')->first()->groups->pluck('name')->all());
    }

    public function test_a_large_address_book_imports_completely(): void
    {
        $ama = $this->customer();
        $contacts = array_map(fn ($i) => $this->contact("P{$i}", '0' . (240000000 + $i), $i % 2 ? 'ODD' : 'EVEN'), range(1, 1200));

        $r = $this->import($this->account($contacts, [['name' => 'ODD'], ['name' => 'EVEN']]));

        $this->assertSame([1200, 1200, 0], [$r['created'], $this->mine($ama)->count(), $r['invalid']]);
        $counts = ContactGroup::withoutGlobalScopes()->withCount('contacts')->pluck('contacts_count', 'name')->all();
        ksort($counts);
        $this->assertSame(['EVEN' => 600, 'ODD' => 600], $counts);
    }

    // ── dry run and the command ─────────────────────────────────────────────

    public function test_a_dry_run_predicts_the_real_run_and_writes_nothing(): void
    {
        $ama = $this->customer();
        $this->makeContact($ama, '233241111111', 'Existing');
        $this->makeGroup($ama, 'Old');
        $acc = $this->account([$this->contact('A', '0241111111', 'Old'), $this->contact('B', '0242222222', 'New'), $this->contact('C', '0243333333', 'New')], [['name' => 'Old'], ['name' => 'New']]);

        $dry = $this->import($acc, true);
        $this->assertSame(1, $this->mine($ama)->count());
        $this->assertSame(1, ContactGroup::withoutGlobalScopes()->count());

        $real = $this->import($acc);
        foreach (['created', 'updated', 'new_groups', 'groups', 'contacts'] as $k) {
            $this->assertSame($real[$k], $dry[$k], $k);
        }
    }

    private function folderWith(array $accounts): string
    {
        $dir = sys_get_temp_dir() . '/pcimp_' . bin2hex(random_bytes(4));
        mkdir($dir);
        foreach ($accounts as $name => $data) {
            file_put_contents("{$dir}/{$name}.json", is_array($data) ? json_encode($data) : $data);
        }

        return $dir;
    }

    public function test_the_command_imports_a_folder_and_lists_accounts_it_could_not_match(): void
    {
        $ama = $this->customer();
        $dir = $this->folderWith([
            '100' => $this->account([$this->contact('A', '0241111111', 'G1')], [['name' => 'G1']]),
            '200' => $this->account([$this->contact('Z', '0249999999')], [], ['pastech_id' => '200', 'name' => 'Stranger', 'email' => 'nobody@x.test', 'phone' => '233200000000']),
            '300' => 'this is not json',
        ]);

        $this->artisan('contacts:import-pastech', ['path' => $dir])
            ->expectsOutputToContain('Import finished')
            ->expectsOutputToContain('Skipping unreadable file 300.json')
            ->expectsOutputToContain('Stranger (#200)')
            ->assertSuccessful();

        $this->assertSame(1, $this->mine($ama)->count());
        $this->assertSame(0, Contact::withoutGlobalScopes()->where('phone', '233249999999')->count());
    }

    public function test_the_command_dry_run_and_error_paths(): void
    {
        $ama = $this->customer();
        $dir = $this->folderWith(['100' => $this->account([$this->contact('A', '0241111111')])]);

        $this->artisan('contacts:import-pastech', ['path' => $dir, '--dry-run' => true])->expectsOutputToContain('Dry run')->assertSuccessful();
        $this->assertSame(0, $this->mine($ama)->count());

        $this->artisan('contacts:import-pastech', ['path' => $dir . '/100.json'])->assertSuccessful(); // a single file works too
        $this->assertSame(1, $this->mine($ama)->count());

        $this->artisan('contacts:import-pastech', ['path' => '/no/such/place'])->assertFailed();
        $this->artisan('contacts:import-pastech', ['path' => $this->folderWith([])])->assertFailed();
    }

    public function test_a_file_may_hold_a_list_of_accounts(): void
    {
        $ama = $this->customer();
        $kofi = $this->customer('kofi@x.test', '233201234567', 'Kofi');
        $dir = $this->folderWith(['chunk-001' => [
            $this->account([$this->contact('A', '0241111111', 'G1')], [['name' => 'G1']]),
            $this->account([$this->contact('B', '0242222222')], [], ['pastech_id' => '200', 'name' => 'Kofi', 'email' => 'kofi@x.test', 'phone' => '233201234567']),
        ]]);

        $this->artisan('contacts:import-pastech', ['path' => $dir])->assertSuccessful();

        $this->assertSame(['233241111111'], $this->mine($ama)->pluck('phone')->all());
        $this->assertSame(['233242222222'], $this->mine($kofi)->pluck('phone')->all());
    }
}
