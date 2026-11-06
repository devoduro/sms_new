<?php

namespace App\Models;

use App\Models\Concerns\BelongsToUser;
use Illuminate\Database\Eloquent\Model;
use Illuminate\Database\Eloquent\Relations\BelongsTo;
use Illuminate\Database\Eloquent\Relations\HasMany;

class Campaign extends Model
{
    use BelongsToUser;

    protected $fillable = [
        'name', 'type', 'origin', 'sender_id', 'message', 'total_recipients', 'total_credits', 'submitted_count',
        'delivered_count', 'failed_count', 'status', 'is_test', 'scheduled_at', 'sent_at', 'error', 'user_id',
    ];

    protected $casts = ['is_test' => 'boolean', 'scheduled_at' => 'datetime', 'sent_at' => 'datetime'];

    public const STATUS_CLASSES = [
        'scheduled' => 'info', 'sending' => 'warn', 'completed' => 'ok', 'partial' => 'warn',
        'failed' => 'bad', 'cancelled' => 'muted', 'draft' => 'muted',
    ];

    public function messages(): HasMany
    {
        return $this->hasMany(Message::class);
    }

    public function user(): BelongsTo
    {
        return $this->belongsTo(User::class);
    }

    /** Recalculate the counters from the message rows. */
    public function refreshCounts(): void
    {
        $rows = $this->messages()->selectRaw('status, COUNT(*) n, SUM(parts) credits')->groupBy('status')->get()->keyBy('status');
        $n = fn ($s) => (int) ($rows[$s]->n ?? 0);

        $this->submitted_count = $n('submitted') + $n('delivered');
        $this->delivered_count = $n('delivered');
        $this->failed_count = $n('failed');
        $this->total_recipients = (int) $rows->sum('n');
        $this->total_credits = (int) $rows->reject(fn ($r, $s) => $s === 'failed')->sum('credits');
        $this->save();
    }
}
