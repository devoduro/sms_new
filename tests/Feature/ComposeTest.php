<?php

namespace Tests\Feature;

use App\Models\Campaign;
use App\Models\Message;
use App\Models\User;
use Illuminate\Foundation\Testing\RefreshDatabase;
use Tests\Concerns\MakesData;
use Tests\TestCase;

class ComposeTest extends TestCase
{
    use MakesData, RefreshDatabase;

    private User $me;

    protected function setUp(): void
    {
        parent::setUp();
        $this->me = $this->makeUser('user', 100);
        $this->makeSender($this->me, 'ACME');
        $this->actingAs($this->me);
    }

    private function preview(array $data): array
    {
        return $this->postJson('/send/preview', $data)->assertOk()->json();
    }

    // ── the compose page ────────────────────────────────────────────────────

    public function test_compose_page_lists_my_groups_with_active_member_counts(): void
    {
        $a = $this->makeContact($this->me, '233241111111');
        $b = $this->makeContact($this->me, '233242222222', 'Out', ['is_opted_out' => true]);
        $this->makeGroup($this->me, 'Team', [$a, $b]);
        $this->makeGroup($this->makeUser(), 'Not mine');

        $r = $this->get('/send')->assertOk()->assertSee('Team')->assertDontSee('Not mine');
        $this->assertSame(1, $r->viewData('groups')->first()->contacts_count, 'opted-out members are not counted');
    }

    public function test_compose_page_offers_only_approved_own_or_shared_senders(): void
    {
        $this->makeSender($this->me, 'WAITING', 'pending', false);
        $this->makeSender($this->me, 'DECLINED', 'rejected', false);
        $other = $this->makeUser();
        $this->makeSender($other, 'THEIRS', 'approved', false);
        $this->makeSender($other, 'SHARED1', 'approved', false, true);

        $names = $this->get('/send')->viewData('senders')->pluck('name')->all();

        $this->assertEqualsCanonicalizing(['ACME', 'SHARED1'], $names);
    }

    public function test_compose_warns_when_there_is_no_approved_sender(): void
    {
        \App\Models\SenderId::query()->delete();
        $this->get('/send')->assertSee('You need an approved sender ID');
    }

    // ── live preview ────────────────────────────────────────────────────────

    public function test_preview_with_nothing_selected_is_empty(): void
    {
        $this->assertSame(['recipients' => 0, 'credits' => 0, 'invalid' => [], 'invalid_count' => 0, 'opted_out' => 0, 'duplicates' => 0, 'sample' => null], $this->preview([]));
    }

    public function test_preview_parses_numbers_separated_by_commas_semicolons_spaces_and_newlines(): void
    {
        $p = $this->preview(['message' => 'Hi', 'numbers' => "0241111111, 0242222222;0243333333\n0244444444   +233245555555"]);
        $this->assertSame(5, $p['recipients']);
    }

    public function test_preview_removes_duplicates_in_any_format_and_reports_invalid_numbers(): void
    {
        $p = $this->preview(['message' => 'Hi', 'numbers' => '0241111111 241111111 +233241111111 12345 abc 0242222222']);
        $this->assertSame(2, $p['recipients']);
        $this->assertSame(2, $p['duplicates']);
        $this->assertSame(['12345', 'abc'], $p['invalid']);
        $this->assertSame(2, $p['invalid_count']);
    }

    public function test_preview_lists_at_most_ten_invalid_numbers_but_counts_them_all(): void
    {
        $p = $this->preview(['message' => 'Hi', 'numbers' => implode(' ', array_map(fn ($i) => "bad{$i}", range(1, 15)))]);
        $this->assertCount(10, $p['invalid']);
        $this->assertSame(15, $p['invalid_count']);
    }

    public function test_preview_counts_group_members_once_even_when_numbers_overlap(): void
    {
        $a = $this->makeContact($this->me, '233241111111', 'Kofi');
        $g = $this->makeGroup($this->me, 'Team', [$a]);
        $p = $this->preview(['message' => 'Hi', 'group_ids' => [$g->id], 'numbers' => '0241111111, 0249999999']);
        $this->assertSame(2, $p['recipients']);
        $this->assertSame(1, $p['duplicates']);
    }

    public function test_preview_skips_opted_out_contacts_whether_chosen_by_group_or_by_number(): void
    {
        $in = $this->makeContact($this->me, '233241111111', 'In');
        $out = $this->makeContact($this->me, '233242222222', 'Out', ['is_opted_out' => true]);
        $g = $this->makeGroup($this->me, 'Team', [$in, $out]);

        $p = $this->preview(['message' => 'Hi', 'group_ids' => [$g->id], 'numbers' => '0242222222']);

        $this->assertSame(1, $p['recipients']);
        $this->assertSame(1, $p['opted_out'], 'the same opted-out person reached two ways is counted once');
    }

    public function test_preview_credits_follow_sms_parts(): void
    {
        $this->assertSame(2, $this->preview(['message' => str_repeat('a', 160), 'numbers' => '0241111111 0242222222'])['credits']);
        $this->assertSame(4, $this->preview(['message' => str_repeat('a', 161), 'numbers' => '0241111111 0242222222'])['credits']);
        $this->assertSame(4, $this->preview(['message' => str_repeat('é', 40) . '😀' . str_repeat('a', 40), 'numbers' => '0241111111 0242222222'])['credits'], 'an emoji makes it Unicode: 81 chars = 2 parts');
    }

    public function test_preview_personalises_the_sample_for_the_first_recipient(): void
    {
        $c = $this->makeContact($this->me, '233241111111', 'Kofi Mensah', ['custom1' => 'Accra']);
        $g = $this->makeGroup($this->me, 'Team', [$c]);

        $p = $this->preview(['message' => 'Dear {first_name} of {custom1}, ref {unknown}!', 'group_ids' => [$g->id]]);

        $this->assertSame('Dear Kofi of Accra, ref !', $p['sample']);
    }

    public function test_preview_ignores_other_peoples_groups(): void
    {
        $theirs = $this->makeGroup($this->makeUser(), 'Theirs', [$this->makeContact($this->makeUser(), '233249999999')]);
        $this->assertSame(0, $this->preview(['message' => 'Hi', 'group_ids' => [$theirs->id]])['recipients']);
    }

    // ── sending ─────────────────────────────────────────────────────────────

    public function test_a_message_is_required_and_cannot_be_longer_than_six_parts(): void
    {
        $base = ['sender_id' => 'ACME', 'numbers' => '0241111111'];
        $this->post('/send', $base)->assertSessionHasErrors('message');
        $this->post('/send', $base + ['message' => str_repeat('a', 919)])->assertSessionHasErrors('message'); // 7 parts
        $this->assertSame(0, Campaign::count());
        $this->post('/send', $base + ['message' => str_repeat('a', 918)])->assertSessionHasNoErrors(); // exactly 6
        $this->assertSame(94, $this->me->fresh()->credits, 'six parts cost six credits');
    }

    public function test_a_sender_is_required(): void
    {
        $this->post('/send', ['numbers' => '0241111111', 'message' => 'Hi'])->assertSessionHasErrors('sender_id');
        $this->post('/send', ['sender_id' => 'NOPE', 'numbers' => '0241111111', 'message' => 'Hi'])->assertSessionHasErrors('sender_id');
    }

    public function test_sending_needs_at_least_one_valid_recipient(): void
    {
        $base = ['sender_id' => 'ACME', 'message' => 'Hi'];
        $this->post('/send', $base)->assertSessionHasErrors('numbers');
        $this->post('/send', $base + ['numbers' => 'abc 123'])->assertSessionHasErrors('numbers');
        $this->assertSame(0, Campaign::count());
        $this->assertSame(100, $this->me->fresh()->credits);
    }

    public function test_recipients_whose_personalised_message_would_be_empty_are_not_sent_to(): void
    {
        $this->post('/send', ['sender_id' => 'ACME', 'numbers' => '0241111111', 'message' => '{name}'])->assertSessionHasErrors('numbers');
        $this->assertSame(0, Campaign::count());
    }

    public function test_sending_creates_one_message_per_distinct_recipient_with_status_and_sender(): void
    {
        $this->post('/send', ['sender_id' => 'ACME', 'numbers' => '0241111111 0242222222 0241111111', 'message' => 'Hello'])->assertRedirect();

        $c = Campaign::firstOrFail();
        $this->assertSame(['ACME', 'quick', 'completed', 2, 2, 0, 2, $this->me->id], [$c->sender_id, $c->type, $c->status, $c->total_recipients, $c->submitted_count, $c->failed_count, $c->total_credits, $c->user_id]);
        $this->assertEqualsCanonicalizing(['233241111111', '233242222222'], Message::pluck('phone')->all());
        $this->assertSame(98, $this->me->fresh()->credits);
    }

    public function test_the_campaign_gets_a_default_name_or_the_one_given(): void
    {
        $base = ['sender_id' => 'ACME', 'numbers' => '0241111111', 'message' => 'Hello'];
        $this->post('/send', $base);
        $this->post('/send', $base + ['name' => 'November promo']);
        $names = Campaign::orderBy('id')->pluck('name')->all();
        $this->assertStringStartsWith('Quick SMS ', $names[0]);
        $this->assertSame('November promo', $names[1]);
    }

    public function test_the_result_message_says_how_many_went_out_and_that_sandbox_sends_nothing(): void
    {
        $this->post('/send', ['sender_id' => 'ACME', 'numbers' => '0241111111 0242222222', 'message' => 'Hello'])
            ->assertSessionHas('toast.message', 'Sent to 2 of 2 recipient(s) (sandbox: nothing was actually sent). 2 credits used. Balance: ' . number_format(auth()->user()->fresh()->credits) . ' credits.');
    }

    public function test_scheduling_holds_the_campaign_takes_the_credits_and_validates_the_time(): void
    {
        $base = ['sender_id' => 'ACME', 'numbers' => '0241111111', 'message' => 'Later', 'schedule' => 1];

        $this->post('/send', $base)->assertSessionHasErrors('scheduled_at');
        $this->post('/send', $base + ['scheduled_at' => 'not a date'])->assertSessionHasErrors('scheduled_at');
        $this->post('/send', $base + ['scheduled_at' => now()->addSeconds(20)->format('Y-m-d\TH:i:s')])->assertSessionHasErrors('scheduled_at');

        $when = now()->addDays(2)->startOfMinute();
        $this->post('/send', $base + ['scheduled_at' => $when->format('Y-m-d\TH:i')])->assertSessionHasNoErrors();

        $c = Campaign::firstOrFail();
        $this->assertSame('scheduled', $c->status);
        $this->assertTrue($when->equalTo($c->scheduled_at));
        $this->assertSame(99, $this->me->fresh()->credits);
        $this->assertSame('pending', Message::first()->status);
    }

    public function test_the_schedule_time_is_ignored_when_the_box_is_not_ticked(): void
    {
        $this->post('/send', ['sender_id' => 'ACME', 'numbers' => '0241111111', 'message' => 'Now', 'scheduled_at' => now()->addDay()->format('Y-m-d\TH:i')]);
        $this->assertSame('completed', Campaign::first()->status);
    }

    public function test_groups_numbers_and_personalisation_work_together(): void
    {
        $k = $this->makeContact($this->me, '233241111111', 'Kofi Mensah');
        $g = $this->makeGroup($this->me, 'Team', [$k]);

        $this->post('/send', ['sender_id' => 'ACME', 'group_ids' => [$g->id], 'numbers' => '0242222222', 'message' => 'Hi {first_name}']);

        $this->assertSame(['233241111111' => 'Hi Kofi', '233242222222' => 'Hi'], Message::pluck('body', 'phone')->all());
        $this->assertSame($k->id, Message::where('phone', '233241111111')->value('contact_id'));
    }

    public function test_a_number_already_in_my_contacts_gets_that_contacts_details(): void
    {
        $this->makeContact($this->me, '233241111111', 'Ama Boateng');
        $this->post('/send', ['sender_id' => 'ACME', 'numbers' => '0241111111', 'message' => 'Hi {first_name}']);
        $this->assertSame('Hi Ama', Message::first()->body);
    }

    public function test_long_messages_cost_more_credits(): void
    {
        $this->post('/send', ['sender_id' => 'ACME', 'numbers' => '0241111111 0242222222', 'message' => str_repeat('a', 200)]);
        $this->assertSame(96, $this->me->fresh()->credits);
        $this->assertSame([2, 2], Message::pluck('parts')->all());
    }

    public function test_users_cannot_spend_more_credits_than_they_have(): void
    {
        $this->me->forceFill(['credits' => 1])->save();
        $this->post('/send', ['sender_id' => 'ACME', 'numbers' => '0241111111 0242222222', 'message' => 'Hi'])->assertSessionHasErrors('message');
        $this->assertSame(1, $this->me->fresh()->credits);
        $this->assertSame(0, Campaign::count());
    }
}
