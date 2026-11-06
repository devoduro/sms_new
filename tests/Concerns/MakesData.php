<?php

namespace Tests\Concerns;

use App\Models\Campaign;
use App\Models\Contact;
use App\Models\ContactGroup;
use App\Models\SenderId;
use App\Models\Setting;
use App\Models\User;
use Illuminate\Support\Facades\Cache;

/** Small builders shared by the feature and unit tests. */
trait MakesData
{
    private int $seq = 0;

    protected function makeUser(string $role = 'user', int $credits = 0, array $attrs = []): User
    {
        $this->seq++;
        $u = User::create($attrs + ['name' => "User {$this->seq}", 'email' => "user{$this->seq}-{$role}@example.com", 'password' => 'secret-pass-1']);
        $u->forceFill(['role' => $role, 'credits' => $credits])->save();

        return $u->fresh();
    }

    protected function makeAdmin(array $attrs = []): User
    {
        return $this->makeUser('admin', 0, $attrs);
    }

    protected function makeSender(User $owner, string $name = 'ACME', string $status = 'approved', bool $default = true, bool $shared = false): SenderId
    {
        return SenderId::create(['user_id' => $owner->id, 'name' => $name, 'status' => $status, 'is_default' => $default && $status === 'approved', 'is_shared' => $shared]);
    }

    /** Contact (and optionally a group) owned by $owner, created without needing a signed-in user. */
    protected function makeContact(User $owner, string $phone = '233241111111', ?string $name = 'Kofi Mensah', array $attrs = []): Contact
    {
        return Contact::withoutGlobalScopes()->create($attrs + ['user_id' => $owner->id, 'phone' => $phone, 'name' => $name, 'source' => 'manual']);
    }

    protected function makeGroup(User $owner, string $name = 'Team', array $contacts = []): ContactGroup
    {
        $g = ContactGroup::withoutGlobalScopes()->create(['user_id' => $owner->id, 'name' => $name]);
        foreach ($contacts as $c) {
            $g->contacts()->attach($c);
        }

        return $g;
    }

    /** Switch the app to Live mode with a saved key; the caller must fake every HTTP call it expects. */
    protected function goLive(): void
    {
        config(['services.mnotify.api_key' => 'test-key']);
        Setting::put('sandbox_mode', '0');
        Cache::put('mnotify.balance', ['ok' => true, 'sms' => 100000, 'bonus' => 0, 'error' => null], 60);
    }

    /** Replace any earlier HTTP fakes (a second Http::fake() would not override the first; the first match wins). */
    protected function fakeHttp(array $fakes): void
    {
        $factory = new \Illuminate\Http\Client\Factory();
        $factory->preventStrayRequests();
        $factory->fake($fakes);
        \Illuminate\Support\Facades\Http::swap($factory);
    }

    protected function campaignFor(User $owner, array $attrs = []): Campaign
    {
        return Campaign::withoutGlobalScopes()->create($attrs + ['user_id' => $owner->id, 'name' => 'Campaign', 'sender_id' => 'ACME', 'message' => 'Hi', 'status' => 'completed']);
    }
}
