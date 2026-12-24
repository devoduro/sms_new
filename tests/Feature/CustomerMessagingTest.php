<?php

namespace Tests\Feature;

use App\Models\Campaign;
use App\Models\Message;
use App\Models\SmsTemplate;
use App\Models\User;
use App\Support\Sms;
use App\Support\SmsLibrary;
use Illuminate\Foundation\Testing\RefreshDatabase;
use Tests\Concerns\MakesData;
use Tests\TestCase;

/** The owner texting portal customers, and the ready-made message library. */
class CustomerMessagingTest extends TestCase
{
    use MakesData, RefreshDatabase;

    private User $owner;
    private User $ama;
    private User $kofi;

    protected function setUp(): void
    {
        parent::setUp();
        $this->owner = $this->makeAdmin(['phone' => '0200000000']);
        $this->makeSender($this->owner, 'ACME');
        $this->ama = $this->makeUser('user', 1500, ['name' => 'Ama Owusu', 'phone' => '0241111111']);
        $this->kofi = $this->makeUser('user', 0, ['name' => 'Kofi Boat', 'phone' => '233242222222']);
        $this->makeUser('user', 5, ['name' => 'Gone', 'phone' => '0243333333'])->forceFill(['is_active' => false])->save();
        $this->actingAs($this->owner);
    }

    private function reached(array $data): int
    {
        return $this->postJson('/send/preview', $data + ['message' => 'Hi'])->assertOk()->json('recipients');
    }

    public function test_each_audience_reaches_the_right_active_customers_only(): void
    {
        $this->campaignFor($this->ama);

        $this->assertSame(2, $this->reached(['customers' => 'all']), 'not the owner, not deactivated accounts');
        $this->assertSame(1, $this->reached(['customers' => 'credits']));
        $this->assertSame(1, $this->reached(['customers' => 'no_credits']));
        $this->assertSame(1, $this->reached(['customers' => 'quiet']), 'Ama sent something recently');
        $this->assertSame(1, $this->reached(['customer_ids' => [$this->kofi->id, $this->owner->id]]));
        $this->assertSame(0, $this->reached([]));
    }

    public function test_sending_to_customers_personalises_each_message_and_costs_them_nothing(): void
    {
        $this->post('/send', ['message' => 'Hi {first_name}, {credits} credits left', 'sender_id' => 'ACME', 'customers' => 'all'])->assertSessionHasNoErrors();

        $this->assertSame(['233241111111' => 'Hi Ama, 1,500 credits left', '233242222222' => 'Hi Kofi, 0 credits left'], Message::orderBy('phone')->pluck('body', 'phone')->all());
        $this->assertStringStartsWith('Customer SMS', Campaign::first()->name);
        $this->assertSame([1500, 0], [$this->ama->fresh()->credits, $this->kofi->fresh()->credits]);
    }

    public function test_a_person_reached_twice_gets_one_message_and_opt_outs_are_respected(): void
    {
        $g = $this->makeGroup($this->owner, 'G', [$this->makeContact($this->owner, '233241111111')]);
        $this->makeContact($this->owner, '233242222222', 'Kofi', ['is_opted_out' => true]);

        $r = $this->postJson('/send/preview', ['message' => 'Hi', 'customers' => 'all', 'group_ids' => [$g->id], 'numbers' => '0241111111'])->json();

        $this->assertSame([1, 1, 2], [$r['recipients'], $r['opted_out'], $r['duplicates']]);
    }

    public function test_a_customer_with_an_unusable_number_is_reported_not_sent(): void
    {
        $this->makeUser('user', 0, ['phone' => '123']);
        $r = $this->postJson('/send/preview', ['message' => 'Hi', 'customers' => 'all'])->json();
        $this->assertSame([2, 1], [$r['recipients'], $r['invalid_count']]);
    }

    public function test_customers_cannot_message_or_see_other_customers(): void
    {
        $this->makeSender($this->ama, 'AMA');
        $this->actingAs($this->ama);

        $this->postJson('/send/preview', ['message' => 'Hi', 'customers' => 'all'])->assertForbidden();
        $this->post('/send', ['message' => 'Hi', 'sender_id' => 'AMA', 'customer_ids' => [$this->kofi->id]])->assertForbidden();
        $this->get('/send?customers=all&ids[]=' . $this->kofi->id)->assertOk()->assertDontSee('Your portal customers')->assertDontSee('Kofi Boat');
        $this->assertSame(0, Message::count());
    }

    public function test_the_users_page_leads_to_the_send_page_with_the_ticked_customers(): void
    {
        $this->get('/admin/users')->assertOk()->assertSee('Message customers')->assertSee('Send SMS to selected');
        $r = $this->get('/send?ids[]=' . $this->kofi->id)->assertOk()->assertSee('Kofi Boat')->assertDontSee('Ama Owusu');
        $this->assertSame([$this->kofi->id], $r->viewData('selectedCustomers')->pluck('id')->all());
    }

    public function test_every_library_message_is_one_plain_sms_with_known_blanks_and_placeholders(): void
    {
        foreach (SmsLibrary::categories(true) as $cat) {
            foreach ($cat['items'] as $key => $t) {
                $filled = strtr($t['body'], ['{first_name}' => 'Emmanuella', '{name}' => 'Emmanuella Mensah', '{credits}' => '10,000', '[BUSINESS]' => 'ELEVENCHARS',
                    '[DATE]' => '24 December', '[TIME]' => '10:30am', '[PHONE]' => '0241234567', '[AMOUNT]' => '1,500.00', '[PLACE]' => 'our main shop', '[OFFER]' => '20% off all items', '[ITEM]' => 'Rice']);
                $this->assertDoesNotMatchRegularExpression('/[\[\]{}]/', $filled, $key);
                $this->assertTrue(Sms::isGsm($filled), $key);
                $this->assertSame(1, Sms::parts($filled), $key . ' ' . Sms::length($filled));
            }
        }
    }

    public function test_the_library_is_browsable_and_owner_messages_stay_with_the_owner(): void
    {
        $this->get('/templates?tab=seasonal')->assertOk()->assertSee('Merry Christmas')->assertSee('Eid al-Fitr');
        $this->get('/templates?tab=owner')->assertSee('Credits reminder');

        $this->actingAs($this->ama);
        $this->get('/templates?tab=business')->assertOk()->assertSee('Payment reminder')->assertDontSee('For your SMS customers');
        $this->get('/templates?tab=owner')->assertOk()->assertDontSee('Credits reminder');
        $this->get('/send?template=low-credits')->assertOk()->assertViewHas('preselectMessage', '');
    }

    public function test_use_opens_the_send_page_with_the_message_filled_in(): void
    {
        $this->get('/send?template=christmas')->assertViewHas('preselectMessage', fn ($m) => str_starts_with($m, 'Merry Christmas'));
        $mine = SmsTemplate::create(['title' => 'Mine', 'body' => 'My own text']);
        $this->get("/send?template={$mine->id}")->assertViewHas('preselectMessage', 'My own text');
        $this->actingAs($this->ama)->get("/send?template={$mine->id}")->assertViewHas('preselectMessage', '');
    }

    public function test_a_message_with_an_unfilled_blank_is_not_sent(): void
    {
        $this->post('/send', ['message' => 'Sale ends [DATE] at [PLACE]', 'sender_id' => 'ACME', 'customers' => 'all'])
            ->assertSessionHasErrors(['message' => 'Fill in [DATE], [PLACE] before sending.']);
        $this->post('/send', ['message' => '[URGENT] Hello', 'sender_id' => 'ACME', 'numbers' => '0245555555'])->assertSessionHasNoErrors();
        $this->assertSame(1, Message::count());
    }
}
