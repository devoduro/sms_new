<?php

use App\Http\Controllers\Admin;
use App\Http\Controllers\AuthController;
use App\Http\Controllers\BillingController;
use App\Http\Controllers\CampaignController;
use App\Http\Controllers\ComposeController;
use App\Http\Controllers\ContactController;
use App\Http\Controllers\DashboardController;
use App\Http\Controllers\FileSmsController;
use App\Http\Controllers\GroupController;
use App\Http\Controllers\PasswordResetController;
use App\Http\Controllers\ProfileController;
use App\Http\Controllers\ReportController;
use App\Http\Controllers\SenderIdController;
use App\Http\Controllers\SettingController;
use App\Http\Controllers\TemplateController;
use Illuminate\Support\Facades\Route;

Route::middleware('guest')->group(function () {
    Route::get('login', [AuthController::class, 'showLogin'])->name('login');
    Route::post('login', [AuthController::class, 'login'])->middleware('throttle:10,1');
    Route::get('register', [AuthController::class, 'showRegister'])->name('register');
    Route::post('register', [AuthController::class, 'register'])->middleware('throttle:10,1');

    // Forgotten password: a 6-digit code is texted to the phone number on the account.
    Route::get('forgot-password', [PasswordResetController::class, 'showForgot'])->name('password.forgot');
    Route::post('forgot-password', [PasswordResetController::class, 'sendCode'])->middleware('throttle:6,1');
    Route::get('reset-password', [PasswordResetController::class, 'showReset'])->name('password.reset');
    Route::post('reset-password', [PasswordResetController::class, 'reset'])->middleware('throttle:10,1');
});
Route::post('logout', [AuthController::class, 'logout'])->name('logout');

Route::middleware(['auth', 'active'])->group(function () {
    Route::redirect('/', '/dashboard');
    Route::get('dashboard', DashboardController::class)->name('dashboard');
    Route::get('balance', \App\Http\Controllers\BalanceController::class)->name('balance');

    // Sending
    Route::get('send', [ComposeController::class, 'create'])->name('send');
    Route::post('send/preview', [ComposeController::class, 'preview'])->name('send.preview');
    Route::post('send', [ComposeController::class, 'store'])->name('send.store');

    Route::get('file-sms', [FileSmsController::class, 'create'])->name('file-sms');
    Route::get('file-sms/sample', [FileSmsController::class, 'sample'])->name('file-sms.sample');
    Route::post('file-sms', [FileSmsController::class, 'upload'])->name('file-sms.upload');
    Route::get('file-sms/{token}', [FileSmsController::class, 'review'])->name('file-sms.review')->where('token', '[A-Za-z0-9]{20,40}');
    Route::post('file-sms/{token}', [FileSmsController::class, 'send'])->name('file-sms.send')->where('token', '[A-Za-z0-9]{20,40}');

    // Credits (buy a bundle with Mobile Money)
    Route::get('credits', [BillingController::class, 'index'])->name('billing');
    Route::post('credits/buy', [BillingController::class, 'buy'])->name('billing.buy')->middleware('throttle:10,1');
    Route::post('credits/topup', [BillingController::class, 'topup'])->name('billing.topup')->middleware('throttle:10,1');
    Route::get('orders/{order}', [BillingController::class, 'show'])->name('orders.show');
    Route::get('orders/{order}/status', [BillingController::class, 'status'])->name('orders.status');
    Route::post('orders/{order}/simulate', [BillingController::class, 'simulate'])->name('orders.simulate');

    // Contacts & groups
    Route::get('contacts', [ContactController::class, 'index'])->name('contacts.index');
    Route::post('contacts', [ContactController::class, 'store'])->name('contacts.store');
    Route::get('contacts/export', [ContactController::class, 'export'])->name('contacts.export');
    Route::get('contacts/import', [ContactController::class, 'importForm'])->name('contacts.import');
    Route::get('contacts/import/sample', [ContactController::class, 'sample'])->name('contacts.import.sample');
    Route::post('contacts/import', [ContactController::class, 'import'])->name('contacts.import.store');
    Route::post('contacts/bulk', [ContactController::class, 'bulk'])->name('contacts.bulk');
    Route::put('contacts/{contact}', [ContactController::class, 'update'])->name('contacts.update');
    Route::delete('contacts/{contact}', [ContactController::class, 'destroy'])->name('contacts.destroy');

    Route::get('groups', [GroupController::class, 'index'])->name('groups.index');
    Route::post('groups', [GroupController::class, 'store'])->name('groups.store');
    Route::put('groups/{group}', [GroupController::class, 'update'])->name('groups.update');
    Route::delete('groups/{group}', [GroupController::class, 'destroy'])->name('groups.destroy');

    // Sender IDs & templates
    Route::get('sender-ids', [SenderIdController::class, 'index'])->name('sender-ids.index');
    Route::post('sender-ids', [SenderIdController::class, 'store'])->name('sender-ids.store');
    Route::post('sender-ids/refresh', [SenderIdController::class, 'refreshAll'])->name('sender-ids.refresh');
    Route::post('sender-ids/{senderId}/refresh', [SenderIdController::class, 'refresh'])->name('sender-ids.refresh.one');
    Route::post('sender-ids/{senderId}/default', [SenderIdController::class, 'makeDefault'])->name('sender-ids.default');
    Route::delete('sender-ids/{senderId}', [SenderIdController::class, 'destroy'])->name('sender-ids.destroy');

    Route::get('templates', [TemplateController::class, 'index'])->name('templates.index');
    Route::post('templates', [TemplateController::class, 'store'])->name('templates.store');
    Route::put('templates/{template}', [TemplateController::class, 'update'])->name('templates.update');
    Route::delete('templates/{template}', [TemplateController::class, 'destroy'])->name('templates.destroy');

    // Reports
    Route::get('campaigns', [CampaignController::class, 'index'])->name('campaigns.index');
    Route::get('campaigns/{campaign}', [CampaignController::class, 'show'])->name('campaigns.show');
    Route::get('campaigns/{campaign}/export', [CampaignController::class, 'export'])->name('campaigns.export');
    Route::post('campaigns/{campaign}/refresh', [CampaignController::class, 'refresh'])->name('campaigns.refresh');
    Route::post('campaigns/{campaign}/retry', [CampaignController::class, 'retry'])->name('campaigns.retry');
    Route::post('campaigns/{campaign}/cancel', [CampaignController::class, 'cancel'])->name('campaigns.cancel');
    Route::post('campaigns/{campaign}/send-now', [CampaignController::class, 'sendNow'])->name('campaigns.send-now');
    Route::delete('campaigns/{campaign}', [CampaignController::class, 'destroy'])->name('campaigns.destroy');
    Route::get('reports', ReportController::class)->name('reports');

    // Account
    Route::get('profile', [ProfileController::class, 'edit'])->name('profile');
    Route::post('profile', [ProfileController::class, 'update'])->name('profile.update');

    // Back to the owner account after "Enter Account" (the signed-in user is the customer here, so no admin middleware).
    Route::post('impersonate/leave', [\App\Http\Controllers\ImpersonationController::class, 'leave'])->name('impersonate.leave');

    // Owner-only area
    Route::middleware('admin')->prefix('admin')->name('admin.')->group(function () {
        Route::get('users', [Admin\UserController::class, 'index'])->name('users.index');
        Route::get('users/export', [Admin\UserController::class, 'export'])->name('users.export');
        Route::get('users/{user}', [Admin\UserController::class, 'show'])->name('users.show');
        Route::post('users/{user}/credits', [Admin\UserController::class, 'adjust'])->name('users.adjust');
        Route::post('users/{user}/toggle', [Admin\UserController::class, 'toggle'])->name('users.toggle');
        Route::post('users/{user}/enter', [Admin\UserController::class, 'enter'])->name('users.enter');
        Route::post('users/{user}/reset-password', [Admin\UserController::class, 'resetPassword'])->name('users.reset-password');
        Route::delete('users/{user}', [Admin\UserController::class, 'destroy'])->name('users.destroy');

        Route::get('orders', [Admin\OrderController::class, 'index'])->name('orders.index');
        Route::post('orders/{order}/verify', [Admin\OrderController::class, 'verify'])->name('orders.verify');

        // Visitors and activity log
        Route::get('visitors', [Admin\LogController::class, 'visitors'])->name('visitors');
        Route::get('visitors/{visitor}', [Admin\LogController::class, 'visitor'])->name('visitors.show')->whereUuid('visitor');
        Route::get('activity', [Admin\LogController::class, 'activity'])->name('activity');

        Route::get('bundles', [Admin\BundleController::class, 'index'])->name('bundles.index');
        Route::post('bundles', [Admin\BundleController::class, 'store'])->name('bundles.store');
        Route::put('bundles/{bundle}', [Admin\BundleController::class, 'update'])->name('bundles.update');
        Route::delete('bundles/{bundle}', [Admin\BundleController::class, 'destroy'])->name('bundles.destroy');

        Route::get('import', [Admin\BmsImportController::class, 'show'])->name('import');
        Route::post('import', [Admin\BmsImportController::class, 'run'])->name('import.run');

        Route::post('sender-ids/{senderId}/approve', [SenderIdController::class, 'approve'])->name('sender-ids.approve');
        Route::post('sender-ids/{senderId}/decline', [SenderIdController::class, 'decline'])->name('sender-ids.decline');
        Route::post('sender-ids/{senderId}/share', [SenderIdController::class, 'share'])->name('sender-ids.share');

        Route::get('settings', [SettingController::class, 'edit'])->name('settings');
        Route::post('settings', [SettingController::class, 'update'])->name('settings.update');
        Route::post('settings/test', [SettingController::class, 'test'])->name('settings.test');
    });
});
