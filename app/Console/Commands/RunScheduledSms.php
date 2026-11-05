<?php

namespace App\Console\Commands;

use App\Services\SmsDispatcher;
use Illuminate\Console\Command;
use Illuminate\Support\Facades\Cache;

class RunScheduledSms extends Command
{
    protected $signature = 'sms:run-scheduled';

    protected $description = 'Send scheduled SMS campaigns whose time has come';

    public function handle(SmsDispatcher $dispatcher): int
    {
        Cache::forever('scheduler.last_run', now()->toDateTimeString());
        $n = $dispatcher->runDue();
        $this->info("Started {$n} scheduled campaign(s).");

        return self::SUCCESS;
    }
}
