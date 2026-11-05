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

        // Balance, sandbox flag and sidebar badges: computed once per request, shared with the
        // layout and with the pages that show them too.
        $shared = null;
        View::composer(['layouts.app', 'dashboard', 'send.*', 'settings.*'], function ($view) use (&$shared) {
            $shared ??= (function () {
                $client = app(MNotifyClient::class);

                return [
                    'balance' => $client->hasKey() ? $client->balance() : null,
                    'sandbox' => $client->isSandbox(),
                    'scheduledCount' => Schema::hasTable('campaigns') ? Campaign::where('status', 'scheduled')->count() : 0,
                    'pendingSenders' => Schema::hasTable('sender_ids') ? SenderId::where('status', 'pending')->count() : 0,
                ];
            })();
            $view->with($shared);
        });
    }
}
