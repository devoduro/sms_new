<?php

use Illuminate\Database\Migrations\Migration;
use Illuminate\Database\Schema\Blueprint;
use Illuminate\Support\Facades\Schema;

return new class extends Migration
{
    public function up(): void
    {
        Schema::table('sender_ids', function (Blueprint $table) {
            // The portal owner's own sign-off, separate from BMS/mNotify's `status`. Existing rows stay usable.
            $table->string('review_status', 10)->default('approved')->after('status'); // pending | approved | declined
            $table->timestamp('reviewed_at')->nullable()->after('review_status');
            $table->string('review_note')->nullable()->after('reviewed_at');
        });
    }

    public function down(): void
    {
        Schema::table('sender_ids', fn (Blueprint $t) => $t->dropColumn(['review_status', 'reviewed_at', 'review_note']));
    }
};
