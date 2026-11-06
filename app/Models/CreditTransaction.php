<?php

namespace App\Models;

use Illuminate\Database\Eloquent\Model;
use Illuminate\Database\Eloquent\Relations\BelongsTo;

class CreditTransaction extends Model
{
    protected $fillable = ['user_id', 'type', 'credits', 'balance_after', 'description', 'reference', 'created_by'];

    public const TYPE_LABELS = [
        'purchase' => 'Purchase', 'bonus' => 'Bonus', 'send' => 'Message sent', 'refund' => 'Refund', 'adjustment' => 'Adjustment',
    ];

    public function user(): BelongsTo
    {
        return $this->belongsTo(User::class);
    }
}
