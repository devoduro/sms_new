<?php

namespace App\Models;

use Illuminate\Database\Eloquent\Model;
use Illuminate\Database\Eloquent\Prunable;

/** Something a person did (or tried to do). Kept for KEEP_DAYS (see routes/console.php). */
class ActivityLog extends Model
{
    use Prunable;

    public const KEEP_DAYS = 365;
    public const UPDATED_AT = null;

    public const GROUPS = [
        'signin' => 'Sign-in', 'sms' => 'SMS', 'contacts' => 'Contacts', 'credits' => 'Credits',
        'senders' => 'Sender IDs', 'customers' => 'Customers', 'settings' => 'Settings', 'security' => 'Blocked & errors',
    ];

    protected $guarded = [];

    protected $casts = ['ok' => 'boolean'];

    public function prunable()
    {
        return static::where('created_at', '<', now()->subDays(self::KEEP_DAYS));
    }
}
