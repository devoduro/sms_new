<?php

namespace App\Services;

use App\Models\CreditTransaction;
use App\Models\User;
use Illuminate\Support\Facades\DB;
use Illuminate\Support\Str;

/**
 * Brings customer accounts over from another platform (e.g. the old Pastech admin) from a CSV with the
 * columns: name, phone, email, status  (and optionally sms_balance, sms_bonus, pastech_id).
 *
 * - Everyone becomes a regular customer. Nobody can log in until the owner gives them a password
 *   ("Reset Password" on the Users page), because the old passwords are not available.
 * - Emails must be unique here. When several accounts share one address, the first keeps it and the others
 *   get a plus-address (name+233244000000@gmail.com, which normally reaches the same inbox) or are skipped.
 * - Balances are only turned into credits when asked for: that is real value, so it is an explicit choice.
 * - Safe to run again: accounts already imported (same email and phone) are left alone.
 */
class UserImporter
{
    /** Ledger marker of an account's opening balance (at most one per account). */
    public const CARRY_OVER_REF = 'carryover';

    public function __construct(private Wallet $wallet)
    {
    }

    /**
     * @param  array{with_balances?: bool, duplicate_emails?: string, dry_run?: bool}  $options
     * @return array<string,mixed>
     */
    public function import(string $path, array $options = []): array
    {
        $withBalances = (bool) ($options['with_balances'] ?? false);
        $mode = ($options['duplicate_emails'] ?? 'suffix') === 'skip' ? 'skip' : 'suffix';
        $dry = (bool) ($options['dry_run'] ?? false);

        $rows = $this->read($path);

        $report = [
            'rows' => count($rows), 'created' => 0, 'already_imported' => 0, 'invalid' => 0, 'same_account_twice' => 0,
            'email_variants' => [], 'skipped_shared_email' => 0, 'deactivated' => 0, 'credits_granted' => 0, 'dry_run' => $dry,
            'accounts_credited' => 0, 'already_carried_over' => 0, 'duplicate_balance_ignored' => 0,
        ];

        // email => phone for everyone already in the app, so re-runs and shared addresses are recognised.
        $taken = User::query()->pluck('phone', 'email')->mapWithKeys(fn ($phone, $email) => [Str::lower($email) => (string) $phone])->all();
        $createdNow = []; // emails created during this run
        $seenAccounts = []; // ids of accounts already matched to a row of this file

        $work = function () use ($rows, $withBalances, $mode, $dry, &$taken, &$createdNow, &$seenAccounts, &$report) {
            // Opening balance: SMS balance + bonus become credits, ONCE per account. The ledger row's reference is
            // the marker, so running the import again (or on an account that already has it) never adds more.
            $carryOver = function (?User $user, array $r) use ($withBalances, $dry, &$report) {
                if (!$withBalances) {
                    return;
                }
                $credits = (int) round((float) ($r['sms_balance'] ?? 0)) + (int) round((float) ($r['sms_bonus'] ?? 0));
                if ($credits <= 0) {
                    return;
                }
                if ($user && CreditTransaction::where('user_id', $user->id)->where('reference', self::CARRY_OVER_REF)->exists()) {
                    $report['already_carried_over']++;

                    return;
                }
                if (!$dry && $user) {
                    $this->wallet->credit($user, $credits, 'adjustment', sprintf('Balance carried over from the old platform (SMS %d + bonus %d)', (int) round((float) ($r['sms_balance'] ?? 0)), (int) round((float) ($r['sms_bonus'] ?? 0))), self::CARRY_OVER_REF);
                }
                $report['credits_granted'] += $credits;
                $report['accounts_credited']++;
            };

            foreach ($rows as $r) {
                $email = Str::lower(trim($r['email'] ?? ''));
                $name = trim(preg_replace('/\s+/', ' ', $r['name'] ?? ''));
                $phone = Str::limit(trim($r['phone'] ?? ''), 30, '');

                if ($name === '' || !filter_var($email, FILTER_VALIDATE_EMAIL)) {
                    $report['invalid']++;
                    continue;
                }

                $variant = $this->variant($email, $phone);
                $samePhone = fn (string $candidate) => isset($taken[$candidate]) && $this->digits($taken[$candidate]) === $this->digits($phone);

                // Already here with the same phone (an earlier run, or the same person listed twice).
                if ($samePhone($email) || ($variant && $samePhone($variant))) {
                    $hit = $samePhone($email) ? $email : $variant;
                    $existingUser = isset($createdNow[$hit]) ? null : User::where('email', $hit)->first();
                    $listedBefore = isset($createdNow[$hit]) || ($existingUser && isset($seenAccounts[$existingUser->id]));

                    if ($listedBefore) {
                        // The same person listed twice in this file: the first listing wins, the balance is not added again.
                        $report['same_account_twice']++;
                        $report['duplicate_balance_ignored'] += (int) round((float) ($r['sms_balance'] ?? 0)) + (int) round((float) ($r['sms_bonus'] ?? 0));
                    } else {
                        $report['already_imported']++;
                        if ($existingUser) {
                            $seenAccounts[$existingUser->id] = true;
                        }
                        $carryOver($existingUser, $r);
                    }
                    continue;
                }

                $final = $email;
                if (isset($taken[$email])) {
                    if ($mode === 'skip' || !$variant) {
                        $report['skipped_shared_email']++;
                        continue;
                    }
                    $final = $variant;
                    for ($i = 2; isset($taken[$final]); $i++) {
                        $final = Str::before($variant, '@') . "-{$i}@" . Str::after($variant, '@');
                    }
                    $report['email_variants'][] = ['name' => $name, 'original' => $email, 'used' => $final];
                }

                $active = Str::lower(trim($r['status'] ?? 'active')) === 'active';
                $taken[$final] = $phone;
                $createdNow[$final] = true;

                if ($dry) {
                    $report['created']++;
                    $report['deactivated'] += $active ? 0 : 1;
                    $carryOver(null, $r);
                    continue;
                }

                $user = new User(['name' => Str::limit($name, 255, ''), 'email' => $final, 'phone' => $phone !== '' ? $phone : null, 'password' => Str::random(48)]);
                $user->forceFill(['role' => User::ROLE_USER, 'is_active' => $active])->save();
                $report['created']++;
                $report['deactivated'] += $active ? 0 : 1;

                $carryOver($user, $r);
            }
        };

        $dry ? $work() : DB::transaction($work);

        return $report;
    }

    /** Plus-address for a shared email: name+233244000000@domain. Null when it can't be built. */
    private function variant(string $email, string $phone): ?string
    {
        // The full international number (233244000000), however it was typed (0244…, 00233244…).
        $digits = \App\Support\Phone::normalize($phone) ?? preg_replace('/\D/', '', $phone);
        if ($digits === '' || !str_contains($email, '@')) {
            return null;
        }

        return Str::before($email, '@') . '+' . $digits . '@' . Str::after($email, '@');
    }

    private function digits(?string $phone): string
    {
        $d = preg_replace('/\D/', '', (string) $phone);

        // 00233… / 233… / 0… are all the same Ghana number: compare on the last nine digits.
        return strlen($d) >= 9 ? substr($d, -9) : $d;
    }

    /** @return array<int, array<string,string>> */
    private function read(string $path): array
    {
        if (!is_file($path) || !is_readable($path)) {
            throw new \InvalidArgumentException("Cannot read {$path}");
        }
        $fh = fopen($path, 'r');
        $header = fgetcsv($fh);
        if (!$header) {
            throw new \InvalidArgumentException('The file is empty.');
        }
        $header = array_map(fn ($h) => Str::lower(trim(preg_replace('/^\xEF\xBB\xBF/', '', (string) $h))), $header);
        foreach (['name', 'email'] as $required) {
            if (!in_array($required, $header, true)) {
                throw new \InvalidArgumentException("The file needs a \"{$required}\" column (found: " . implode(', ', $header) . ').');
            }
        }

        $rows = [];
        while (($line = fgetcsv($fh)) !== false) {
            if ($line === [null] || count(array_filter($line, fn ($v) => trim((string) $v) !== '')) === 0) {
                continue;
            }
            $rows[] = array_combine($header, array_pad(array_slice($line, 0, count($header)), count($header), ''));
        }
        fclose($fh);

        return $rows;
    }
}
