<?php

namespace App\Models;

use Illuminate\Database\Eloquent\Model;
use Illuminate\Database\Eloquent\Relations\BelongsTo;

class Order extends Model
{
    protected $fillable = [
        'order_ref', 'user_id', 'bundle_id', 'bundle_name', 'credits', 'amount', 'mobile', 'network', 'status',
        'speso_reference', 'provider_ref', 'failure_reason', 'is_test', 'paid_at', 'credited_at',
    ];

    protected $casts = ['amount' => 'decimal:2', 'is_test' => 'boolean', 'paid_at' => 'datetime', 'credited_at' => 'datetime'];

    public const STATUS_CLASSES = ['pending' => 'muted', 'processing' => 'warn', 'completed' => 'ok', 'failed' => 'bad'];

    public function user(): BelongsTo
    {
        return $this->belongsTo(User::class);
    }

    public function isFinal(): bool
    {
        return in_array($this->status, ['completed', 'failed'], true);
    }

    public static function newRef(): string
    {
        return 'BSMS-' . strtoupper(\Illuminate\Support\Str::random(12));
    }
}
