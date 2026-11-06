<?php

namespace Tests\Unit;

use App\Models\Bundle;
use App\Models\Campaign;
use App\Models\Contact;
use App\Models\ContactGroup;
use App\Models\Message;
use App\Models\Order;
use App\Models\SenderId;
use App\Models\Setting;
use App\Models\SmsTemplate;
use App\Models\User;
use App\Support\Phone;
use App\Support\Sms;
use Illuminate\Foundation\Testing\RefreshDatabase;
use Tests\Concerns\MakesData;
use Tests\TestCase;

class SupportAndModelsTest extends TestCase
{
    use MakesData, RefreshDatabase;

    // ── Phone ───────────────────────────────────────────────────────────────

    public function test_phone_normalize_handles_every_common_way_of_writing_a_number(): void
    {
        foreach (['0241234567', '241234567', '233241234567', '+233241234567', '00233241234567', ' 024-123 4567 ', '(024) 123.4567', '024 123 4567'] as $in) {
            $this->assertSame('233241234567', Phone::normalize($in), "input: {$in}");
        }
    }

    public function test_phone_normalize_rejects_what_cannot_be_a_number(): void
    {
        foreach ([null, '', '   ', 'abc', '12345', '0241234', '02412345678', '2332412345', '23324123456789', '0000000000', '1234567890123456'] as $in) {
            $this->assertNull(Phone::normalize($in), 'input: ' . var_export($in, true));
        }
    }

    public function test_phone_normalize_keeps_other_countries_in_full_international_form_only(): void
    {
        $this->assertSame('447911123456', Phone::normalize('+44 7911 123456'));
        $this->assertSame('254700000023', Phone::normalize('254700000023'));
        $this->assertNull(Phone::normalize('07911123456'), 'a local-looking number with the wrong length is not guessed at');
    }

    public function test_phone_local_and_pretty(): void
    {
        $this->assertSame('0241234567', Phone::local('233241234567'));
        $this->assertSame('+447911123456', Phone::local('447911123456'));
        $this->assertSame('', Phone::local(null));
        $this->assertSame('024 123 4567', Phone::pretty('233241234567'));
        $this->assertSame('+447911123456', Phone::pretty('447911123456'));
        $this->assertSame('', Phone::pretty(''));
    }

    // ── Sms ─────────────────────────────────────────────────────────────────

    public function test_sms_encoding_and_length_rules(): void
    {
        $this->assertTrue(Sms::isGsm('Hello, world! 123 @£$'));
        $this->assertTrue(Sms::isGsm("Line one\nLine two"));
        $this->assertFalse(Sms::isGsm('Smile 😀'));
        $this->assertFalse(Sms::isGsm('“curly quotes”'));
        $this->assertSame(5, Sms::length('Hello'));
        $this->assertSame(4, Sms::length('a{b'), 'a=1, {=2 (extension), b=1');
        $this->assertSame(0, Sms::parts(''));
    }

    public function test_sms_part_boundaries(): void
    {
        $this->assertSame(1, Sms::parts(str_repeat('a', 160)));
        $this->assertSame(2, Sms::parts(str_repeat('a', 161)));
        $this->assertSame(2, Sms::parts(str_repeat('a', 306)));
        $this->assertSame(3, Sms::parts(str_repeat('a', 307)));
        $this->assertSame(1, Sms::parts(str_repeat('😀', 70)));
        $this->assertSame(2, Sms::parts(str_repeat('😀', 71)));
        $this->assertSame(2, Sms::parts(str_repeat('😀', 134)));
        $this->assertSame(3, Sms::parts(str_repeat('😀', 135)));
        $this->assertSame(6, Sms::MAX_PARTS);
    }

    public function test_sms_render_fills_placeholders_ignoring_case_and_spacing(): void
    {
        $v = ['name' => 'Kofi', 'First Name' => 'Ko', 'balance' => 'GHS 5'];
        $this->assertSame('Hi Kofi, Ko owes GHS 5', Sms::render('Hi {name}, {first name} owes { BALANCE }', $v));
        $this->assertSame('Hi , bye', Sms::render('Hi {missing}, bye', $v), 'unknown placeholders vanish');
        $this->assertSame('No placeholders', Sms::render('No placeholders', $v));
        $this->assertSame('', Sms::render('{name}', ['name' => '']));
        $this->assertSame('a b', Sms::render('a  {x}  b', []), 'doubled spaces left by an empty placeholder are tidied');
        $this->assertSame('Kofi', Sms::render('  {name}  ', $v), 'trimmed');
    }

    // ── Setting ─────────────────────────────────────────────────────────────

    public function test_settings_store_read_default_and_overwrite(): void
    {
        $this->assertNull(Setting::get('nothing'));
        $this->assertSame('fallback', Setting::get('nothing', 'fallback'));

        Setting::put('k', 'v1');
        $this->assertSame('v1', Setting::get('k'));
        Setting::put('k', 'v2');
        $this->assertSame('v2', Setting::get('k'));
        $this->assertSame(1, Setting::count());
    }

    public function test_an_empty_or_null_setting_counts_as_not_set(): void
    {
        Setting::put('a', '');
        Setting::put('b', null);
        $this->assertSame('d', Setting::get('a', 'd'));
        $this->assertSame('d', Setting::get('b', 'd'));
        $this->assertSame('0', Setting::get('zero', '0'), 'the string "0" is a real value');
        Setting::put('zero', '0');
        $this->assertSame('0', Setting::get('zero', 'x'));
    }

    // ── User ────────────────────────────────────────────────────────────────

    public function test_new_users_default_to_an_active_zero_credit_customer(): void
    {
        $u = new User();
        $this->assertSame(['user', 0, true], [$u->role, $u->credits, $u->is_active]);
        $this->assertFalse($u->isAdmin());
        $this->assertTrue($this->makeAdmin()->isAdmin());
    }

    public function test_role_credits_and_active_flag_cannot_be_mass_assigned(): void
    {
        $u = User::create(['name' => 'X', 'email' => 'x@example.com', 'password' => 'secret-pass-1', 'role' => 'admin', 'credits' => 99, 'is_active' => false]);
        $u->refresh();
        $this->assertSame(['user', 0, true], [$u->role, $u->credits, $u->is_active]);
    }

    public function test_passwords_are_hashed_and_hidden_from_serialisation(): void
    {
        $u = $this->makeUser();
        $this->assertNotSame('secret-pass-1', $u->password);
        $this->assertArrayNotHasKey('password', $u->toArray());
        $this->assertArrayNotHasKey('remember_token', $u->toArray());
    }

    // ── Contact ─────────────────────────────────────────────────────────────

    public function test_contact_name_helpers(): void
    {
        $c = new Contact(['name' => 'Kofi Mensah Boateng', 'phone' => '233241234567', 'email' => 'k@x.com', 'custom1' => 'A', 'custom2' => 'B']);
        $this->assertSame('Kofi', $c->first_name);
        $this->assertSame('024 123 4567', $c->pretty_phone);
        $this->assertSame(['name' => 'Kofi Mensah Boateng', 'first_name' => 'Kofi', 'phone' => '024 123 4567', 'email' => 'k@x.com', 'custom1' => 'A', 'custom2' => 'B'], $c->placeholders());

        $this->assertSame('', (new Contact(['name' => null]))->first_name);
        $this->assertSame('Ama', (new Contact(['name' => '  Ama  ']))->first_name);
    }

    public function test_contact_search_scope_matches_name_email_and_phone_pieces(): void
    {
        $u = $this->makeUser();
        $this->makeContact($u, '233241234567', 'Kofi Mensah', ['email' => 'kofi@shop.test']);
        $this->makeContact($u, '233205550000', 'Ama');
        $q = fn (?string $t) => Contact::withoutGlobalScopes()->search($t)->orderBy('id')->pluck('name')->all();

        $this->assertSame(['Kofi Mensah', 'Ama'], $q(null));
        $this->assertSame(['Kofi Mensah', 'Ama'], $q(''));
        $this->assertSame(['Kofi Mensah'], $q('kofi'));
        $this->assertSame(['Kofi Mensah'], $q('SHOP.test'));
        $this->assertSame(['Kofi Mensah'], $q('234567'));
        $this->assertSame(['Ama'], $q('0205550000'));
        $this->assertSame([], $q('9999'));
    }

    // ── per-user privacy (BelongsToUser) ────────────────────────────────────

    public function test_signed_in_queries_are_limited_to_the_users_own_rows_and_new_rows_are_stamped(): void
    {
        $a = $this->makeUser();
        $b = $this->makeUser();
        $this->makeContact($b, '233249999999', 'Theirs');

        $this->actingAs($a);
        $mine = Contact::create(['phone' => '233241111111', 'name' => 'Mine']);
        ContactGroup::create(['name' => 'G']);
        SmsTemplate::create(['title' => 'T', 'body' => 'b']);

        $this->assertSame($a->id, $mine->user_id);
        $this->assertSame(['Mine'], Contact::pluck('name')->all());
        $this->assertSame(1, ContactGroup::count());
        $this->assertSame(1, SmsTemplate::count());
        $this->assertSame(2, Contact::withoutGlobalScopes()->count());
        $this->assertNull(Contact::find(Contact::withoutGlobalScopes()->where('name', 'Theirs')->value('id')));
    }

    public function test_without_a_signed_in_user_nothing_is_hidden_so_background_jobs_see_all_campaigns(): void
    {
        $this->campaignFor($this->makeUser(), ['name' => 'A']);
        $this->campaignFor($this->makeUser(), ['name' => 'B']);
        $this->assertSame(2, Campaign::count());
    }

    public function test_an_explicit_user_id_is_not_overwritten_by_the_signed_in_user(): void
    {
        $a = $this->makeUser();
        $b = $this->makeUser();
        $this->actingAs($a);
        $c = Contact::create(['phone' => '233241111111', 'user_id' => $b->id]);
        $this->assertSame($b->id, $c->user_id);
    }

    // ── Campaign counters ───────────────────────────────────────────────────

    public function test_refresh_counts_recalculates_everything_from_the_messages(): void
    {
        $c = $this->campaignFor($this->makeUser());
        foreach ([['submitted', 1], ['delivered', 2], ['delivered', 1], ['failed', 3], ['pending', 1]] as [$status, $parts]) {
            Message::create(['campaign_id' => $c->id, 'phone' => '233241111111', 'body' => 'x', 'parts' => $parts, 'status' => $status]);
        }

        $c->refreshCounts();
        $c->refresh();

        $this->assertSame(5, $c->total_recipients);
        $this->assertSame(3, $c->submitted_count, 'submitted + delivered');
        $this->assertSame(2, $c->delivered_count);
        $this->assertSame(1, $c->failed_count);
        $this->assertSame(5, $c->total_credits, 'failed messages used no credit: 1+2+1+1');
    }

    public function test_an_empty_campaign_counts_as_zero(): void
    {
        $c = $this->campaignFor($this->makeUser());
        $c->refreshCounts();
        $this->assertSame([0, 0, 0, 0, 0], [$c->total_recipients, $c->submitted_count, $c->delivered_count, $c->failed_count, $c->total_credits]);
    }

    // ── Sender IDs ──────────────────────────────────────────────────────────

    public function test_sender_scopes(): void
    {
        $a = $this->makeUser();
        $b = $this->makeUser();
        $this->makeSender($a, 'A_OK');
        $this->makeSender($a, 'A_WAIT', 'pending', false);
        $this->makeSender($b, 'B_OK', 'approved', false);
        $this->makeSender($b, 'B_SHARED', 'approved', false, true);

        $this->assertEqualsCanonicalizing(['A_OK', 'A_WAIT', 'B_SHARED'], SenderId::visibleTo($a)->pluck('name')->all());
        $this->assertEqualsCanonicalizing(['A_OK', 'B_OK', 'B_SHARED'], SenderId::approved()->pluck('name')->all());
    }

    public function test_ensure_default_keeps_a_good_default_and_repairs_a_bad_one(): void
    {
        $u = $this->makeUser();
        $a = $this->makeSender($u, 'AAA', 'approved', true);
        $b = $this->makeSender($u, 'BBB', 'approved', false);

        SenderId::ensureDefault($u->id);
        $this->assertTrue($a->fresh()->is_default, 'a valid default is left alone');

        $a->update(['status' => 'rejected']);
        SenderId::ensureDefault($u->id);
        $this->assertSame([false, true], [$a->fresh()->is_default, $b->fresh()->is_default]);

        $b->update(['status' => 'rejected']);
        SenderId::ensureDefault($u->id);
        $this->assertSame(0, SenderId::where('is_default', true)->count(), 'no approved sender, so no default');

        SenderId::ensureDefault(null); // must not blow up
        $this->assertTrue(true);
    }

    public function test_one_users_default_does_not_affect_another(): void
    {
        $a = $this->makeUser();
        $b = $this->makeUser();
        $sa = $this->makeSender($a, 'AAA');
        $sb = $this->makeSender($b, 'BBB', 'approved', false);
        SenderId::ensureDefault($b->id);
        $this->assertTrue($sb->fresh()->is_default);
        $this->assertTrue($sa->fresh()->is_default);
    }

    // ── Orders & bundles ────────────────────────────────────────────────────

    public function test_order_references_are_unique_prefixed_and_short_enough_for_speso(): void
    {
        $refs = array_map(fn () => Order::newRef(), range(1, 200));
        $this->assertCount(200, array_unique($refs));
        foreach ($refs as $r) {
            $this->assertMatchesRegularExpression('/^BSMS-[A-Z0-9]{12}$/', $r);
            $this->assertLessThanOrEqual(50, strlen($r));
        }
    }

    public function test_order_finality(): void
    {
        $this->assertTrue((new Order(['status' => 'completed']))->isFinal());
        $this->assertTrue((new Order(['status' => 'failed']))->isFinal());
        $this->assertFalse((new Order(['status' => 'processing']))->isFinal());
        $this->assertFalse((new Order(['status' => 'pending']))->isFinal());
    }

    public function test_bundle_rate_is_price_per_credit_and_safe_with_zero_credits(): void
    {
        $this->assertEqualsWithDelta(0.06, (new Bundle(['credits' => 200, 'price' => 12]))->rate, 0.00001);
        $this->assertSame(0.0, (float) (new Bundle(['credits' => 0, 'price' => 12]))->rate);
    }
}
