<?php

namespace App\Models;

use Illuminate\Database\Eloquent\Model;
use Illuminate\Database\Eloquent\Prunable;

/** One page opened by one visitor. Kept for KEEP_DAYS (see routes/console.php). */
class Visit extends Model
{
    use Prunable;

    public const KEEP_DAYS = 180;
    public const UPDATED_AT = null;

    protected $guarded = [];

    public function prunable()
    {
        return static::where('created_at', '<', now()->subDays(self::KEEP_DAYS));
    }

    public function user()
    {
        return $this->belongsTo(User::class);
    }
}
