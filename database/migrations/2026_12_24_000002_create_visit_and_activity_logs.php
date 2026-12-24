<?php

use Illuminate\Database\Migrations\Migration;
use Illuminate\Database\Schema\Blueprint;
use Illuminate\Support\Facades\Schema;

return new class extends Migration
{
    public function up(): void
    {
        // One row per page opened. No foreign keys: the history outlives a deleted account.
        Schema::create('visits', function (Blueprint $t) {
            $t->id();
            $t->string('visitor_id', 36)->index();       // random id kept in the visitor's browser
            $t->unsignedBigInteger('user_id')->nullable()->index();
            $t->string('kind', 10);                      // guest | customer | owner | bot
            $t->string('page', 150);                     // route pattern: never holds a query string, id or token
            $t->string('ip', 45)->nullable();
            $t->string('device', 10)->nullable();
            $t->string('browser', 30)->nullable();
            $t->string('os', 30)->nullable();
            $t->string('referrer', 150)->nullable();     // the other website's host name only
            $t->timestamp('created_at')->index();
        });

        Schema::create('activity_logs', function (Blueprint $t) {
            $t->id();
            $t->unsignedBigInteger('user_id')->nullable()->index();
            $t->unsignedBigInteger('acting_admin_id')->nullable(); // the owner, when working inside a customer's account
            $t->string('user_name')->nullable();
            $t->string('action', 80);
            $t->string('group', 20)->index();
            $t->boolean('ok')->default(true);
            $t->string('details', 500)->nullable();
            $t->string('ip', 45)->nullable();
            $t->string('device', 80)->nullable();
            $t->timestamp('created_at')->index();
        });
    }

    public function down(): void
    {
        Schema::dropIfExists('activity_logs');
        Schema::dropIfExists('visits');
    }
};
