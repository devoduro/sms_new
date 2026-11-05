<?php

namespace App\Models;

use Illuminate\Database\Eloquent\Model;

class SenderId extends Model
{
    protected $fillable = ['name', 'purpose', 'status', 'is_default', 'last_checked_at'];

    protected $casts = ['is_default' => 'boolean', 'last_checked_at' => 'datetime'];

    public function scopeApproved($q)
    {
        return $q->where('status', 'approved');
    }
}
