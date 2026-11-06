<?php

namespace Tests\Feature;

use App\Models\Campaign;
use App\Models\Contact;
use App\Models\ContactGroup;
use App\Models\CreditTransaction;
use App\Models\Message;
use App\Models\Order;
use App\Models\SenderId;
use App\Models\SmsTemplate;
use App\Models\User;
use Illuminate\Foundation\Testing\RefreshDatabase;
use Illuminate\Support\Facades\Hash;
use Tests\Concerns\MakesData;
use Tests\TestCase;

/** The owner's Users screen: list, tabs, search, sort, export and the per-customer actions. */
class UserManagementTest extends TestCase
{
    use MakesData, RefreshDatabase;

    private User $admin;

    protected function setUp(): void
    {
        parent::setUp();
        $this->admin = $this->makeAdmin(['name' => 'The Owner']);
        $this->actingAs($this->admin);
    }

    private function names(string $qs = ''): array
    {
        return $this->get('/admin/users' . ($qs ? "?{$qs}" : ''))->assertOk()->viewData('users')->pluck('name')->all();
    }

    // ── list ────────────────────────────────────────────────────────────────

    public function test_tabs_show_all_active_and_deactivated_counts(): void
    {
        $this->makeUser();
        $this->makeUser();
        $off = $this->makeUser();
        $off->forceFill(['is_active' => false])->save();

        $r = $this->get('/admin/users')->assertSee('All Users')->assertSee('Deactivated');

        $this->assertSame(['all' => 4, 'active' => 3, 'deactivated' => 1], $r->viewData('counts'));
    }

    public function test_status_tabs_filter_the_list_and_inactive_is_an_alias_for_deactivated(): void
    {
        $this->makeUser('user', 0, ['name' => 'Alive']);
        $off = $this->makeUser('user', 0, ['name' => 'Gone']);
        $off->forceFill(['is_active' => false])->save();

        $this->assertEqualsCanonicalizing(['The Owner', 'Alive'], $this->names('status=active'));
        $this->assertSame(['Gone'], $this->names('status=deactivated'));
        $this->assertSame(['Gone'], $this->names('status=inactive'));
        $this->assertCount(3, $this->names());
    }

    public function test_search_works_together_with_a_status_tab(): void
    {
        $this->makeUser('user', 0, ['name' => 'Ama Alive', 'email' => 'a@x.test']);
        $off = $this->makeUser('user', 0, ['name' => 'Ama Gone', 'email' => 'g@x.test']);
        $off->forceFill(['is_active' => false])->save();

        $this->assertSame(['Ama Gone'], $this->names('q=Ama&status=deactivated'));
        $this->assertSame(['Ama Alive'], $this->names('q=Ama&status=active'));
    }

    public function test_the_page_size_can_be_chosen_from_the_allowed_values_only(): void
    {
        foreach (range(1, 30) as $i) {
            $this->makeUser();
        }
        $count = fn (string $n) => $this->get("/admin/users?per_page={$n}")->viewData('users')->count();

        $this->assertSame(25, $count('25'));
        $this->assertSame(31, $count('50'));
        $this->assertSame(10, $count('7'), 'an unlisted size falls back to 10');
        $this->assertSame(10, $count('99999'));
        $this->assertSame(10, $count('abc'));
    }

    public function test_columns_can_be_sorted_both_ways_and_unknown_columns_are_ignored(): void
    {
        $this->makeUser('user', 30, ['name' => 'Bravo', 'email' => 'b@x.test', 'phone' => '0202']);
        $this->makeUser('user', 10, ['name' => 'Alpha', 'email' => 'c@x.test', 'phone' => '0303']);
        $this->makeUser('user', 20, ['name' => 'Charlie', 'email' => 'a@x.test', 'phone' => '0101']);
        $customers = fn (string $qs) => array_values(array_diff($this->names($qs), ['The Owner']));

        $this->assertSame(['Alpha', 'Bravo', 'Charlie'], $customers('sort=name&dir=asc'));
        $this->assertSame(['Charlie', 'Bravo', 'Alpha'], $customers('sort=name&dir=desc'));
        $this->assertSame(['Alpha', 'Charlie', 'Bravo'], $customers('sort=credits&dir=asc'));
        $this->assertSame(['Bravo', 'Charlie', 'Alpha'], $customers('sort=credits&dir=desc'));
        $this->assertSame(['Charlie', 'Bravo', 'Alpha'], $customers('sort=email&dir=asc'));
        $this->assertSame(['Charlie', 'Bravo', 'Alpha'], $customers('sort=phone&dir=asc'));
        // not a real column: no SQL is built from it, the list just uses its default order
        $this->assertCount(4, $this->names('sort=password;drop+table+users&dir=desc'));
    }

    public function test_the_headers_link_to_the_opposite_direction(): void
    {
        $html = $this->get('/admin/users?sort=name&dir=asc')->getContent();
        $this->assertStringContainsString('sort=name&amp;dir=desc', $html);
        $this->assertStringContainsString('sort=credits&amp;dir=asc', $html);
    }

    public function test_every_row_has_the_action_menu_and_the_owner_row_is_view_only(): void
    {
        $c = $this->makeUser('user', 0, ['name' => 'Ama']);
        $html = $this->get('/admin/users')->getContent();

        foreach (['Enter Account', 'Top Up Account', 'Reset Password', 'Deactivate Account', 'Delete Account', 'View details'] as $item) {
            $this->assertStringContainsString($item, $html);
        }
        $this->assertSame(1, substr_count($html, 'Enter Account'), 'only the customer row, not the owner or yourself');
        $this->assertStringContainsString(route('admin.users.enter', $c), $html);
        $this->assertStringNotContainsString(route('admin.users.enter', $this->admin), $html);
    }

    public function test_a_deactivated_customer_is_offered_activate_and_cannot_be_entered(): void
    {
        $off = $this->makeUser();
        $off->forceFill(['is_active' => false])->save();
        $this->get('/admin/users')->assertSee('Activate Account');
    }

    // ── export ──────────────────────────────────────────────────────────────

    public function test_export_gives_a_csv_that_follows_the_filters_and_sort(): void
    {
        $this->makeUser('user', 5, ['name' => 'Ama, "A." Boateng', 'email' => 'ama@x.test', 'phone' => '0244000111']);
        $off = $this->makeUser('user', 9, ['name' => 'Gone User', 'email' => 'gone@x.test']);
        $off->forceFill(['is_active' => false])->save();

        $res = $this->get('/admin/users/export?status=deactivated');
        $rows = array_map('str_getcsv', array_filter(explode("\n", $res->streamedContent())));
        $this->assertSame(['name', 'email', 'phone', 'role', 'credits', 'status', 'joined'], $rows[0]);
        $this->assertCount(2, $rows);
        $this->assertSame(['Gone User', 'gone@x.test', '', 'user', '9', 'deactivated'], array_slice($rows[1], 0, 6));

        $all = array_map('str_getcsv', array_filter(explode("\n", $this->get('/admin/users/export?q=Boateng')->streamedContent())));
        $this->assertSame('Ama, "A." Boateng', $all[1][0], 'commas and quotes survive');
    }

    public function test_the_export_never_includes_passwords(): void
    {
        $this->makeUser();
        $csv = $this->get('/admin/users/export')->streamedContent();
        $this->assertStringNotContainsString('password', strtolower(explode("\n", $csv)[0]));
        $this->assertStringNotContainsString('$2y$', $csv);
    }

    // ── enter account ───────────────────────────────────────────────────────

    public function test_the_owner_can_enter_a_customers_account_and_sees_what_they_see(): void
    {
        $c = $this->makeUser('user', 42, ['name' => 'Ama Boateng']);
        $this->makeContact($c, '233241111111', 'Her contact');
        $this->makeSender($c, 'AMASHOP');

        $this->post("/admin/users/{$c->id}/enter")->assertRedirect('/dashboard');

        $this->assertAuthenticatedAs($c);
        $this->get('/dashboard')->assertOk()->assertSee('You are viewing as')->assertSee('Ama Boateng')->assertSee('Return to my account');
        $this->get('/contacts')->assertSee('Her contact');
        $this->get('/send')->assertSee('AMASHOP');
        $this->get('/credits')->assertSee('42');
    }

    public function test_while_inside_a_customer_account_owner_pages_are_closed(): void
    {
        $c = $this->makeUser();
        $this->post("/admin/users/{$c->id}/enter");
        $this->get('/admin/users')->assertForbidden();
        $this->get('/admin/settings')->assertForbidden();
        $this->post("/admin/users/{$this->admin->id}/enter")->assertForbidden();
    }

    public function test_actions_in_the_customer_account_belong_to_the_customer(): void
    {
        $c = $this->makeUser('user', 10);
        $this->makeSender($c);
        $this->post("/admin/users/{$c->id}/enter");

        $this->post('/send', ['sender_id' => 'ACME', 'numbers' => '0241111111', 'message' => 'Hi'])->assertSessionHasNoErrors();

        $this->assertSame($c->id, Campaign::withoutGlobalScopes()->first()->user_id);
        $this->assertSame(9, $c->fresh()->credits, 'the customer pays, as if they had sent it');
    }

    public function test_returning_restores_the_owner_and_lands_on_that_customers_page(): void
    {
        $c = $this->makeUser();
        $this->post("/admin/users/{$c->id}/enter");
        $this->assertTrue(session()->has('impersonator_id'));

        $this->post('/impersonate/leave')->assertRedirect(route('admin.users.show', $c));

        $this->assertAuthenticatedAs($this->admin);
        $this->assertFalse(session()->has('impersonator_id'));
        $this->get('/admin/users')->assertOk();
        $this->get('/dashboard')->assertDontSee('You are viewing as');
    }

    public function test_the_session_id_changes_on_entering_and_leaving(): void
    {
        $c = $this->makeUser();
        $before = session()->getId();
        $this->post("/admin/users/{$c->id}/enter");
        $inside = session()->getId();
        $this->post('/impersonate/leave');
        $this->assertNotSame($before, $inside);
        $this->assertNotSame($inside, session()->getId());
    }

    public function test_only_owners_can_enter_accounts(): void
    {
        $a = $this->makeUser();
        $b = $this->makeUser();
        $this->actingAs($a)->post("/admin/users/{$b->id}/enter")->assertForbidden();
        $this->assertAuthenticatedAs($a);
        auth()->logout();
        $this->post("/admin/users/{$b->id}/enter")->assertRedirect('/login');
    }

    public function test_the_return_button_cannot_be_used_to_become_an_owner(): void
    {
        $a = $this->makeUser();
        $this->actingAs($a);
        $this->post('/impersonate/leave')->assertForbidden();
        $this->assertAuthenticatedAs($a);

        // a forged session value pointing at a non-owner is refused and cleared
        $b = $this->makeUser();
        $this->withSession(['impersonator_id' => $b->id])->post('/impersonate/leave')->assertForbidden();
        $this->assertAuthenticatedAs($a);
        $this->assertFalse(session()->has('impersonator_id'));

        // ...and one pointing at nobody
        $this->withSession(['impersonator_id' => 999999])->post('/impersonate/leave')->assertForbidden();
    }

    public function test_the_return_is_refused_if_the_owner_was_deactivated_meanwhile(): void
    {
        $c = $this->makeUser();
        $this->post("/admin/users/{$c->id}/enter");
        $this->admin->forceFill(['is_active' => false])->save();
        $this->post('/impersonate/leave')->assertForbidden();
        $this->assertAuthenticatedAs($c);
    }

    public function test_owners_yourself_and_deactivated_accounts_cannot_be_entered(): void
    {
        $other = $this->makeAdmin();
        $this->post("/admin/users/{$other->id}/enter")->assertSessionHas('toast.type', 'error');
        $this->post("/admin/users/{$this->admin->id}/enter")->assertSessionHas('toast.type', 'error');

        $off = $this->makeUser();
        $off->forceFill(['is_active' => false])->save();
        $this->post("/admin/users/{$off->id}/enter")->assertSessionHas('toast.message', 'This account is deactivated. Reactivate it first.');

        $this->assertAuthenticatedAs($this->admin);
        $this->assertFalse(session()->has('impersonator_id'));
    }

    public function test_login_details_cannot_be_changed_while_inside_a_customer_account(): void
    {
        $c = $this->makeUser('user', 0, ['name' => 'Ama']);
        $this->post("/admin/users/{$c->id}/enter");

        $this->post('/profile', ['name' => 'Hacked', 'email' => 'owner-takeover@evil.test', 'current_password' => 'secret-pass-1', 'password' => 'new-password-1', 'password_confirmation' => 'new-password-1'])
            ->assertSessionHas('toast.type', 'error');

        $c->refresh();
        $this->assertSame('Ama', $c->name);
        $this->assertNotSame('owner-takeover@evil.test', $c->email);
        $this->assertTrue(Hash::check('secret-pass-1', $c->password));
    }

    public function test_signing_out_while_inside_ends_the_whole_session(): void
    {
        $c = $this->makeUser();
        $this->post("/admin/users/{$c->id}/enter");
        $this->post('/logout')->assertRedirect('/login');
        $this->assertGuest();
        $this->assertFalse(session()->has('impersonator_id'));
        $this->post('/impersonate/leave')->assertRedirect('/login');
    }

    public function test_the_banner_only_appears_while_inside_a_customer_account(): void
    {
        $this->get('/dashboard')->assertDontSee('You are viewing as')->assertDontSee('impersonation-bar');
        $this->post('/admin/users/' . $this->makeUser()->id . '/enter');
        $this->get('/contacts')->assertSee('impersonation-bar');
    }

    // ── top up ──────────────────────────────────────────────────────────────

    public function test_topping_up_records_how_the_money_arrived_and_who_did_it(): void
    {
        $c = $this->makeUser('user', 0);

        $this->post("/admin/users/{$c->id}/credits", ['credits' => 100, 'method' => 'cash', 'reason' => 'Paid GHS 5'])->assertSessionHasNoErrors();
        $this->post("/admin/users/{$c->id}/credits", ['credits' => 50, 'method' => 'momo'])->assertSessionHasNoErrors();

        $rows = CreditTransaction::orderBy('id')->get();
        $this->assertSame(['adjustment', 100, 'Cash: Paid GHS 5', $this->admin->id], [$rows[0]->type, $rows[0]->credits, $rows[0]->description, $rows[0]->created_by]);
        $this->assertSame(['adjustment', 50, 'Top-up (Mobile Money)'], [$rows[1]->type, $rows[1]->credits, $rows[1]->description]);
        $this->assertSame(150, $c->fresh()->credits);
    }

    public function test_bonus_and_refund_top_ups_use_their_own_ledger_types(): void
    {
        $c = $this->makeUser();
        $this->post("/admin/users/{$c->id}/credits", ['credits' => 10, 'method' => 'bonus']);
        $this->post("/admin/users/{$c->id}/credits", ['credits' => 5, 'method' => 'refund']);
        $this->assertSame(['bonus', 'refund'], CreditTransaction::orderBy('id')->pluck('type')->all());
    }

    public function test_a_top_up_needs_either_a_method_or_a_reason_and_a_known_method(): void
    {
        $c = $this->makeUser();
        $this->post("/admin/users/{$c->id}/credits", ['credits' => 10])->assertSessionHasErrors('reason');
        $this->post("/admin/users/{$c->id}/credits", ['credits' => 10, 'method' => 'barter'])->assertSessionHasErrors('method');
        $this->post("/admin/users/{$c->id}/credits", ['credits' => 10, 'reason' => 'just because'])->assertSessionHasNoErrors();
        $this->assertSame(10, $c->fresh()->credits);
    }

    // ── reset password ──────────────────────────────────────────────────────

    public function test_resetting_gives_a_new_password_shown_once_and_the_old_one_stops_working(): void
    {
        $c = $this->makeUser('user', 0, ['name' => 'Ama', 'email' => 'ama@x.test']);

        $res = $this->post("/admin/users/{$c->id}/reset-password")->assertRedirect();
        $temp = session('temp_password');

        $this->assertSame(['name' => 'Ama', 'email' => 'ama@x.test'], ['name' => $temp['name'], 'email' => $temp['email']]);
        $this->assertGreaterThanOrEqual(8, strlen($temp['password']));
        $this->assertTrue(Hash::check($temp['password'], $c->fresh()->password));
        $this->assertFalse(Hash::check('secret-pass-1', $c->fresh()->password));

        $this->get('/admin/users')->assertSee($temp['password']);
        $this->get('/admin/users')->assertDontSee($temp['password']); // gone on the next visit
    }

    public function test_the_customer_can_sign_in_with_the_new_password(): void
    {
        $c = $this->makeUser();
        $this->post("/admin/users/{$c->id}/reset-password");
        $temp = session('temp_password')['password'];
        auth()->logout();

        $this->post('/login', ['email' => $c->email, 'password' => 'secret-pass-1'])->assertSessionHasErrors('email');
        $this->post('/login', ['email' => $c->email, 'password' => $temp])->assertRedirect('/dashboard');
    }

    public function test_every_reset_makes_a_different_password_and_owners_cannot_be_reset_here(): void
    {
        $c = $this->makeUser();
        $this->post("/admin/users/{$c->id}/reset-password");
        $first = session('temp_password')['password'];
        $this->post("/admin/users/{$c->id}/reset-password");
        $this->assertNotSame($first, session('temp_password')['password']);

        $other = $this->makeAdmin();
        $before = $other->password;
        $this->post("/admin/users/{$other->id}/reset-password")->assertSessionHas('toast.type', 'error');
        $this->assertSame($before, $other->fresh()->password);
    }

    public function test_customers_cannot_reset_anyones_password(): void
    {
        $a = $this->makeUser();
        $b = $this->makeUser();
        $this->actingAs($a)->post("/admin/users/{$b->id}/reset-password")->assertForbidden();
        $this->assertTrue(Hash::check('secret-pass-1', $b->fresh()->password));
    }

    // ── deactivate ──────────────────────────────────────────────────────────

    public function test_deactivate_and_activate_from_the_menu(): void
    {
        $c = $this->makeUser();
        $this->post("/admin/users/{$c->id}/toggle");
        $this->assertFalse($c->fresh()->is_active);
        $this->post("/admin/users/{$c->id}/toggle");
        $this->assertTrue($c->fresh()->is_active);
    }

    public function test_deactivating_a_customer_you_are_inside_ends_their_access_at_once(): void
    {
        $c = $this->makeUser();
        $this->post("/admin/users/{$c->id}/enter");
        User::whereKey($c->id)->update(['is_active' => false]); // e.g. deactivated from another window
        auth()->forgetGuards(); // a real request re-reads the user from the database
        $this->get('/dashboard')->assertRedirect('/login');
    }

    // ── delete ──────────────────────────────────────────────────────────────

    private function populate(User $c): array
    {
        $contact = $this->makeContact($c, '233241111111');
        $group = $this->makeGroup($c, 'Team', [$contact]);
        SmsTemplate::withoutGlobalScopes()->create(['user_id' => $c->id, 'title' => 'T', 'body' => 'b']);
        $sender = $this->makeSender($c, 'SND' . $c->id);
        $campaign = $this->campaignFor($c);
        Message::create(['campaign_id' => $campaign->id, 'phone' => '233241111111', 'body' => 'x', 'parts' => 1, 'status' => 'delivered']);
        CreditTransaction::create(['user_id' => $c->id, 'type' => 'bonus', 'credits' => 5, 'balance_after' => 5]);
        Order::create(['order_ref' => 'BSMS-T' . $c->id, 'user_id' => $c->id, 'bundle_name' => 'S', 'credits' => 1, 'amount' => 1, 'status' => 'failed']);

        return compact('contact', 'group', 'campaign', 'sender');
    }

    public function test_deleting_needs_the_email_typed_exactly(): void
    {
        $c = $this->makeUser('user', 0, ['email' => 'ama@x.test']);
        $this->delete("/admin/users/{$c->id}", [])->assertSessionHasErrors('confirm_email');
        $this->delete("/admin/users/{$c->id}", ['confirm_email' => 'wrong@x.test'])->assertSessionHasErrors('confirm_email');
        $this->assertNotNull(User::find($c->id));

        $this->delete("/admin/users/{$c->id}", ['confirm_email' => ' AMA@x.test '])->assertRedirect('/admin/users'); // case and spaces don't matter
        $this->assertNull(User::find($c->id));
    }

    public function test_a_refused_delete_or_deduction_keeps_what_was_typed_so_the_dialog_can_reopen(): void
    {
        $c = $this->makeUser('user', 3, ['email' => 'ama@x.test']);
        $url = route('admin.users.destroy', $c);

        $this->delete($url, ['confirm_email' => 'nope', '_delete' => $url, 'who' => 'ama@x.test'])
            ->assertSessionHasErrors('confirm_email')->assertSessionHasInput('_delete', $url)->assertSessionHasInput('who', 'ama@x.test');

        $this->post("/admin/users/{$c->id}/credits", ['credits' => -50, 'method' => 'cash', '_topup' => 'x'])
            ->assertSessionHasErrors('credits')->assertSessionHasInput('_topup', 'x');
    }

    public function test_deleting_removes_the_customer_and_everything_they_own_and_nothing_else(): void
    {
        $gone = $this->makeUser('user', 0, ['email' => 'gone@x.test']);
        $stays = $this->makeUser('user', 0, ['email' => 'stays@x.test']);
        $this->populate($gone);
        $this->populate($stays);

        $this->delete("/admin/users/{$gone->id}", ['confirm_email' => 'gone@x.test'])->assertSessionHas('toast.type', 'success');

        $this->assertNull(User::find($gone->id));
        foreach ([Contact::class, ContactGroup::class, SmsTemplate::class, Campaign::class] as $model) {
            $this->assertSame(0, $model::withoutGlobalScopes()->where('user_id', $gone->id)->count(), $model);
            $this->assertSame(1, $model::withoutGlobalScopes()->where('user_id', $stays->id)->count(), "{$model} of the other customer is untouched");
        }
        $this->assertSame(0, SenderId::where('user_id', $gone->id)->count());
        $this->assertSame(1, SenderId::where('user_id', $stays->id)->count());
        $this->assertSame(0, CreditTransaction::where('user_id', $gone->id)->count());
        $this->assertSame(0, Order::where('user_id', $gone->id)->count());
        $this->assertSame(1, Message::count(), 'only the other customers message remains');
        $this->assertSame(1, \DB::table('contact_contact_group')->count());
    }

    public function test_a_sender_the_owner_shared_with_everyone_survives_and_moves_to_the_owner(): void
    {
        $c = $this->makeUser('user', 0, ['email' => 'c@x.test']);
        $shared = $this->makeSender($c, 'SHARED1', 'approved', true, true);

        $this->delete("/admin/users/{$c->id}", ['confirm_email' => 'c@x.test']);

        $this->assertSame([$this->admin->id, true, false], [$shared->fresh()->user_id, $shared->fresh()->is_shared, $shared->fresh()->is_default]);
    }

    public function test_a_customer_who_has_paid_cannot_be_deleted_but_one_with_only_test_or_failed_orders_can(): void
    {
        $paid = $this->makeUser('user', 0, ['email' => 'paid@x.test']);
        Order::create(['order_ref' => 'BSMS-PAID', 'user_id' => $paid->id, 'bundle_name' => 'S', 'credits' => 1, 'amount' => 5, 'status' => 'completed']);

        $this->delete("/admin/users/{$paid->id}", ['confirm_email' => 'paid@x.test'])->assertSessionHas('toast.type', 'error');
        $this->assertNotNull(User::find($paid->id));
        $this->assertSame(1, Order::where('user_id', $paid->id)->count());

        $tester = $this->makeUser('user', 0, ['email' => 'test@x.test']);
        Order::create(['order_ref' => 'BSMS-TEST', 'user_id' => $tester->id, 'bundle_name' => 'S', 'credits' => 1, 'amount' => 5, 'status' => 'completed', 'is_test' => true]);
        $this->delete("/admin/users/{$tester->id}", ['confirm_email' => 'test@x.test']);
        $this->assertNull(User::find($tester->id));
    }

    public function test_owners_and_yourself_can_never_be_deleted(): void
    {
        $other = $this->makeAdmin(['email' => 'boss2@x.test']);
        $this->delete("/admin/users/{$other->id}", ['confirm_email' => 'boss2@x.test'])->assertSessionHas('toast.type', 'error');
        $this->delete("/admin/users/{$this->admin->id}", ['confirm_email' => $this->admin->email])->assertSessionHas('toast.type', 'error');
        $this->assertNotNull(User::find($other->id));
        $this->assertNotNull(User::find($this->admin->id));
    }

    public function test_customers_cannot_delete_anyone(): void
    {
        $a = $this->makeUser();
        $b = $this->makeUser();
        $this->actingAs($a)->delete("/admin/users/{$b->id}", ['confirm_email' => $b->email])->assertForbidden();
        $this->assertNotNull(User::find($b->id));
    }

    public function test_a_deleted_customer_cannot_log_in_and_their_data_stays_private_to_others(): void
    {
        $c = $this->makeUser('user', 0, ['email' => 'gone@x.test']);
        $this->delete("/admin/users/{$c->id}", ['confirm_email' => 'gone@x.test']);
        auth()->logout();
        $this->post('/login', ['email' => 'gone@x.test', 'password' => 'secret-pass-1'])->assertSessionHasErrors('email');
    }

    // ── the show page still works ───────────────────────────────────────────

    public function test_a_customers_detail_page_has_a_way_into_their_account(): void
    {
        $c = $this->makeUser('user', 0, ['name' => 'Ama']);
        $this->get("/admin/users/{$c->id}")->assertOk()->assertSee('Enter account');
    }
}
