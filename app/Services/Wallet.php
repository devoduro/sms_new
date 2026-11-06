<?php

namespace App\Services;

use App\Models\CreditTransaction;
use App\Models\User;
use Illuminate\Support\Facades\DB;

/**
 * SMS credit wallet. 1 credit = 1 SMS part. Every change is a row in credit_transactions, and the
 * balance is changed under a row lock so concurrent sends/payments can't overdraw or double-credit.
 * The owner (admin) sends from the mNotify account directly, so admins are never charged.
 */
class Wallet
{
    public function charges(User $user): bool
    {
        return !$user->isAdmin();
    }

    public function balance(User $user): int
    {
        return (int) User::whereKey($user->id)->value('credits');
    }

    /** Add credits (purchase, bonus, refund, manual adjustment). */
    public function credit(User $user, int $credits, string $type, ?string $description = null, ?string $reference = null, ?int $by = null): CreditTransaction
    {
        abort_if($credits <= 0, 500, 'Credit amount must be positive.');

        return DB::transaction(function () use ($user, $credits, $type, $description, $reference, $by) {
            $locked = User::whereKey($user->id)->lockForUpdate()->firstOrFail();
            $locked->credits += $credits;
            $locked->save();
            $user->credits = $locked->credits;

            return CreditTransaction::create([
                'user_id' => $user->id, 'type' => $type, 'credits' => $credits, 'balance_after' => $locked->credits,
                'description' => $description, 'reference' => $reference, 'created_by' => $by,
            ]);
        });
    }

    /** Take credits; throws InsufficientCredits when the balance is too low. */
    public function debit(User $user, int $credits, string $type, ?string $description = null, ?string $reference = null, ?int $by = null): CreditTransaction
    {
        abort_if($credits <= 0, 500, 'Debit amount must be positive.');

        return DB::transaction(function () use ($user, $credits, $type, $description, $reference, $by) {
            $locked = User::whereKey($user->id)->lockForUpdate()->firstOrFail();
            if ($locked->credits < $credits) {
                throw new InsufficientCredits($credits, (int) $locked->credits);
            }
            $locked->credits -= $credits;
            $locked->save();
            $user->credits = $locked->credits;

            return CreditTransaction::create([
                'user_id' => $user->id, 'type' => $type, 'credits' => -$credits, 'balance_after' => $locked->credits,
                'description' => $description, 'reference' => $reference, 'created_by' => $by,
            ]);
        });
    }
}
