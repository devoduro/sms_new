<?php

namespace App\Models;

use Illuminate\Database\Eloquent\Model;
use Illuminate\Database\Eloquent\Relations\BelongsTo;

class Message extends Model
{
    protected $fillable = [
        'campaign_id', 'contact_id', 'name', 'phone', 'body', 'parts', 'charged', 'status', 'provider_ref', 'external_id', 'error', 'sent_at', 'delivered_at',
    ];

    protected $casts = ['charged' => 'boolean', 'sent_at' => 'datetime', 'delivered_at' => 'datetime'];

    public function campaign(): BelongsTo
    {
        return $this->belongsTo(Campaign::class);
    }
}
