<?php

namespace App\Models;

use Illuminate\Database\Eloquent\Model;

class Bundle extends Model
{
    protected $fillable = ['name', 'credits', 'price', 'is_active', 'sort'];

    protected $casts = ['is_active' => 'boolean', 'price' => 'decimal:2'];

    public function getRateAttribute(): float
    {
        return $this->credits > 0 ? round($this->price / $this->credits, 4) : 0;
    }
}
