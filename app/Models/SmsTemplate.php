<?php

namespace App\Models;

use App\Models\Concerns\BelongsToUser;
use Illuminate\Database\Eloquent\Model;

class SmsTemplate extends Model
{
    use BelongsToUser;

    protected $fillable = ['title', 'body', 'user_id'];
}
