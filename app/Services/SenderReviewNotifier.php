<?php

namespace App\Services;

use App\Models\Setting;
use App\Models\SenderId;
use App\Support\Phone;
use Illuminate\Support\Facades\Log;
use Illuminate\Support\Str;

/** Texts the portal owner when a customer asks for a sender ID, so it can be approved or declined. */
class SenderReviewNotifier
{
    public function __construct(private MNotifyClient $client)
    {
    }

    /** Never throws: a failed alert must not stop the customer's request. The review page still lists it. */
    public function notify(SenderId $sender): bool
    {
        $phone = Phone::normalize((string) Setting::get('admin_alert_phone'));
        if (!$phone) {
            return false;
        }

        // The alert has to go out under a sender ID that is already usable.
        $from = SenderId::systemSender();
        if (!$from) {
            Log::warning('Sender ID review alert not sent: no approved sender ID to send it from.');

            return false;
        }

        $who = $sender->owner?->name ?? 'A customer';
        $message = "New sender ID request: {$sender->name} from {$who}."
            . ($sender->purpose ? ' Purpose: ' . Str::limit($sender->purpose, 60, '…') . '.' : '')
            . ' Approve or decline: ' . route('sender-ids.index', ['review' => 1]);

        try {
            $r = $this->client->sendBatches([['recipients' => [$phone], 'message' => $message, 'sender' => $from]])[0] ?? null;
        } catch (\Throwable $e) {
            Log::warning('Sender ID review alert failed: ' . $e->getMessage());

            return false;
        }
        if (!($r['ok'] ?? false)) {
            Log::warning('Sender ID review alert failed: ' . ($r['error'] ?? 'unknown'));
        }

        return (bool) ($r['ok'] ?? false);
    }
}
