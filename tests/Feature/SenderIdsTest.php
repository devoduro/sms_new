<?php

namespace Tests\Feature;

use App\Models\SenderId;
use App\Models\User;
use Illuminate\Foundation\Testing\RefreshDatabase;
use Illuminate\Http\Client\Request;
use Illuminate\Support\Facades\Http;
use Tests\Concerns\MakesData;
use Tests\TestCase;

class SenderIdsTest extends TestCase
{
    use MakesData, RefreshDatabase;

    private User $me;

    protected function setUp(): void
    {
        parent::setUp();
        $this->me = $this->makeUser('user', 10);
        $this->actingAs($this->me);
    }

    // ── list ────────────────────────────────────────────────────────────────

    public function test_a_customer_sees_their_own_and_shared_sender_ids_only(): void
    {
        $other = $this->makeUser();
        $this->makeSender($this->me, 'MINE');
        $this->makeSender($other, 'THEIRS', 'approved', false);
        $this->makeSender($other, 'SHARED', 'approved', false, true);

        $names = $this->get('/sender-ids')->assertOk()->viewData('senders')->pluck('name')->all();

        $this->assertEqualsCanonicalizing(['MINE', 'SHARED'], $names);
    }

    public function test_the_owner_sees_everyones_sender_ids_with_who_owns_them(): void
    {
        $this->makeSender($this->me, 'CUSTOMER1');
        $admin = $this->makeAdmin();
        $this->makeSender($admin, 'OWNERS', 'approved', false);

        $this->actingAs($admin)->get('/sender-ids')->assertOk()->assertSee('CUSTOMER1')->assertSee('OWNERS')->assertSee($this->me->name);
    }

    public function test_each_status_has_a_readable_label(): void
    {
        foreach (['approved' => 'Approved', 'pending' => 'Pending', 'on_hold' => 'On hold', 'rejected' => 'Declined', 'not_found' => 'Not found at mNotify'] as $status => $label) {
            $this->assertSame($label, (new SenderId(['status' => $status]))->status_label);
        }
        $this->assertSame('ok', (new SenderId(['status' => 'approved']))->status_class);
        $this->assertSame('bad', (new SenderId(['status' => 'rejected']))->status_class);
    }

    // ── requesting one ──────────────────────────────────────────────────────

    public function test_a_valid_request_is_saved_as_pending_in_sandbox_and_says_it_was_simulated(): void
    {
        Http::fake();
        $this->post('/sender-ids', ['name' => 'MyBrand', 'purpose' => 'Offers'])->assertSessionHas('toast.type', 'warning');

        $s = SenderId::firstOrFail();
        $this->assertSame(['MyBrand', 'Offers', 'pending', $this->me->id, false], [$s->name, $s->purpose, $s->status, $s->user_id, $s->is_shared]);
        Http::assertNothingSent();
    }

    public function test_sender_id_names_are_validated(): void
    {
        $ok = ['purpose' => 'Offers'];
        $this->post('/sender-ids', $ok)->assertSessionHasErrors('name');
        $this->post('/sender-ids', $ok + ['name' => 'ab'])->assertSessionHasErrors('name');                 // too short
        $this->post('/sender-ids', $ok + ['name' => 'TwelveChars!'])->assertSessionHasErrors('name');       // too long / bad char
        $this->post('/sender-ids', $ok + ['name' => 'Has@Symbol'])->assertSessionHasErrors('name');
        $this->post('/sender-ids', ['name' => 'NoPurpose'])->assertSessionHasErrors('purpose');
        $this->assertSame(0, SenderId::count());

        $this->post('/sender-ids', $ok + ['name' => 'My Brand-1_'])->assertSessionHasNoErrors(); // spaces, dashes and underscores are fine
        $this->post('/sender-ids', $ok + ['name' => 'ELEVENCHARS'])->assertSessionHasNoErrors(); // exactly 11
        $this->assertSame(2, SenderId::count());
    }

    public function test_a_name_taken_by_anyone_cannot_be_requested_again(): void
    {
        $this->makeSender($this->makeUser(), 'TAKEN', 'approved', false);
        $this->post('/sender-ids', ['name' => 'TAKEN', 'purpose' => 'x'])->assertSessionHasErrors(['name' => 'That sender ID is already taken. Please choose another.']);
        $this->assertSame(1, SenderId::count());
    }

    public function test_a_customer_cannot_claim_an_already_registered_name_with_the_existing_flag(): void
    {
        Http::fake();
        $this->post('/sender-ids', ['name' => 'Pastech', 'existing' => 1])->assertSessionHasErrors('purpose'); // treated as a normal request
        $this->assertSame(0, SenderId::count());
    }

    public function test_a_live_request_registers_with_mnotify_and_picks_up_the_status(): void
    {
        $this->goLive();
        Http::fake([
            'api.mnotify.com/api/senderid/register*' => Http::response(['status' => 'success', 'code' => '2000', 'summary' => ['sender_name' => 'MyBrand', 'status' => 'Pending']]),
            'api.mnotify.com/api/senderid/status*' => Http::response(['status' => 'success', 'summary' => ['status' => 'Pending']]),
        ]);

        $this->post('/sender-ids', ['name' => 'MyBrand', 'purpose' => 'Offers'])->assertSessionHas('toast.type', 'success');

        Http::assertSent(fn (Request $r) => str_contains($r->url(), 'senderid/register') && $r['sender_name'] === 'MyBrand' && $r['purpose'] === 'Offers');
        $this->assertSame('pending', SenderId::first()->status);
        $this->assertNotNull(SenderId::first()->last_checked_at);
    }

    public function test_when_mnotify_refuses_the_request_nothing_is_saved_and_the_reason_is_shown(): void
    {
        $this->goLive();
        Http::fake(['api.mnotify.com/api/senderid/register*' => Http::response(['status' => 'error', 'error' => 'Sender ID already exist'], 400)]);

        $this->post('/sender-ids', ['name' => 'MyBrand', 'purpose' => 'Offers'])->assertSessionHasErrors('name');

        $this->assertSame(0, SenderId::count());
    }

    // ── status, default, delete ─────────────────────────────────────────────

    public function test_the_first_approved_sender_becomes_the_default_and_the_default_can_be_changed(): void
    {
        $a = $this->makeSender($this->me, 'AAA', 'pending', false);
        $b = $this->makeSender($this->me, 'BBB', 'approved', false);

        $this->post("/sender-ids/{$a->id}/refresh"); // sandbox, no key: simulated approval
        $this->assertSame('approved', $a->fresh()->status);
        $this->assertTrue($a->fresh()->is_default, 'ensureDefault gives the user a default once one exists');

        $this->post("/sender-ids/{$b->id}/default")->assertSessionHasNoErrors();
        $this->assertSame([false, true], [$a->fresh()->is_default, $b->fresh()->is_default]);
    }

    public function test_only_an_approved_sender_can_be_made_default(): void
    {
        $this->makeSender($this->me, 'GOOD');
        $p = $this->makeSender($this->me, 'WAIT', 'pending', false);
        $this->post("/sender-ids/{$p->id}/default")->assertSessionHas('toast.type', 'error');
        $this->assertFalse($p->fresh()->is_default);
    }

    public function test_deleting_the_default_hands_the_default_to_another_approved_sender(): void
    {
        $a = $this->makeSender($this->me, 'AAA');
        $b = $this->makeSender($this->me, 'BBB', 'approved', false);

        $this->delete("/sender-ids/{$a->id}")->assertRedirect();

        $this->assertSame(1, SenderId::count());
        $this->assertTrue($b->fresh()->is_default);
    }

    public function test_nobody_can_touch_another_users_sender_id(): void
    {
        $theirs = $this->makeSender($this->makeUser(), 'THEIRS', 'pending', false);
        $this->post("/sender-ids/{$theirs->id}/refresh")->assertNotFound();
        $this->post("/sender-ids/{$theirs->id}/default")->assertNotFound();
        $this->delete("/sender-ids/{$theirs->id}")->assertNotFound();
        $this->assertSame('pending', $theirs->fresh()->status);
    }

    public function test_the_owner_can_manage_any_sender_id(): void
    {
        $theirs = $this->makeSender($this->me, 'CUSTOMERS', 'approved', false);
        $this->actingAs($this->makeAdmin())->delete("/sender-ids/{$theirs->id}")->assertRedirect();
        $this->assertSame(0, SenderId::count());
    }

    public function test_verify_all_only_touches_the_users_own_sender_ids(): void
    {
        $mine = $this->makeSender($this->me, 'MINE', 'pending', false);
        $theirs = $this->makeSender($this->makeUser(), 'THEIRS', 'pending', false);

        $this->post('/sender-ids/refresh')->assertRedirect();

        $this->assertSame('approved', $mine->fresh()->status);
        $this->assertSame('pending', $theirs->fresh()->status);
    }

    // ── sharing (owner only) ────────────────────────────────────────────────

    public function test_customers_cannot_share_sender_ids(): void
    {
        $s = $this->makeSender($this->me);
        $this->post("/admin/sender-ids/{$s->id}/share")->assertForbidden();
        $this->assertFalse($s->fresh()->is_shared);
    }

    public function test_the_owner_can_share_an_approved_sender_and_customers_can_then_send_with_it(): void
    {
        $admin = $this->makeAdmin();
        $s = $this->makeSender($admin, 'PLATFORM', 'approved', false);

        $this->actingAs($this->me)->get('/send')->assertDontSee('PLATFORM');

        $this->actingAs($admin)->post("/admin/sender-ids/{$s->id}/share")->assertRedirect();
        $this->assertTrue($s->fresh()->is_shared);

        $this->actingAs($this->me)->post('/send', ['sender_id' => 'PLATFORM', 'numbers' => '0241111111', 'message' => 'Hi'])->assertSessionHasNoErrors();
        $this->assertSame(9, $this->me->fresh()->credits);

        $this->actingAs($admin)->post("/admin/sender-ids/{$s->id}/share");
        $this->assertFalse($s->fresh()->is_shared);
        $this->actingAs($this->me)->post('/send', ['sender_id' => 'PLATFORM', 'numbers' => '0241111111', 'message' => 'Hi'])->assertSessionHasErrors('sender_id');
    }

    public function test_only_approved_sender_ids_can_be_shared(): void
    {
        $admin = $this->makeAdmin();
        $p = $this->makeSender($admin, 'WAITING', 'pending', false);
        $this->actingAs($admin)->post("/admin/sender-ids/{$p->id}/share")->assertStatus(422);
        $this->assertFalse($p->fresh()->is_shared);
    }

    public function test_the_owner_adding_an_already_registered_name_checks_it_with_mnotify(): void
    {
        $this->goLive();
        $admin = $this->makeAdmin();
        Http::fake(['api.mnotify.com/api/senderid/status*' => Http::response(['status' => 'success', 'summary' => ['sender_name' => 'Pastech', 'status' => 'approved']])]);

        $this->actingAs($admin)->post('/sender-ids', ['name' => 'Pastech', 'existing' => 1])->assertSessionHasNoErrors();

        $s = SenderId::firstOrFail();
        $this->assertSame(['approved', true, $admin->id], [$s->status, $s->is_default, $s->user_id]);
    }
}
