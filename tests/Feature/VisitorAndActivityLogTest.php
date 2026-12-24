<?php

namespace Tests\Feature;

use App\Models\ActivityLog;
use App\Models\User;
use App\Models\Visit;
use App\Support\UserAgent;
use Illuminate\Foundation\Testing\RefreshDatabase;
use Illuminate\Support\Facades\Schema;
use Illuminate\Support\Str;
use Tests\Concerns\MakesData;
use Tests\TestCase;

class VisitorAndActivityLogTest extends TestCase
{
    use MakesData, RefreshDatabase;

    private const PHONE = 'Mozilla/5.0 (Linux; Android 14; SM-A155F) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/131.0.0.0 Mobile Safari/537.36';

    private User $owner;
    private User $ama;

    protected function setUp(): void
    {
        parent::setUp();
        $this->owner = $this->makeAdmin(['name' => 'Boss']);
        $this->ama = $this->makeUser('user', 50, ['name' => 'Ama Owusu', 'phone' => '0241111111']);
        $this->withHeader('User-Agent', self::PHONE);
    }

    private function lastLog(): array
    {
        $l = ActivityLog::latest('id')->firstOrFail();

        return [$l->user_name, $l->action, $l->ok, $l->details];
    }

    public function test_opening_a_page_is_recorded_without_its_query_string(): void
    {
        $r = $this->get('/reset-password?login=0241111111', ['Referer' => 'https://google.com/search?q=secret'])->assertOk();

        $v = Visit::sole();
        $this->assertSame(['guest', null, 'reset-password', 'Phone', 'Chrome', 'Android', 'google.com'], [$v->kind, $v->user_id, $v->page, $v->device, $v->browser, $v->os, $v->referrer]);
        $r->assertCookie('visitor', $v->visitor_id);
    }

    public function test_the_same_browser_stays_one_visitor(): void
    {
        $id = (string) Str::uuid();
        $this->withCookie('visitor', $id)->get('/login');
        $this->withCookie('visitor', $id)->actingAs($this->ama)->get('/dashboard');
        $this->assertSame([[$id, 'guest'], [$id, 'customer']], Visit::get()->map(fn ($v) => [$v->visitor_id, $v->kind])->all());
    }

    public function test_balance_checks_redirects_and_ajax_are_not_visits_and_bots_are_marked(): void
    {
        $this->get('/dashboard')->assertRedirect();
        $this->actingAs($this->ama)->get('/balance');
        $this->getJson('/dashboard');
        $this->assertSame(0, Visit::count());

        $this->withHeader('User-Agent', 'Googlebot/2.1')->get('/contacts');
        $this->assertSame('bot', Visit::sole()->kind);
    }

    public function test_sign_ins_good_and_bad_are_logged_without_passwords(): void
    {
        $this->post('/login', ['email' => '0241111111', 'password' => 'wrong-password-x']);
        $this->assertSame(['Ama Owusu', 'Failed sign-in', false], array_slice($this->lastLog(), 0, 3));

        $this->post('/login', ['email' => 'nobody@x.test', 'password' => 'wrong-password-x']);
        $this->assertStringContainsString('No account for nobody@x.test', $this->lastLog()[3]);

        $this->post('/login', ['email' => 'MyS3cretPass', 'password' => 'x']);
        $this->assertStringNotContainsString('MyS3cretPass', $this->lastLog()[3]);

        $this->post('/login', ['email' => '0241111111', 'password' => 'secret-pass-1'])->assertRedirect('/dashboard');
        $this->assertSame(['Ama Owusu', 'Signed in', true, null], $this->lastLog());
        $this->post('/logout');
        $this->assertSame(['Ama Owusu', 'Signed out', true, null], $this->lastLog());
        $this->assertStringNotContainsString('wrong-password-x', ActivityLog::all()->toJson());
    }

    public function test_actions_are_logged_with_the_message_the_person_saw(): void
    {
        $this->makeSender($this->ama);
        $this->actingAs($this->ama)->post('/send', ['message' => 'Private words', 'sender_id' => 'ACME', 'numbers' => '0245555555']);
        [$who, $action, $ok, $details] = $this->lastLog();
        $this->assertSame(['Ama Owusu', 'Send SMS', true], [$who, $action, $ok]);
        $this->assertStringContainsString('1 credit used', $details);
        $this->assertStringNotContainsString('Private words', $details);

        $this->post('/send', ['message' => 'Hi', 'sender_id' => 'ACME', 'numbers' => '']);
        $this->assertSame([false, 'No valid recipients. Pick a group or enter phone numbers.'], array_slice($this->lastLog(), 2));

        $n = ActivityLog::count();
        $this->postJson('/send/preview', ['message' => 'Hi']);
        $this->assertSame($n, ActivityLog::count(), 'previews are not activity');
    }

    public function test_owner_actions_inside_a_customer_account_are_marked(): void
    {
        $this->actingAs($this->owner)->post("/admin/users/{$this->ama->id}/enter");
        $this->assertSame(['Boss', 'Entered customer account', true, 'Ama Owusu'], $this->lastLog());

        $this->get('/dashboard');
        $this->assertSame(0, Visit::count(), 'the owner looking around is not a customer visit');
        $this->post('/groups', ['name' => 'Team']);
        $this->assertSame([$this->ama->id, $this->owner->id], [ActivityLog::latest('id')->first()->user_id, ActivityLog::latest('id')->first()->acting_admin_id]);

        $this->post('/impersonate/leave');
        $this->assertSame(['Boss', 'Left customer account', true, 'Ama Owusu'], $this->lastLog());
    }

    public function test_a_new_temporary_password_is_never_logged(): void
    {
        $r = $this->actingAs($this->owner)->post("/admin/users/{$this->ama->id}/reset-password");
        $this->assertSame(['Boss', 'Reset customer password', true, 'Ama Owusu'], $this->lastLog());
        $this->assertStringNotContainsString($r->getSession()->get('temp_password')['password'], ActivityLog::all()->toJson());
    }

    public function test_only_the_owner_can_see_the_logs_and_a_blocked_try_is_logged(): void
    {
        foreach (['/admin/visitors', '/admin/activity', '/admin/visitors/' . Str::uuid()] as $url) {
            $this->actingAs($this->ama)->get($url)->assertForbidden();
        }
        $this->assertSame(3, ActivityLog::where('action', 'Blocked from a page')->where('user_id', $this->ama->id)->count());
    }

    public function test_the_figures_count_people_not_the_owner_or_bots(): void
    {
        $id = (string) Str::uuid();
        $add = fn (array $a) => Visit::forceCreate($a + ['visitor_id' => $id, 'kind' => 'customer', 'user_id' => $this->ama->id, 'page' => 'dashboard', 'device' => 'Phone', 'browser' => 'Chrome', 'os' => 'Android', 'created_at' => now()]);
        $add([]);
        $add(['page' => 'send']);
        $add(['visitor_id' => (string) Str::uuid(), 'kind' => 'guest', 'user_id' => null, 'created_at' => now()->subDays(2)]);
        $add(['visitor_id' => (string) Str::uuid(), 'kind' => 'owner', 'user_id' => $this->owner->id]);
        $add(['visitor_id' => (string) Str::uuid(), 'kind' => 'bot', 'user_id' => null]);
        $add(['visitor_id' => (string) Str::uuid(), 'created_at' => now()->subDays(9)]);

        $r = $this->actingAs($this->owner)->get('/admin/visitors?days=7')->assertOk()->assertSee('Ama Owusu');
        $this->assertSame([1, 2, 3, 1], [$r->viewData('online'), $r->viewData('visitors'), $r->viewData('views'), $r->viewData('customers')]);
        $this->assertSame([0, 0, 0, 0, 1, 0, 1], $r->viewData('series'));
        $this->get('/admin/visitors?days=1&show=bots')->assertOk()->assertSee('Bot');
        $this->get("/admin/visitors/{$id}")->assertOk()->assertSee('/send');
    }

    public function test_the_activity_page_filters_and_searches(): void
    {
        $this->post('/login', ['email' => 'nobody@x.test', 'password' => 'x']);
        $this->actingAs($this->owner)->post('/groups', ['name' => 'Team']);

        $this->get('/admin/activity')->assertOk()->assertSee('Added a group')->assertSee('nobody@x.test');
        $this->get('/admin/activity?failed=1')->assertSee('nobody@x.test')->assertDontSee('Added a group');
        $this->get('/admin/activity?group=contacts')->assertDontSee('nobody@x.test');
        $this->get('/admin/activity?q=nobody')->assertDontSee('Added a group');
    }

    public function test_a_logging_problem_never_breaks_a_page(): void
    {
        Schema::drop('visits');
        Schema::drop('activity_logs');
        $this->get('/login')->assertOk();
        $this->post('/login', ['email' => '0241111111', 'password' => 'secret-pass-1'])->assertRedirect('/dashboard');
    }

    public function test_old_records_are_deleted(): void
    {
        foreach ([1, 200, 400] as $days) {
            Visit::forceCreate(['visitor_id' => 'x', 'kind' => 'guest', 'page' => 'login', 'created_at' => now()->subDays($days)]);
            ActivityLog::forceCreate(['action' => 'A', 'group' => 'sms', 'created_at' => now()->subDays($days)]);
        }
        $this->artisan('model:prune', ['--model' => [Visit::class, ActivityLog::class]]);
        $this->assertSame([1, 2], [Visit::count(), ActivityLog::count()]);
    }

    public function test_browser_detection(): void
    {
        $p = UserAgent::parse('Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/131.0 Safari/537.36 Edg/131.0');
        $this->assertSame([false, 'Computer', 'Edge', 'Windows'], array_values($p));
        $p = UserAgent::parse('Mozilla/5.0 (iPhone; CPU iPhone OS 18_1 like Mac OS X) AppleWebKit/605.1.15 Version/18.1 Mobile/15E148 Safari/604.1');
        $this->assertSame([false, 'Phone', 'Safari', 'iOS'], array_values($p));
        $this->assertTrue(UserAgent::parse(null)['bot']);
    }
}
