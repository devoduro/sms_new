<?php

namespace Tests\Feature;

use App\Models\Bundle;
use App\Models\Campaign;
use App\Models\Contact;
use App\Models\CreditTransaction;
use App\Models\Message;
use App\Models\Order;
use App\Models\SenderId;
use App\Models\User;
use Illuminate\Foundation\Testing\RefreshDatabase;
use Illuminate\Http\UploadedFile;
use Tests\Concerns\MakesData;
use Tests\TestCase;

/**
 * One brand-new customer, from sign-up to a delivered campaign, using only the screens a real
 * customer has. If this passes, the product works end to end for a newcomer.
 */
class NewCustomerJourneyTest extends TestCase
{
    use MakesData, RefreshDatabase;

    public function test_a_new_customer_can_sign_up_buy_credits_and_send_a_campaign(): void
    {
        Bundle::create(['name' => 'Starter', 'credits' => 20, 'price' => 5]);

        // 1. Sign up
        $this->get('/register')->assertOk()->assertSee('Create your account');
        $this->post('/register', ['name' => 'Ama Boateng', 'email' => 'ama@shop.test', 'phone' => '0244123456', 'password' => 'a-good-password', 'password_confirmation' => 'a-good-password'])
            ->assertRedirect('/dashboard');
        $me = User::where('email', 'ama@shop.test')->firstOrFail();
        $this->assertSame(['user', 0, true], [$me->role, $me->credits, $me->is_active]);

        // 2. Their dashboard: credits card, no owner tools
        $this->get('/dashboard')->assertOk()->assertSee('YOUR SMS CREDITS')->assertSee('Buy credits')->assertDontSee('Customers held')->assertDontSee('Import from BMS');
        $this->get('/admin/users')->assertForbidden();

        // 3. Build an address book: a group, one contact by hand, more from a file
        $this->post('/groups', ['name' => 'Regulars'])->assertSessionHasNoErrors();
        $group = \App\Models\ContactGroup::firstOrFail();
        $this->post('/contacts', ['name' => 'Kofi Mensah', 'phone' => '024 111 1111', 'group_ids' => [$group->id]])->assertSessionHasNoErrors();
        $csv = "name,phone\nYaw Owusu,0202222222\nEfua Addo,0553333333\nBad Row,12\n";
        $this->post('/contacts/import', ['file' => UploadedFile::fake()->createWithContent('c.csv', $csv), 'group_ids' => [$group->id]])->assertRedirect('/contacts');
        $this->assertSame(3, Contact::count());
        $this->assertSame(3, $group->contacts()->count());
        $this->get('/contacts?q=Yaw')->assertOk()->assertSee('Yaw Owusu')->assertDontSee('Kofi Mensah');

        // 4. Ask for a sender ID (sandbox simulates mNotify) and get it approved
        $this->post('/sender-ids', ['name' => 'AmaShop', 'purpose' => 'Shop offers'])->assertSessionHasNoErrors();
        $this->assertSame('pending', SenderId::first()->status);
        $this->get('/send')->assertSee('You need an approved sender ID');
        $this->post('/sender-ids/' . SenderId::first()->id . '/refresh')->assertRedirect();
        $this->assertSame('approved', SenderId::first()->fresh()->status);
        // mNotify is happy, but the portal owner has not signed it off yet
        $this->assertFalse((bool) SenderId::first()->is_default);
        $this->get('/send')->assertSee('You need an approved sender ID');
        $this->actingAs($this->makeAdmin())->post('/admin/sender-ids/' . SenderId::first()->id . '/approve')->assertRedirect();
        $this->actingAs($me);
        $this->assertTrue((bool) SenderId::first()->is_default);

        // 5. With no credits the send is refused and nothing is created
        $send = ['sender_id' => 'AmaShop', 'group_ids' => [$group->id], 'message' => 'Hi {first_name}, 10% off today!'];
        $this->post('/send', $send)->assertSessionHasErrors('message');
        $this->assertSame(0, Campaign::count());

        // 6. Buy credits (sandbox payment) and the balance goes up
        $this->get('/credits')->assertOk()->assertSee('Starter')->assertSee('GHS 5.00');
        $this->post('/credits/buy', ['bundle_id' => Bundle::first()->id, 'mobile' => '0244123456', 'network' => 'MTN'])->assertRedirect();
        $order = Order::firstOrFail();
        $this->assertSame('processing', $order->status);
        $this->post("/orders/{$order->id}/simulate")->assertRedirect();
        $this->assertSame(20, $me->fresh()->credits);

        // 7. Send: 3 recipients x 1 credit, personalised per person
        $this->post('/send', $send)->assertSessionHasNoErrors();
        $campaign = Campaign::firstOrFail();
        $this->assertSame('completed', $campaign->status);
        $this->assertSame(3, $campaign->total_recipients);
        $this->assertSame(17, $me->fresh()->credits);
        $this->assertSame('Hi Kofi, 10% off today!', Message::where('phone', '233241111111')->value('body'));
        $this->assertSame('Hi Yaw, 10% off today!', Message::where('phone', '233202222222')->value('body'));

        // 8. Reports: campaign listed, detail page, CSV, delivery update
        $this->get('/campaigns')->assertSee($campaign->name);
        $this->get("/campaigns/{$campaign->id}")->assertOk()->assertSee('Kofi Mensah')->assertSee('Submitted');
        $this->assertStringContainsString('233241111111', $this->get("/campaigns/{$campaign->id}/export")->streamedContent());
        $this->post("/campaigns/{$campaign->id}/refresh")->assertRedirect();
        $this->assertSame(3, $campaign->fresh()->delivered_count);
        $this->get('/reports')->assertOk()->assertViewHas('totals', fn ($t) => $t['messages'] === 3 && $t['delivered'] === 3);

        // 9. The ledger tells the whole story
        $this->assertSame(['purchase' => 20, 'send' => -3], CreditTransaction::pluck('credits', 'type')->all());
        $this->get('/credits')->assertSee('Starter bundle (test payment)')->assertSee('Campaign: ' . $campaign->name);

        // 10. Edit profile, sign out, sign back in
        $this->post('/profile', ['name' => 'Ama B.', 'email' => 'ama@shop.test', 'phone' => '0244123456'])->assertSessionHasNoErrors();
        $this->post('/logout')->assertRedirect('/login');
        $this->get('/dashboard')->assertRedirect('/login');
        $this->post('/login', ['email' => 'ama@shop.test', 'password' => 'a-good-password'])->assertRedirect('/dashboard');
        $this->get('/campaigns')->assertSee($campaign->name);
    }

    public function test_two_customers_can_use_the_system_side_by_side_without_seeing_each_other(): void
    {
        $a = $this->makeUser('user', 10);
        $b = $this->makeUser('user', 10);
        $this->makeSender($a, 'AAA');
        $this->makeSender($b, 'BBB');

        $this->actingAs($a)->post('/send', ['sender_id' => 'AAA', 'numbers' => '0241111111', 'message' => 'from A']);
        $this->actingAs($b)->post('/send', ['sender_id' => 'BBB', 'numbers' => '0242222222', 'message' => 'from B']);

        $this->assertSame(['from B'], Campaign::pluck('message')->all(), 'B only sees B');
        $this->actingAs($a);
        $this->assertSame(['from A'], Campaign::pluck('message')->all());
        $this->get('/campaigns')->assertSee('from A')->assertDontSee('from B');
        $this->assertSame(9, $a->fresh()->credits);
        $this->assertSame(9, $b->fresh()->credits);
    }
}
