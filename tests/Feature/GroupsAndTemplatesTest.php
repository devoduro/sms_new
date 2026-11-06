<?php

namespace Tests\Feature;

use App\Models\Contact;
use App\Models\ContactGroup;
use App\Models\SmsTemplate;
use App\Models\User;
use Illuminate\Foundation\Testing\RefreshDatabase;
use Tests\Concerns\MakesData;
use Tests\TestCase;

class GroupsAndTemplatesTest extends TestCase
{
    use MakesData, RefreshDatabase;

    private User $me;

    protected function setUp(): void
    {
        parent::setUp();
        $this->me = $this->makeUser();
        $this->actingAs($this->me);
    }

    // ── groups ──────────────────────────────────────────────────────────────

    public function test_group_list_shows_my_groups_with_contact_counts(): void
    {
        $a = $this->makeContact($this->me, '233241111111');
        $b = $this->makeContact($this->me, '233242222222');
        $this->makeGroup($this->me, 'Big', [$a, $b]);
        $this->makeGroup($this->me, 'Empty');
        $this->makeGroup($this->makeUser(), 'Not mine');

        $r = $this->get('/groups')->assertOk()->assertSee('Big')->assertSee('Empty')->assertDontSee('Not mine');
        $this->assertSame(['Big' => 2, 'Empty' => 0], $r->viewData('groups')->pluck('contacts_count', 'name')->all());
    }

    public function test_creating_a_group(): void
    {
        $this->post('/groups', ['name' => 'Church', 'description' => 'Sunday list'])->assertSessionHasNoErrors();
        $g = ContactGroup::firstOrFail();
        $this->assertSame(['Church', 'Sunday list', $this->me->id], [$g->name, $g->description, $g->user_id]);
    }

    public function test_group_names_are_required_unique_per_user_and_length_limited(): void
    {
        $this->post('/groups', ['name' => 'Church']);
        $this->post('/groups', [])->assertSessionHasErrors('name');
        $this->post('/groups', ['name' => 'Church'])->assertSessionHasErrors('name');
        $this->post('/groups', ['name' => str_repeat('a', 101)])->assertSessionHasErrors('name');
        $this->assertSame(1, ContactGroup::count());
    }

    public function test_two_users_may_use_the_same_group_name(): void
    {
        $this->makeGroup($this->makeUser(), 'Church');
        $this->post('/groups', ['name' => 'Church'])->assertSessionHasNoErrors();
        $this->assertSame(1, ContactGroup::count());
    }

    public function test_renaming_a_group_keeps_its_contacts_and_blocks_duplicate_names(): void
    {
        $c = $this->makeContact($this->me);
        $a = $this->makeGroup($this->me, 'Alpha', [$c]);
        $this->makeGroup($this->me, 'Beta');

        $this->put("/groups/{$a->id}", ['name' => 'Beta'])->assertSessionHasErrors('name');
        $this->put("/groups/{$a->id}", ['name' => 'Alpha', 'description' => 'same name is fine'])->assertSessionHasNoErrors();
        $this->put("/groups/{$a->id}", ['name' => 'Gamma'])->assertSessionHasNoErrors();

        $this->assertSame('Gamma', $a->fresh()->name);
        $this->assertSame(1, $a->contacts()->count());
    }

    public function test_deleting_a_group_keeps_its_contacts(): void
    {
        $c = $this->makeContact($this->me);
        $g = $this->makeGroup($this->me, 'Gone', [$c]);

        $this->delete("/groups/{$g->id}")->assertRedirect();

        $this->assertSame(0, ContactGroup::count());
        $this->assertNotNull(Contact::find($c->id));
        $this->assertSame(0, \DB::table('contact_contact_group')->count());
    }

    public function test_nobody_can_edit_or_delete_another_users_group(): void
    {
        $theirs = $this->makeGroup($this->makeUser(), 'Theirs');
        $this->put("/groups/{$theirs->id}", ['name' => 'Hacked'])->assertNotFound();
        $this->delete("/groups/{$theirs->id}")->assertNotFound();
        $this->assertSame('Theirs', ContactGroup::withoutGlobalScopes()->find($theirs->id)->name);
    }

    public function test_the_message_button_preselects_the_group_on_the_send_page(): void
    {
        $g = $this->makeGroup($this->me, 'Team');
        $this->makeSender($this->me);
        $html = $this->get('/send?group=' . $g->id)->assertOk()->getContent();
        $this->assertMatchesRegularExpression('/name="group_ids\[\]" value="' . $g->id . '" checked/', $html);
    }

    // ── templates ───────────────────────────────────────────────────────────

    public function test_templates_can_be_created_edited_and_deleted(): void
    {
        $this->post('/templates', ['title' => 'Reminder', 'body' => 'Hi {first_name}, pay up.'])->assertSessionHasNoErrors();
        $t = SmsTemplate::firstOrFail();
        $this->assertSame([$this->me->id, 'Reminder'], [$t->user_id, $t->title]);

        $this->put("/templates/{$t->id}", ['title' => 'Reminder 2', 'body' => 'New body'])->assertSessionHasNoErrors();
        $this->assertSame(['Reminder 2', 'New body'], [$t->fresh()->title, $t->fresh()->body]);

        $this->delete("/templates/{$t->id}")->assertRedirect();
        $this->assertSame(0, SmsTemplate::count());
    }

    public function test_template_validation(): void
    {
        $this->post('/templates', [])->assertSessionHasErrors(['title', 'body']);
        $this->post('/templates', ['title' => str_repeat('t', 121), 'body' => 'x'])->assertSessionHasErrors('title');
        $this->post('/templates', ['title' => 'T', 'body' => str_repeat('b', 2001)])->assertSessionHasErrors('body');
        $this->assertSame(0, SmsTemplate::count());
    }

    public function test_the_template_list_shows_sms_parts_and_only_my_templates(): void
    {
        SmsTemplate::create(['title' => 'Short', 'body' => 'Hello']);
        SmsTemplate::create(['title' => 'Long', 'body' => str_repeat('a', 200)]);
        SmsTemplate::withoutGlobalScopes()->create(['user_id' => $this->makeUser()->id, 'title' => 'Not mine', 'body' => 'x']);

        $r = $this->get('/templates')->assertOk()->assertSee('Short')->assertSee('Long')->assertDontSee('Not mine');
        $this->assertSame(2, $r->viewData('templates')->count());
    }

    public function test_templates_are_offered_when_composing(): void
    {
        $this->makeSender($this->me);
        SmsTemplate::create(['title' => 'Offer', 'body' => 'Big sale today']);
        $this->get('/send')->assertSee('Use a template')->assertSee('Offer')->assertSee('Big sale today');
    }

    public function test_nobody_can_edit_or_delete_another_users_template(): void
    {
        $theirs = SmsTemplate::withoutGlobalScopes()->create(['user_id' => $this->makeUser()->id, 'title' => 'Theirs', 'body' => 'x']);
        $this->put("/templates/{$theirs->id}", ['title' => 'Hacked', 'body' => 'y'])->assertNotFound();
        $this->delete("/templates/{$theirs->id}")->assertNotFound();
        $this->assertSame('Theirs', SmsTemplate::withoutGlobalScopes()->find($theirs->id)->title);
    }
}
