<?php

namespace App\Models;

use Illuminate\Foundation\Auth\User as Authenticatable;
use Illuminate\Database\Eloquent\Relations\HasMany;

class User extends Authenticatable
{
    public const ROLE_ADMIN = 'admin';
    public const ROLE_USER = 'user';

    protected $fillable = ['name', 'email', 'phone', 'password'];

    // role/credits/is_active are deliberately not fillable: only the app sets them, never a form.
    protected $attributes = ['role' => self::ROLE_USER, 'credits' => 0, 'is_active' => true];

    protected $hidden = ['password', 'remember_token'];

    protected function casts(): array
    {
        return ['password' => 'hashed', 'is_active' => 'boolean', 'credits' => 'integer'];
    }

    /**
     * Active-or-not accounts matching what someone typed on the sign-in or reset screen: an email, or a phone
     * number in any common format (0244123456, 233244123456, +233 244 123 456).
     *
     * @return \Illuminate\Database\Eloquent\Collection<int, User>
     */
    public static function findByLogin(string $login)
    {
        $login = trim($login);
        if (str_contains($login, '@')) {
            return static::where('email', $login)->get();
        }
        $n = \App\Support\Phone::normalize($login);
        if (!$n) {
            return static::query()->whereRaw('1 = 0')->get();
        }

        return static::whereIn('phone', array_unique([$n, \App\Support\Phone::local($n), '+' . $n, $login, preg_replace('/\s+/', '', $login)]))->get();
    }

    public function isAdmin(): bool
    {
        return $this->role === self::ROLE_ADMIN;
    }

    public function orders(): HasMany
    {
        return $this->hasMany(Order::class);
    }

    public function transactions(): HasMany
    {
        return $this->hasMany(CreditTransaction::class)->latest('id');
    }
}
