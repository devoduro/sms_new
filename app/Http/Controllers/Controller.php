<?php

namespace App\Http\Controllers;

abstract class Controller
{
    protected function flash(string $message, string $type = 'success')
    {
        session()->flash('toast', ['type' => $type, 'message' => $message]);
    }

    /** " 3 credits used. Balance: 97 credits." for a customer; nothing for the owner, who is not charged credits. */
    protected function creditNote(\App\Models\Campaign $campaign): string
    {
        $user = auth()->user()?->fresh();
        if (!$user || $user->isAdmin()) {
            return '';
        }
        $used = (int) $campaign->messages()->where('charged', true)->sum('parts'); // refunded messages are no longer "charged"

        return ' ' . ($used ? number_format($used) . ' ' . \Illuminate\Support\Str::plural('credit', $used) . ' used.' : 'No credits were used.')
            . ' Balance: ' . number_format($user->credits) . ' ' . \Illuminate\Support\Str::plural('credit', $user->credits) . '.';
    }
}
