<?php

namespace Tests\Feature;

use App\Models\SenderId;
use App\Models\Setting;
use Illuminate\Foundation\Testing\RefreshDatabase;
use Illuminate\Http\Client\Request;
use Illuminate\Support\Facades\Cache;
use Illuminate\Support\Facades\Hash;
use Illuminate\Support\Facades\Http;
use Tests\Concerns\MakesData;
use Tests\TestCase;

class PhoneLoginAndResetTest extends TestCase
{
    use MakesData, RefreshDatabase;

    public function test_people_can_sign_in_with_their_phone_number_in_any_format(): void
    {
        $u = $this->makeUser('user', 0, ['phone' => '233244123456']);

        foreach (['0244123456', '+233 244 123 456', '233244123456', '244123456'] as $typed) {
            $this->post('/login', ['email' => $typed, 'password' => 'secret-pass-1'])->assertRedirect('/dashboard');
            $this->assertAuthenticatedAs($u);
            auth()->logout();
        }
        $this->post('/login', ['email' => '0244123456', 'password' => 'wrong'])->assertSessionHasErrors('email');
        $this->assertGuest();
    }

    public function test_a_phone_typed_the_way_it_was_registered_still_works(): void
    {
        $u = $this->makeUser('user', 0, ['phone' => '0244123456']);
        $this->post('/login', ['email' => '0244123456', 'password' => 'secret-pass-1'])->assertRedirect('/dashboard');
        $this->assertAuthenticatedAs($u);
    }

    public function test_a_code_texted_to_the_phone_resets_the_password(): void
    {
        Setting::put('sandbox_mode', '0');
        Setting::put('mnotify_api_key', 'k');
        $this->makeSender($this->makeAdmin(), 'PORTAL');
        $u = $this->makeUser('user', 0, ['phone' => '233244123456']);
        Http::fake(['*' => Http::response(['status' => 'success', 'code' => '2000'])]);

        $this->post('/forgot-password', ['login' => '0244123456'])->assertRedirect();
        $code = null;
        Http::assertSent(function (Request $r) use (&$code) {
            if (!str_contains($r->url(), 'sms/quick')) {
                return false;
            }
            preg_match('/code: (\d{6})/', $r['message'], $m);
            $code = $m[1] ?? null;

            return $r['recipient'] === ['233244123456'] && $r['sender'] === 'PORTAL' && $code;
        });

        $this->post('/reset-password', ['login' => '0244123456', 'code' => $code === '000000' ? '111111' : '000000', 'password' => 'brand-new-pass', 'password_confirmation' => 'brand-new-pass'])->assertSessionHasErrors('code');
        $this->post('/reset-password', ['login' => '0244123456', 'code' => $code, 'password' => 'brand-new-pass', 'password_confirmation' => 'brand-new-pass'])->assertRedirect('/login');
        $this->assertTrue(Hash::check('brand-new-pass', $u->fresh()->password));

        // a code works once
        $this->post('/reset-password', ['login' => '0244123456', 'code' => $code, 'password' => 'another-pass-1', 'password_confirmation' => 'another-pass-1'])->assertSessionHasErrors('code');
        $this->post('/login', ['email' => '0244123456', 'password' => 'brand-new-pass'])->assertRedirect('/dashboard');
    }

    public function test_the_code_locks_after_too_many_wrong_guesses(): void
    {
        $u = $this->makeUser('user', 0, ['phone' => '233244123456']);
        $this->post('/forgot-password', ['login' => $u->email]); // sandbox: code is shown on screen
        $code = session('sandbox_code');
        $this->assertMatchesRegularExpression('/^\d{6}$/', $code);

        $wrong = $code === '123456' ? '654321' : '123456';
        for ($i = 0; $i < 5; $i++) {
            $this->post('/reset-password', ['login' => $u->email, 'code' => $wrong, 'password' => 'brand-new-pass', 'password_confirmation' => 'brand-new-pass'])->assertSessionHasErrors('code');
        }
        $this->post('/reset-password', ['login' => $u->email, 'code' => $code, 'password' => 'brand-new-pass', 'password_confirmation' => 'brand-new-pass'])->assertSessionHasErrors('code');
        $this->assertTrue(Hash::check('secret-pass-1', $u->fresh()->password));
    }

    public function test_asking_for_a_code_does_not_reveal_whether_an_account_exists(): void
    {
        Http::fake();
        $known = $this->makeUser('user', 0, ['phone' => '233244123456']);

        $a = $this->post('/forgot-password', ['login' => '0244123456']);
        $b = $this->post('/forgot-password', ['login' => '0200000000']);

        $this->assertSame($a->headers->get('Location') !== null, $b->headers->get('Location') !== null);
        $this->assertSame(session('status'), 'If that account has a phone number, we have texted it a 6-digit code.');
        Http::assertNothingSent(); // sandbox
    }

    public function test_deactivated_accounts_and_accounts_without_a_phone_get_no_code(): void
    {
        $off = $this->makeUser('user', 0, ['phone' => '233244123456']);
        $off->forceFill(['is_active' => false])->save();
        $this->post('/forgot-password', ['login' => $off->email]);
        $this->assertNull(session('sandbox_code'));

        $none = $this->makeUser();
        $this->post('/forgot-password', ['login' => $none->email]);
        $this->assertNull(session('sandbox_code'));
        $this->assertFalse(Cache::has("pwreset.code.{$none->id}"));
    }

    public function test_login_shows_the_forgot_password_link(): void
    {
        $this->get('/login')->assertSee('Forgot password?')->assertSee('Email or phone number');
        $this->get('/forgot-password')->assertOk();
        $this->get('/reset-password')->assertOk();
    }
}
