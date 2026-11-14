<?php

namespace Tests\Feature;

use App\Models\CreditTransaction;
use App\Models\User;
use App\Services\UserImporter;
use Illuminate\Foundation\Testing\RefreshDatabase;
use Illuminate\Support\Facades\Hash;
use Tests\Concerns\MakesData;
use Tests\TestCase;

class UserImportTest extends TestCase
{
    use MakesData, RefreshDatabase;

    private function csv(array $rows, string $header = 'pastech_id,name,phone,email,sms_balance,sms_bonus,status'): string
    {
        $path = tempnam(sys_get_temp_dir(), 'ui') . '.csv';
        file_put_contents($path, $header . "\n" . implode("\n", $rows) . "\n");

        return $path;
    }

    private function importRows(array $rows, array $opts = []): array
    {
        return app(UserImporter::class)->import($this->csv($rows), $opts);
    }

    public function test_accounts_are_created_as_active_customers_with_their_details(): void
    {
        $r = $this->importRows(['1,Ama Boateng,233244408763,Ama@Shop.test,12,5,Active', '2,Kofi Mensah,0201234567,kofi@shop.test,0,0,Active']);

        $this->assertSame(['rows' => 2, 'created' => 2], ['rows' => $r['rows'], 'created' => $r['created']]);
        $u = User::where('email', 'ama@shop.test')->firstOrFail();
        $this->assertSame(['Ama Boateng', '233244408763', 'user', true, 0], [$u->name, $u->phone, $u->role, $u->is_active, $u->credits]);
        $this->assertSame('0201234567', User::where('email', 'kofi@shop.test')->value('phone'), 'a leading zero survives');
    }

    public function test_nobody_can_log_in_until_the_owner_gives_them_a_password(): void
    {
        $this->importRows(['1,Ama,233244408763,ama@shop.test,0,0,Active', '2,Kofi,233201234567,kofi@shop.test,0,0,Active']);
        $a = User::where('email', 'ama@shop.test')->first();
        $b = User::where('email', 'kofi@shop.test')->first();

        $this->assertNotSame($a->password, $b->password, 'each account gets its own random password');
        foreach (['', 'password', '12345678', 'ChangeMe123!', '233244408763', 'ama@shop.test'] as $guess) {
            $this->assertFalse(Hash::check($guess, $a->password), "guess: {$guess}");
        }
        $this->post('/login', ['email' => 'ama@shop.test', 'password' => 'password'])->assertSessionHasErrors('email');
    }

    public function test_the_owner_can_then_reset_a_password_and_the_customer_signs_in(): void
    {
        $this->importRows(['1,Ama,233244408763,ama@shop.test,0,0,Active']);
        $ama = User::where('email', 'ama@shop.test')->first();

        $this->actingAs($this->makeAdmin())->post("/admin/users/{$ama->id}/reset-password");
        $temp = session('temp_password')['password'];
        auth()->logout();

        $this->post('/login', ['email' => 'ama@shop.test', 'password' => $temp])->assertRedirect('/dashboard');
    }

    public function test_the_imported_accounts_appear_on_the_owners_users_page(): void
    {
        $this->importRows(['1,Ama Boateng,233244408763,ama@shop.test,0,0,Active', '2,Kofi Mensah,233201234567,kofi@shop.test,0,0,Active']);
        $this->actingAs($this->makeAdmin())->get('/admin/users?per_page=50')->assertOk()->assertSee('Ama Boateng')->assertSee('Kofi Mensah')->assertSee('233244408763');
    }

    public function test_anything_not_active_is_imported_deactivated(): void
    {
        $r = $this->importRows(['1,Ama,233244408763,ama@shop.test,0,0,Inactive', '2,Kofi,233201234567,kofi@shop.test,0,0,Deactivated', '3,Yaw,233201234568,yaw@shop.test,0,0,ACTIVE', '4,Esi,233201234569,esi@shop.test,0,0,']);

        $this->assertSame(3, $r['deactivated']);
        $this->assertSame([false, false, true, false], User::orderBy('id')->pluck('is_active')->all());
    }

    // ── shared emails ───────────────────────────────────────────────────────

    public function test_the_first_account_keeps_a_shared_email_and_the_others_get_a_plus_address(): void
    {
        $r = $this->importRows([
            '1,Daniel A,233240000001,dan@gmail.com,0,0,Active',
            '2,Daniel B,233240000002,DAN@gmail.com,0,0,Active',
            '3,Daniel C,00233240000003,dan@gmail.com,0,0,Active',
        ]);

        $this->assertSame(3, $r['created']);
        $this->assertEqualsCanonicalizing(['dan@gmail.com', 'dan+233240000002@gmail.com', 'dan+233240000003@gmail.com'], User::pluck('email')->all());
        $this->assertCount(2, $r['email_variants']);
        $this->assertSame('dan@gmail.com', $r['email_variants'][0]['original']);
        $this->assertSame('233240000001', User::where('email', 'dan@gmail.com')->value('phone'));
    }

    public function test_the_same_phone_and_email_listed_twice_is_one_account(): void
    {
        $r = $this->importRows(['1,Mark,233540459669,mark@x.test,0,5,Active', '2,Mark Yaw,233540459669,mark@x.test,0,5,Active', '3,Mark,0540459669,mark@x.test,0,5,Active']);

        $this->assertSame([1, 2], [$r['created'], $r['same_account_twice']]);
        $this->assertSame(1, User::count());
    }

    public function test_skip_mode_leaves_out_accounts_that_share_an_email(): void
    {
        $r = $this->importRows(['1,A,233240000001,s@x.test,0,0,Active', '2,B,233240000002,s@x.test,0,0,Active'], ['duplicate_emails' => 'skip']);
        $this->assertSame([1, 1, []], [$r['created'], $r['skipped_shared_email'], $r['email_variants']]);
    }

    public function test_a_shared_email_without_a_phone_cannot_be_varied_so_it_is_skipped(): void
    {
        $r = $this->importRows(['1,A,233240000001,s@x.test,0,0,Active', '2,B,,s@x.test,0,0,Active']);
        $this->assertSame([1, 1], [$r['created'], $r['skipped_shared_email']]);
    }

    public function test_an_email_already_used_by_an_existing_user_is_never_taken_over(): void
    {
        $owner = $this->makeAdmin(['email' => 'boss@x.test', 'phone' => '0244000000']);

        $r = $this->importRows(['1,Imposter,233240000001,BOSS@x.test,0,0,Active']);

        $this->assertSame('boss@x.test', $owner->fresh()->email);
        $this->assertSame('admin', $owner->fresh()->role);
        $this->assertSame(['boss+233240000001@x.test'], User::where('id', '!=', $owner->id)->pluck('email')->all());
        $this->assertSame('user', User::where('email', 'boss+233240000001@x.test')->value('role'));
    }

    // ── validation, re-runs, dry run ────────────────────────────────────────

    public function test_rows_without_a_name_or_with_a_bad_email_are_skipped(): void
    {
        $r = $this->importRows(['1,,233240000001,a@x.test,0,0,Active', '2,B,233240000002,not-an-email,0,0,Active', '3,C,233240000003,,0,0,Active', '4,D,233240000004,d@x.test,0,0,Active']);
        $this->assertSame([1, 3], [$r['created'], $r['invalid']]);
    }

    public function test_running_it_again_changes_nothing(): void
    {
        $rows = ['1,A,233240000001,s@x.test,0,0,Active', '2,B,233240000002,s@x.test,0,0,Active', '3,C,233240000003,c@x.test,0,0,Inactive'];
        $first = $this->importRows($rows);
        $second = $this->importRows($rows);

        $this->assertSame(3, $first['created']);
        $this->assertSame([0, 3], [$second['created'], $second['already_imported']]);
        $this->assertSame(3, User::count());
    }

    public function test_an_existing_customers_details_are_never_overwritten(): void
    {
        $u = $this->makeUser('user', 50, ['name' => 'Edited Name', 'email' => 'ama@x.test', 'phone' => '0244408763']);
        $this->importRows(['1,Original Name,233244408763,ama@x.test,999,0,Inactive']);

        $u->refresh();
        $this->assertSame(['Edited Name', 50, true], [$u->name, $u->credits, $u->is_active], 'without --with-balances nothing at all changes');
        $this->assertSame(1, User::count());
    }

    public function test_a_balance_is_added_on_top_of_what_the_account_already_has_but_the_profile_stays(): void
    {
        $u = $this->makeUser('user', 50, ['name' => 'Edited Name', 'email' => 'ama@x.test', 'phone' => '0244408763']);
        $this->importRows(['1,Original Name,233244408763,ama@x.test,999,1,Inactive'], ['with_balances' => true]);

        $u->refresh();
        $this->assertSame(['Edited Name', 1050, true], [$u->name, $u->credits, $u->is_active]);
    }

    public function test_a_dry_run_reports_but_writes_nothing(): void
    {
        $r = $this->importRows(['1,A,233240000001,a@x.test,100,0,Active', '2,B,233240000002,a@x.test,0,0,Inactive'], ['dry_run' => true, 'with_balances' => true]);

        $this->assertSame([2, 1, true], [$r['created'], $r['deactivated'], $r['dry_run']]);
        $this->assertSame(0, User::count());
        $this->assertSame(0, CreditTransaction::count());
    }

    public function test_a_failure_part_way_leaves_nothing_behind(): void
    {
        $path = $this->csv(['1,A,233240000001,a@x.test,10,0,Active']);
        $this->mock(\App\Services\Wallet::class)->shouldReceive('credit')->andThrow(new \RuntimeException('boom'));

        try {
            app(UserImporter::class)->import($path, ['with_balances' => true]);
            $this->fail('should have thrown');
        } catch (\RuntimeException $e) {
            $this->assertSame('boom', $e->getMessage());
            $this->assertSame(0, User::count(), 'the whole import is one transaction');
        }
    }

    // ── balances ────────────────────────────────────────────────────────────

    public function test_balances_are_not_turned_into_credits_unless_asked(): void
    {
        $r = $this->importRows(['1,A,233240000001,a@x.test,500,5,Active']);
        $this->assertSame(0, $r['credits_granted']);
        $this->assertSame(0, User::first()->credits);
        $this->assertSame(0, CreditTransaction::count());
    }

    public function test_with_balances_the_balance_plus_bonus_becomes_a_ledger_entry(): void
    {
        $r = $this->importRows(['1,A,233240000001,a@x.test,500,5,Active', '2,B,233240000002,b@x.test,0,0,Active', '3,C,233240000003,c@x.test,12.6,0,Active'], ['with_balances' => true]);

        $this->assertSame(505 + 13, $r['credits_granted']);
        $this->assertSame([505, 0, 13], [User::where('email', 'a@x.test')->value('credits'), User::where('email', 'b@x.test')->value('credits'), User::where('email', 'c@x.test')->value('credits')]);
        $this->assertSame(2, CreditTransaction::count(), 'an account with nothing to carry over gets no entry');
        $this->assertSame('Balance carried over from the old platform (SMS 500 + bonus 5)', CreditTransaction::first()->description);
        $this->assertSame(505, CreditTransaction::first()->balance_after);
        $this->assertSame(['carryover', 'carryover'], CreditTransaction::pluck('reference')->all());
    }

    public function test_accounts_imported_earlier_without_balances_get_them_when_imported_again_with_balances(): void
    {
        $rows = ['1,A,233240000001,a@x.test,500,5,Active', '2,B,233240000002,b@x.test,0,0,Active', '3,C,233240000003,c@x.test,12,0,Active'];
        $this->importRows($rows); // the first import, no balances
        $this->assertSame(0, (int) User::sum('credits'));

        $r = $this->importRows($rows, ['with_balances' => true]);

        $this->assertSame([0, 3, 2, 517], [$r['created'], $r['already_imported'], $r['accounts_credited'], $r['credits_granted']]);
        $this->assertSame([505, 0, 12], [User::where('email', 'a@x.test')->value('credits'), User::where('email', 'b@x.test')->value('credits'), User::where('email', 'c@x.test')->value('credits')]);
    }

    public function test_the_opening_balance_can_never_be_added_twice(): void
    {
        $rows = ['1,A,233240000001,a@x.test,500,5,Active'];
        $this->importRows($rows, ['with_balances' => true]);
        $again = $this->importRows($rows, ['with_balances' => true]);
        $third = $this->importRows($rows, ['with_balances' => true]);

        $this->assertSame([0, 0, 1], [$again['credits_granted'], $again['accounts_credited'], $again['already_carried_over']]);
        $this->assertSame(0, $third['credits_granted']);
        $this->assertSame(505, User::first()->credits);
        $this->assertSame(1, CreditTransaction::where('reference', 'carryover')->count());
    }

    public function test_a_changed_balance_in_a_later_file_does_not_top_the_account_up_again(): void
    {
        $this->importRows(['1,A,233240000001,a@x.test,100,0,Active'], ['with_balances' => true]);
        $this->importRows(['1,A,233240000001,a@x.test,9000,0,Active'], ['with_balances' => true]);
        $this->assertSame(100, User::first()->credits, 'it is a one-time opening balance, not a sync');
    }

    public function test_spending_credits_in_between_does_not_make_the_balance_come_back(): void
    {
        $this->importRows(['1,A,233240000001,a@x.test,100,0,Active'], ['with_balances' => true]);
        $u = User::first();
        app(\App\Services\Wallet::class)->debit($u, 100, 'send');
        $this->importRows(['1,A,233240000001,a@x.test,100,0,Active'], ['with_balances' => true]);
        $this->assertSame(0, $u->fresh()->credits);
    }

    public function test_the_balance_of_a_duplicate_listing_is_reported_but_not_added(): void
    {
        $r = $this->importRows(['1,Mark,233540459669,m@x.test,10,5,Active', '2,Mark Yaw,233540459669,m@x.test,700,0,Active'], ['with_balances' => true]);

        $this->assertSame([15, 700, 1], [$r['credits_granted'], $r['duplicate_balance_ignored'], $r['same_account_twice']]);
        $this->assertSame(15, User::first()->credits);
    }

    public function test_a_deactivated_account_keeps_its_balance_too(): void
    {
        $this->importRows(['1,Old,233240000001,o@x.test,391,0,Inactive'], ['with_balances' => true]);
        $u = User::first();
        $this->assertSame([false, 391], [$u->is_active, $u->credits]);
    }

    public function test_accounts_with_nothing_to_carry_over_get_no_ledger_entry_and_are_not_counted(): void
    {
        $r = $this->importRows(['1,A,233240000001,a@x.test,0,0,Active', '2,B,233240000002,b@x.test,,,Active'], ['with_balances' => true]);
        $this->assertSame([0, 0], [$r['accounts_credited'], CreditTransaction::count()]);
    }

    public function test_a_dry_run_over_existing_accounts_shows_what_would_be_credited_without_doing_it(): void
    {
        $rows = ['1,A,233240000001,a@x.test,500,5,Active', '2,B,233240000002,b@x.test,10,0,Active'];
        $this->importRows($rows);

        $r = $this->importRows($rows, ['with_balances' => true, 'dry_run' => true]);

        $this->assertSame([2, 515], [$r['accounts_credited'], $r['credits_granted']]);
        $this->assertSame(0, (int) User::sum('credits'));
        $this->assertSame(0, CreditTransaction::count());

        $this->importRows($rows, ['with_balances' => true]);
        $this->assertSame(515, (int) User::sum('credits'));
        $again = $this->importRows($rows, ['with_balances' => true, 'dry_run' => true]);
        $this->assertSame([0, 0, 2], [$again['accounts_credited'], $again['credits_granted'], $again['already_carried_over']], 'a dry run after the real one shows nothing left to do');
    }

    public function test_accounts_that_got_a_plus_address_are_credited_to_their_own_account(): void
    {
        $rows = ['1,A,233240000001,s@x.test,10,0,Active', '2,B,233240000002,s@x.test,20,0,Active'];
        $this->importRows($rows);
        $this->importRows($rows, ['with_balances' => true]);

        $this->assertSame(10, User::where('email', 's@x.test')->value('credits'));
        $this->assertSame(20, User::where('email', 's+233240000002@x.test')->value('credits'));
    }

    // ── file handling ───────────────────────────────────────────────────────

    public function test_names_with_commas_quotes_and_odd_spacing_are_read_correctly(): void
    {
        $this->importRows(['1,"Mensah, Kofi ""KK""",233240000001,a@x.test,0,0,Active', '2,  Spaced    Out  ,233240000002,b@x.test,0,0,Active']);
        $this->assertSame('Mensah, Kofi "KK"', User::where('email', 'a@x.test')->value('name'));
        $this->assertSame('Spaced Out', User::where('email', 'b@x.test')->value('name'));
    }

    public function test_a_byte_order_mark_and_blank_lines_are_tolerated(): void
    {
        $path = tempnam(sys_get_temp_dir(), 'ui') . '.csv';
        file_put_contents($path, "\xEF\xBB\xBFname,email,phone,status\nAma,ama@x.test,0244000000,Active\n\n,\n");
        $r = app(UserImporter::class)->import($path);
        $this->assertSame([1, 0], [$r['created'], $r['invalid']]);
    }

    public function test_only_the_name_and_email_columns_are_required(): void
    {
        $path = tempnam(sys_get_temp_dir(), 'ui') . '.csv';
        file_put_contents($path, "name,email\nAma,ama@x.test\n");
        $this->assertSame(1, app(UserImporter::class)->import($path)['created']);
        $this->assertNull(User::first()->phone);
        $this->assertTrue(User::first()->is_active, 'no status column means active');
    }

    public function test_a_file_with_the_wrong_columns_or_no_file_gives_a_clear_error(): void
    {
        $path = tempnam(sys_get_temp_dir(), 'ui') . '.csv';
        file_put_contents($path, "a,b\n1,2\n");
        $this->expectException(\InvalidArgumentException::class);
        $this->expectExceptionMessage('needs a "name" column');
        app(UserImporter::class)->import($path);
    }

    public function test_a_missing_file_is_reported(): void
    {
        $this->expectException(\InvalidArgumentException::class);
        $this->expectExceptionMessage('Cannot read');
        app(UserImporter::class)->import(sys_get_temp_dir() . '/definitely-not-here.csv');
    }

    // ── the command ─────────────────────────────────────────────────────────

    public function test_the_command_imports_and_prints_a_summary(): void
    {
        $path = $this->csv(['1,A,233240000001,s@x.test,0,0,Active', '2,B,233240000002,s@x.test,0,0,Inactive']);

        $this->artisan('users:import', ['file' => $path])
            ->expectsOutputToContain('Import finished')
            ->expectsOutputToContain('s@x.test -> s+233240000002@x.test')
            ->assertSuccessful();

        $this->assertSame(2, User::count());
    }

    public function test_the_command_dry_run_and_error_paths(): void
    {
        $path = $this->csv(['1,A,233240000001,a@x.test,0,0,Active']);
        $this->artisan('users:import', ['file' => $path, '--dry-run' => true])->expectsOutputToContain('Dry run')->assertSuccessful();
        $this->assertSame(0, User::count());

        $this->artisan('users:import', ['file' => '/no/such/file.csv'])->assertFailed();
    }

    public function test_the_command_reports_credited_accounts(): void
    {
        $path = $this->csv(['1,A,233240000001,a@x.test,40,2,Active']);
        $this->artisan('users:import', ['file' => $path, '--with-balances' => true])->expectsOutputToContain('to this many accounts')->assertSuccessful();
        $this->artisan('users:import', ['file' => $path, '--with-balances' => true])->expectsOutputToContain('already had their opening balance')->assertSuccessful();
        $this->assertSame(42, User::first()->credits);
    }

    public function test_the_command_balance_flag_is_passed_through(): void
    {
        $path = $this->csv(['1,A,233240000001,a@x.test,40,2,Active']);
        $this->artisan('users:import', ['file' => $path, '--with-balances' => true])->assertSuccessful();
        $this->assertSame(42, User::first()->credits);
    }

    public function test_a_person_listed_twice_is_credited_once_when_their_account_already_exists(): void
    {
        $rows = ['1,Mark,233540459669,m@x.test,10,5,Active', '2,Mark Yaw,233540459669,m@x.test,0,5,Active', '3,Ama,233240000001,a@x.test,7,0,Active'];
        $this->importRows($rows); // accounts exist, no balances yet

        $dry = $this->importRows($rows, ['with_balances' => true, 'dry_run' => true]);
        $real = $this->importRows($rows, ['with_balances' => true]);

        $this->assertSame([22, 2, 5, 1], [$real['credits_granted'], $real['accounts_credited'], $real['duplicate_balance_ignored'], $real['same_account_twice']]);
        $this->assertSame([$real['credits_granted'], $real['accounts_credited']], [$dry['credits_granted'], $dry['accounts_credited']], 'the dry run predicts the real run exactly');
        $this->assertSame(15, User::where('email', 'm@x.test')->value('credits'));
    }
}
