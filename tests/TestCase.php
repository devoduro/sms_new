<?php

namespace Tests;

use App\Models\Setting;
use Illuminate\Foundation\Testing\TestCase as BaseTestCase;
use Illuminate\Support\Facades\Http;

abstract class TestCase extends BaseTestCase
{
    protected function setUp(): void
    {
        parent::setUp();
        Setting::flush(); // the settings cache is static, so don't let it leak between tests
        Http::preventStrayRequests(); // a test must never reach mNotify or Speso for real
    }
}
