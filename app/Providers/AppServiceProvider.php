<?php

namespace App\Providers;

use App\Models\Campaign;
use App\Models\SenderId;
use App\Services\MNotifyClient;
use Illuminate\Pagination\Paginator;
use Illuminate\Support\Facades\Schema;
use Illuminate\Support\Facades\View;
use Illuminate\Support\ServiceProvider;

class AppServiceProvider extends ServiceProvider
{
    public function register(): void
    {
        $this->app->singleton(MNotifyClient::class);
    }

    public function boot(): void
    {
        Paginator::defaultView('partials.pagination');

        // Sandbox flag, master balance (owner only) and sidebar badges: computed once per request and
        // shared with the layout and the pages that show them too.
        $shared = null;
        View::composer(['layouts.app', 'dashboard', 'send.*', 'settings.*', 'billing.*'], function ($view) use (&$shared) {
            $shared ??= (function () {
                $client = app(MNotifyClient::class);
                $user = auth()->user();

                return [
                    // Only the owner sees (and we only fetch) the master mNotify balance.
                    'balance' => $user?->isAdmin() && $client->hasKey() ? $client->balance() : null,
                    'sandbox' => $client->isSandbox(),
                    'scheduledCount' => $user && Schema::hasTable('campaigns') ? Campaign::where('status', 'scheduled')->count() : 0,
                    'pendingSenders' => $user && Schema::hasTable('sender_ids') ? SenderId::where('status', 'pending')->where('user_id', $user->id)->count() : 0,
                ];
            })();
            $view->with($shared);
        });
    }
}
