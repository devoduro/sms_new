<?php

namespace App\Services;

use App\Models\SenderId;
use Illuminate\Support\Facades\Cache;

/**
 * Keeps our copy of each sender ID's status in line with mNotify, and refuses to send with an ID
 * that mNotify does not currently list as approved.
 */
class SenderVerifier
{
    /** A fresh answer is trusted this long, so a busy sender doesn't hit mNotify on every send. */
    private const TTL_SECONDS = 600;

    public function __construct(private MNotifyClient $client)
    {
    }

    /**
     * Check one sender ID with mNotify and save the result.
     *
     * @return array{ok: bool, status: ?string, error: ?string, changed: bool}
     */
    public function verify(SenderId $sender, bool $fresh = false): array
    {
        $cacheKey = 'sender.verified.' . md5($sender->name);

        if (!$fresh && ($cached = Cache::get($cacheKey))) {
            return ['ok' => true, 'status' => $cached, 'error' => null, 'changed' => false];
        }

        $res = $this->client->senderStatus($sender->name);
        if (!$res['ok']) {
            // Could not get an answer: keep what we have rather than guessing.
            return ['ok' => false, 'status' => null, 'error' => $res['error'], 'changed' => false];
        }

        $changed = $sender->status !== $res['status'];
        $sender->forceFill(['status' => $res['status'], 'last_checked_at' => now()])->save();
        SenderId::ensureDefault($sender->user_id);
        Cache::put($cacheKey, $res['status'], self::TTL_SECONDS);

        return ['ok' => true, 'status' => $res['status'], 'error' => null, 'changed' => $changed];
    }

    /**
     * Check every sender ID (or just those not yet approved).
     *
     * @return array{checked: int, approved: int, changed: int, failed: int}
     */
    public function verifyAll(bool $onlyUnapproved = false): array
    {
        $out = ['checked' => 0, 'approved' => 0, 'changed' => 0, 'failed' => 0];
        $query = SenderId::query()->when($onlyUnapproved, fn ($q) => $q->where('status', '!=', 'approved'));

        foreach ($query->get() as $sender) {
            $r = $this->verify($sender, true);
            $out['checked']++;
            if (!$r['ok']) {
                $out['failed']++;
                continue;
            }
            $out['approved'] += $r['status'] === 'approved' ? 1 : 0;
            $out['changed'] += $r['changed'] ? 1 : 0;
        }

        return $out;
    }

    /**
     * Gate before a live send: null when the sender is fine, otherwise a message for the user.
     * When mNotify can't be reached we let the send go ahead; mNotify will reject a bad sender itself.
     */
    public function problem(SenderId $sender): ?string
    {
        if ($sender->review_status === 'pending') {
            return "Sender ID “{$sender->name}” is waiting for the administrator's approval.";
        }
        if ($sender->review_status === 'declined') {
            return "Sender ID “{$sender->name}” was declined by the administrator.";
        }
        if ($this->client->isSandbox()) {
            return null; // nothing is sent in sandbox mode
        }
        $r = $this->verify($sender);
        if (!$r['ok'] || $r['status'] === 'approved') {
            return null;
        }

        return match ($r['status']) {
            'not_found' => "Sender ID “{$sender->name}” is not registered at mNotify.",
            'rejected' => "Sender ID “{$sender->name}” was declined by mNotify.",
            'on_hold' => "Sender ID “{$sender->name}” is on hold at mNotify.",
            default => "Sender ID “{$sender->name}” is still waiting for mNotify approval.",
        };
    }
}
