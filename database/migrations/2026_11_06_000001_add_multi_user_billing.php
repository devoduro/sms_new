<?php

use Illuminate\Database\Migrations\Migration;
use Illuminate\Database\Schema\Blueprint;
use Illuminate\Support\Facades\Schema;

return new class extends Migration
{
    public function up(): void
    {
        Schema::table('users', function (Blueprint $table) {
            $table->string('role', 20)->default('user')->after('phone');   // admin | user
            $table->unsignedBigInteger('credits')->default(0)->after('role'); // SMS credits (1 credit = 1 SMS part)
            $table->boolean('is_active')->default(true)->after('credits');
        });

        // Every address-book table now belongs to a user.
        Schema::table('contacts', function (Blueprint $table) {
            $table->unsignedBigInteger('user_id')->nullable()->index()->after('id');
            $table->dropUnique(['phone']);
            $table->unique(['user_id', 'phone']);
        });
        Schema::table('contact_groups', function (Blueprint $table) {
            $table->unsignedBigInteger('user_id')->nullable()->index()->after('id');
            $table->dropUnique(['name']);
            $table->unique(['user_id', 'name']);
        });
        Schema::table('sms_templates', function (Blueprint $table) {
            $table->unsignedBigInteger('user_id')->nullable()->index()->after('id');
        });
        Schema::table('sender_ids', function (Blueprint $table) {
            $table->unsignedBigInteger('user_id')->nullable()->index()->after('id');
            $table->boolean('is_shared')->default(false)->after('is_default'); // usable by every user
        });
        Schema::table('messages', function (Blueprint $table) {
            $table->boolean('charged')->default(false)->after('parts'); // credits taken from the user's wallet
        });
        Schema::table('campaigns', function (Blueprint $table) {
            $table->string('origin', 20)->default('app')->after('type'); // app | imported
        });

        Schema::create('credit_transactions', function (Blueprint $table) {
            $table->id();
            $table->unsignedBigInteger('user_id')->index();
            $table->string('type', 20); // purchase, bonus, send, refund, adjustment
            $table->integer('credits');  // signed
            $table->unsignedBigInteger('balance_after');
            $table->string('description')->nullable();
            $table->string('reference', 60)->nullable()->index(); // order ref / campaign id
            $table->unsignedBigInteger('created_by')->nullable();
            $table->timestamps();
        });

        Schema::create('bundles', function (Blueprint $table) {
            $table->id();
            $table->string('name');
            $table->unsignedInteger('credits');
            $table->decimal('price', 10, 2);
            $table->boolean('is_active')->default(true);
            $table->unsignedSmallInteger('sort')->default(0);
            $table->timestamps();
        });

        Schema::create('orders', function (Blueprint $table) {
            $table->id();
            $table->string('order_ref', 50)->unique(); // sent to Speso as order_id
            $table->unsignedBigInteger('user_id')->index();
            $table->unsignedBigInteger('bundle_id')->nullable();
            $table->string('bundle_name');
            $table->unsignedInteger('credits');
            $table->decimal('amount', 10, 2);
            $table->string('mobile', 20)->nullable();
            $table->string('network', 5)->nullable(); // MTN | VOD | ATL
            // pending (not yet sent to Speso), processing, completed, failed
            $table->string('status', 20)->default('pending')->index();
            $table->string('speso_reference')->nullable()->index();
            $table->string('provider_ref')->nullable();
            $table->string('failure_reason')->nullable();
            $table->boolean('is_test')->default(false); // simulated payment (sandbox)
            $table->timestamp('paid_at')->nullable();
            $table->timestamp('credited_at')->nullable(); // set exactly once when credits are granted
            $table->timestamps();
        });
    }

    public function down(): void
    {
        Schema::dropIfExists('orders');
        Schema::dropIfExists('bundles');
        Schema::dropIfExists('credit_transactions');
        Schema::table('campaigns', fn (Blueprint $t) => $t->dropColumn('origin'));
        Schema::table('messages', fn (Blueprint $t) => $t->dropColumn('charged'));
        Schema::table('sender_ids', fn (Blueprint $t) => $t->dropColumn(['user_id', 'is_shared']));
        Schema::table('sms_templates', fn (Blueprint $t) => $t->dropColumn('user_id'));
        Schema::table('contact_groups', function (Blueprint $t) {
            $t->dropUnique(['user_id', 'name']);
            $t->dropColumn('user_id');
            $t->unique('name');
        });
        Schema::table('contacts', function (Blueprint $t) {
            $t->dropUnique(['user_id', 'phone']);
            $t->dropColumn('user_id');
            $t->unique('phone');
        });
        Schema::table('users', fn (Blueprint $t) => $t->dropColumn(['role', 'credits', 'is_active']));
    }
};
