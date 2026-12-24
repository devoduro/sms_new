<?php

namespace App\Models;

use Illuminate\Database\Eloquent\Builder;
use Illuminate\Database\Eloquent\Model;
use Illuminate\Database\Eloquent\Relations\BelongsTo;

/**
 * Sender names are registered on the single master mNotify account, so a name is unique across
 * the whole app. Each belongs to the user who requested it; an admin can mark one "shared"
 * so every user can send with it.
 *
 * `status` mirrors mNotify: approved | pending | on_hold | rejected | not_found.
 */
class SenderId extends Model
{
    public const STATUS_LABELS = [
        'approved' => 'Approved', 'pending' => 'Pending', 'on_hold' => 'On hold', 'rejected' => 'Declined', 'not_found' => 'Not found at mNotify',
    ];

    public const REVIEW_STATUSES = ['pending', 'approved', 'declined'];

    public const STATUS_CLASSES = [
        'approved' => 'ok', 'pending' => 'warn', 'on_hold' => 'warn', 'rejected' => 'bad', 'not_found' => 'bad',
    ];

    protected $fillable = ['user_id', 'name', 'purpose', 'status', 'review_status', 'reviewed_at', 'review_note', 'is_default', 'is_shared', 'last_checked_at'];

    protected $casts = ['is_default' => 'boolean', 'is_shared' => 'boolean', 'last_checked_at' => 'datetime', 'reviewed_at' => 'datetime'];

    public function owner(): BelongsTo
    {
        return $this->belongsTo(User::class, 'user_id');
    }

    /** The portal owner's review comes first: until they approve it, mNotify's status is beside the point. */
    public function getStatusLabelAttribute(): string
    {
        if ($this->review_status === 'pending') {
            return 'Awaiting admin approval';
        }
        if ($this->review_status === 'declined') {
            return 'Declined by admin';
        }

        return self::STATUS_LABELS[$this->status] ?? ucfirst(str_replace('_', ' ', (string) $this->status));
    }

    public function getStatusClassAttribute(): string
    {
        if ($this->review_status === 'pending') {
            return 'warn';
        }
        if ($this->review_status === 'declined') {
            return 'bad';
        }

        return self::STATUS_CLASSES[$this->status] ?? 'muted';
    }

    /** Usable for sending: approved at mNotify and signed off by the portal owner. */
    public function scopeApproved(Builder $q): Builder
    {
        return $q->where('status', 'approved')->where('review_status', 'approved');
    }

    /** Name of a sender ID that can carry the app's own alerts and codes (the owner's first, else any usable one). */
    public static function systemSender(): ?string
    {
        return static::approved()
            ->orderByRaw('user_id in (select id from users where role = ?) desc', [User::ROLE_ADMIN])
            ->orderBy('id')->value('name');
    }

    public function scopeAwaitingReview(Builder $q): Builder
    {
        return $q->where('review_status', 'pending');
    }

    /** Sender IDs this user created, plus the shared ones. */
    public function scopeVisibleTo(Builder $q, User $user): Builder
    {
        return $q->where(fn ($w) => $w->where('user_id', $user->id)->orWhere('is_shared', true));
    }

    /** Make sure a user always has a default sender while they have any approved one. */
    public static function ensureDefault(?int $userId): void
    {
        if (!$userId) {
            return;
        }
        if (static::where('user_id', $userId)->where('is_default', true)->where('status', 'approved')->exists()) {
            return;
        }
        static::where('user_id', $userId)->update(['is_default' => false]);
        static::where('user_id', $userId)->approved()->orderBy('id')->first()?->update(['is_default' => true]);
    }
}
