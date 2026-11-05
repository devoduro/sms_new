<?php

use Illuminate\Support\Facades\Schedule;

// Sends scheduled campaigns. Needs `php artisan schedule:work` (or a cron entry running
// `php artisan schedule:run` every minute) — see README.
Schedule::command('sms:run-scheduled')->everyMinute()->withoutOverlapping();
