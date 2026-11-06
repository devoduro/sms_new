<?php

namespace Tests\Feature;

use App\Models\Setting;
use App\Models\User;
use Illuminate\Foundation\Testing\RefreshDatabase;
use Illuminate\Support\Facades\Hash;
use Tests\Concerns\MakesData;
use Tests\TestCase;

class AuthAndProfileTest extends TestCase
{
    use MakesData, RefreshDatabase;

    private function valid(array $over = []): array
    {
        return $over + ['name' => 'Ama', 'email' => 'ama@example.com', 'phone' => '0244123456', 'password' => 'long-enough-1', 'password_confirmation' => 'long-enough-1'];
    }

    // ── sign-in ─────────────────────────────────────────────────────────────

    public function test_login_page_is_shown_to_guests_and_links_to_registration(): void
    {
        $this->get('/login')->assertOk()->assertSee('Sign in')->assertSee('Create an account');
    }

    public function test_login_page_hides_the_registration_link_when_sign_ups_are_closed(): void
    {
        Setting::put('registration_open', '0');
        $this->get('/login')->assertOk()->assertDontSee('Create an account');
    }

    public function test_the_root_url_sends_people_to_the_dashboard_or_login(): void
    {
        $this->get('/')->assertRedirect('/login'); // dashboard redirect then guest redirect
        $this->actingAs($this->makeUser())->get('/')->assertRedirect('/dashboard');
    }

    public function test_correct_credentials_log_in_and_lead_to_the_dashboard(): void
    {
        $u = $this->makeUser();
        $this->post('/login', ['email' => $u->email, 'password' => 'secret-pass-1'])->assertRedirect('/dashboard');
        $this->assertAuthenticatedAs($u);
    }

    public function test_the_page_a_guest_wanted_is_remembered_across_login(): void
    {
        $u = $this->makeUser();
        $this->get('/credits')->assertRedirect('/login');
        $this->post('/login', ['email' => $u->email, 'password' => 'secret-pass-1'])->assertRedirect('/credits');
    }

    public function test_wrong_password_unknown_email_and_missing_fields_are_rejected(): void
    {
        $u = $this->makeUser();

        $this->post('/login', ['email' => $u->email, 'password' => 'nope'])->assertSessionHasErrors('email');
        $this->post('/login', ['email' => 'nobody@example.com', 'password' => 'secret-pass-1'])->assertSessionHasErrors('email');
        $this->post('/login', ['email' => '', 'password' => ''])->assertSessionHasErrors(['email', 'password']);
        $this->post('/login', ['email' => 'not-an-email', 'password' => 'x'])->assertSessionHasErrors('email');
        $this->assertGuest();
    }

    public function test_login_does_not_reveal_whether_an_email_exists(): void
    {
        $u = $this->makeUser();
        $wrongPass = $this->post('/login', ['email' => $u->email, 'password' => 'nope'])->getSession()->get('errors')->first('email');
        $noUser = $this->post('/login', ['email' => 'nobody@example.com', 'password' => 'nope'])->getSession()->get('errors')->first('email');
        $this->assertSame($wrongPass, $noUser);
    }

    public function test_a_deactivated_account_gets_a_clear_message(): void
    {
        $u = $this->makeUser();
        $u->forceFill(['is_active' => false])->save();
        $this->post('/login', ['email' => $u->email, 'password' => 'secret-pass-1'])->assertSessionHasErrors(['email' => 'This account has been deactivated. Please contact support.']);
    }

    public function test_logging_in_is_rate_limited(): void
    {
        for ($i = 0; $i < 10; $i++) {
            $this->post('/login', ['email' => 'x@example.com', 'password' => 'bad']);
        }
        $this->post('/login', ['email' => 'x@example.com', 'password' => 'bad'])->assertStatus(429);
    }

    public function test_logout_ends_the_session(): void
    {
        $this->actingAs($this->makeUser())->post('/logout')->assertRedirect('/login');
        $this->assertGuest();
    }

    public function test_signed_in_users_are_kept_away_from_login_and_register(): void
    {
        $this->actingAs($this->makeUser());
        $this->get('/login')->assertRedirect('/dashboard');
        $this->get('/register')->assertRedirect('/dashboard');
    }

    public function test_every_app_page_needs_a_login(): void
    {
        foreach (['dashboard', 'send', 'file-sms', 'contacts', 'groups', 'templates', 'campaigns', 'reports', 'credits', 'sender-ids', 'profile', 'admin/users', 'admin/settings'] as $uri) {
            $this->get("/{$uri}")->assertRedirect('/login');
        }
        $this->post('/send', [])->assertRedirect('/login');
        $this->post('/credits/buy', [])->assertRedirect('/login');
    }

    // ── registration ────────────────────────────────────────────────────────

    public function test_register_page_shows_the_welcome_bonus_when_there_is_one(): void
    {
        $this->get('/register')->assertOk()->assertDontSee('welcome credits');
        Setting::put('signup_bonus', '25');
        $this->get('/register')->assertSee('Free 25 welcome credits');
    }

    public function test_registering_creates_the_account_hashes_the_password_and_signs_in(): void
    {
        $this->post('/register', $this->valid())->assertRedirect('/dashboard');

        $u = User::where('email', 'ama@example.com')->firstOrFail();
        $this->assertTrue(Hash::check('long-enough-1', $u->password));
        $this->assertNotSame('long-enough-1', $u->password);
        $this->assertSame('0244123456', $u->phone);
        $this->assertAuthenticatedAs($u);
    }

    public function test_registration_validates_every_field(): void
    {
        $this->makeUser('user', 0, ['email' => 'taken@example.com']);

        $this->post('/register', [])->assertSessionHasErrors(['name', 'email', 'password']);
        $this->post('/register', $this->valid(['email' => 'not-an-email']))->assertSessionHasErrors('email');
        $this->post('/register', $this->valid(['email' => 'taken@example.com']))->assertSessionHasErrors('email');
        $this->post('/register', $this->valid(['password' => 'short', 'password_confirmation' => 'short']))->assertSessionHasErrors('password');
        $this->post('/register', $this->valid(['password_confirmation' => 'different-1']))->assertSessionHasErrors('password');
        $this->post('/register', $this->valid(['name' => str_repeat('a', 300)]))->assertSessionHasErrors('name');
        $this->assertSame(1, User::count());
    }

    public function test_phone_is_optional_at_sign_up(): void
    {
        $this->post('/register', $this->valid(['phone' => '']))->assertSessionHasNoErrors();
        $this->assertNull(User::where('email', 'ama@example.com')->value('phone'));
    }

    public function test_nobody_can_grant_themselves_admin_or_credits_through_the_forms(): void
    {
        $this->post('/register', $this->valid(['role' => 'admin', 'credits' => 5000, 'is_active' => 0]));
        $u = User::where('email', 'ama@example.com')->first();
        $this->assertSame('user', $u->role);
        $this->assertSame(0, $u->credits);

        $this->actingAs($u)->post('/profile', ['name' => 'Ama', 'email' => 'ama@example.com', 'role' => 'admin', 'credits' => 999]);
        $this->assertSame(['user', 0], [$u->fresh()->role, $u->fresh()->credits]);
    }

    public function test_the_welcome_bonus_is_given_once_per_account(): void
    {
        Setting::put('signup_bonus', '10');
        $this->post('/register', $this->valid());
        $this->assertSame(10, User::where('email', 'ama@example.com')->value('credits'));
        $this->assertSame(1, \App\Models\CreditTransaction::where('type', 'bonus')->count());
    }

    public function test_registration_can_be_switched_off(): void
    {
        Setting::put('registration_open', '0');
        $this->get('/register')->assertNotFound();
        $this->post('/register', $this->valid())->assertNotFound();
        $this->assertSame(0, User::count());
    }

    public function test_registering_is_rate_limited(): void
    {
        for ($i = 0; $i < 10; $i++) {
            $this->post('/register', []);
        }
        $this->post('/register', [])->assertStatus(429);
    }

    // ── profile ─────────────────────────────────────────────────────────────

    public function test_profile_page_shows_the_current_details(): void
    {
        $u = $this->makeUser('user', 0, ['name' => 'Ama Boateng', 'phone' => '0244123456']);
        $this->actingAs($u)->get('/profile')->assertOk()->assertSee('Ama Boateng')->assertSee($u->email)->assertSee('0244123456');
    }

    public function test_profile_details_can_be_changed(): void
    {
        $u = $this->makeUser();
        $this->actingAs($u)->post('/profile', ['name' => 'New Name', 'email' => 'new@example.com', 'phone' => '0201234567'])->assertSessionHasNoErrors();

        $u->refresh();
        $this->assertSame(['New Name', 'new@example.com', '0201234567'], [$u->name, $u->email, $u->phone]);
        $this->assertTrue(Hash::check('secret-pass-1', $u->password), 'password untouched when not changing it');
    }

    public function test_profile_rejects_bad_or_duplicate_details(): void
    {
        $this->makeUser('user', 0, ['email' => 'taken@example.com']);
        $u = $this->makeUser();
        $this->actingAs($u);

        $this->post('/profile', ['name' => '', 'email' => $u->email])->assertSessionHasErrors('name');
        $this->post('/profile', ['name' => 'X', 'email' => 'bad'])->assertSessionHasErrors('email');
        $this->post('/profile', ['name' => 'X', 'email' => 'taken@example.com'])->assertSessionHasErrors('email');
        $this->post('/profile', ['name' => 'X', 'email' => $u->email])->assertSessionHasNoErrors(); // keeping your own email is fine
    }

    public function test_password_change_needs_the_current_password_and_a_matching_new_one(): void
    {
        $u = $this->makeUser();
        $this->actingAs($u);
        $base = ['name' => $u->name, 'email' => $u->email];

        $this->post('/profile', $base + ['password' => 'brand-new-pass', 'password_confirmation' => 'brand-new-pass'])->assertSessionHasErrors('current_password');
        $this->post('/profile', $base + ['current_password' => 'wrong', 'password' => 'brand-new-pass', 'password_confirmation' => 'brand-new-pass'])->assertSessionHasErrors('current_password');
        $this->post('/profile', $base + ['current_password' => 'secret-pass-1', 'password' => 'short', 'password_confirmation' => 'short'])->assertSessionHasErrors('password');
        $this->post('/profile', $base + ['current_password' => 'secret-pass-1', 'password' => 'brand-new-pass', 'password_confirmation' => 'nope'])->assertSessionHasErrors('password');
        $this->assertTrue(Hash::check('secret-pass-1', $u->fresh()->password));

        $this->post('/profile', $base + ['current_password' => 'secret-pass-1', 'password' => 'brand-new-pass', 'password_confirmation' => 'brand-new-pass'])->assertSessionHasNoErrors();
        $this->assertTrue(Hash::check('brand-new-pass', $u->fresh()->password));

        $this->post('/logout');
        $this->post('/login', ['email' => $u->email, 'password' => 'brand-new-pass'])->assertRedirect('/dashboard');
    }
}
