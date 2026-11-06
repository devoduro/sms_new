<?php

namespace App\Models;

use App\Support\Phone;
use Illuminate\Database\Eloquent\Builder;
use App\Models\Concerns\BelongsToUser;
use Illuminate\Database\Eloquent\Model;
use Illuminate\Database\Eloquent\Relations\BelongsToMany;

class Contact extends Model
{
    use BelongsToUser;

    protected $fillable = ['name', 'phone', 'email', 'custom1', 'custom2', 'source', 'is_opted_out', 'user_id'];

    protected $casts = ['is_opted_out' => 'boolean'];

    public function groups(): BelongsToMany
    {
        return $this->belongsToMany(ContactGroup::class, 'contact_contact_group');
    }

    public function scopeSearch(Builder $q, ?string $term): Builder
    {
        if (!$term) {
            return $q;
        }
        $digits = preg_replace('/\D/', '', $term);

        return $q->where(function ($w) use ($term, $digits) {
            $w->where('name', 'like', "%{$term}%")->orWhere('email', 'like', "%{$term}%");
            if ($digits !== '') {
                $w->orWhere('phone', 'like', '%' . ltrim($digits, '0') . '%');
            }
        });
    }

    public function getFirstNameAttribute(): string
    {
        return preg_split('/\s+/', trim((string) $this->name))[0] ?? '';
    }

    public function getPrettyPhoneAttribute(): string
    {
        return Phone::pretty($this->phone);
    }

    /** Values available to {placeholders} in a message. */
    public function placeholders(): array
    {
        return [
            'name' => $this->name,
            'first_name' => $this->first_name,
            'phone' => $this->pretty_phone,
            'email' => $this->email,
            'custom1' => $this->custom1,
            'custom2' => $this->custom2,
        ];
    }
}
