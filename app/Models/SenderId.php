<?php

namespace App\Models;

use Illuminate\Database\Eloquent\Builder;
use Illuminate\Database\Eloquent\Model;
use Illuminate\Database\Eloquent\Relations\BelongsTo;

/**
 * Sender names are registered on the single master mNotify account, so a name is unique across
 * the whole app. Each belongs to the user who requested it; an admin can mark one "shared"
 * so every user can send with it.
 */
class SenderId extends Model
{
    protected $fillable = ['user_id', 'name', 'purpose', 'status', 'is_default', 'is_shared', 'last_checked_at'];

    protected $casts = ['is_default' => 'boolean', 'is_shared' => 'boolean', 'last_checked_at' => 'datetime'];

    public function owner(): BelongsTo
    {
        return $this->belongsTo(User::class, 'user_id');
    }

    public function scopeApproved(Builder $q): Builder
    {
        return $q->where('status', 'approved');
    }

    /** Sender IDs this user created, plus the shared ones. */
    public function scopeVisibleTo(Builder $q, User $user): Builder
    {
        return $q->where(fn ($w) => $w->where('user_id', $user->id)->orWhere('is_shared', true));
    }
}
