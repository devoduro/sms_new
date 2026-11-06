<?php

use App\Http\Controllers\WebhookController;
use Illuminate\Support\Facades\Route;

// Speso calls this when a Mobile Money payment completes or fails. No session/CSRF: the request is
// authenticated by its X-Speso-Signature header instead.
Route::post('webhooks/speso', [WebhookController::class, 'speso'])->middleware('throttle:120,1')->name('webhooks.speso');
