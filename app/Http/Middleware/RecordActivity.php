<?php

namespace App\Http\Middleware;

use App\Models\ActivityLog;
use App\Models\User;
use App\Models\Visit;
use App\Support\Phone;
use App\Support\UserAgent;
use Closure;
use Illuminate\Database\Eloquent\Model;
use Illuminate\Http\Request;
use Illuminate\Support\Facades\Cookie;
use Illuminate\Support\Facades\Log;
use Illuminate\Support\Str;

/**
 * Writes the visitor list (pages opened) and the activity log (things done). Recording must never break or change
 * a page, so any problem is only noted in laravel.log. Form input is not stored, except the email or phone
 * someone tried to sign in with.
 */
class RecordActivity
{
    private const COOKIE = 'visitor';

    /** Page requests that are not somebody opening a page. */
    private const NOT_PAGES = ['balance', 'orders.status', 'file-sms.sample', 'contacts.import.sample'];

    /** Checks and previews that change nothing worth logging. */
    private const IGNORED = ['send.preview', 'file-sms.upload', 'admin.settings.test', 'sender-ids.refresh', 'sender-ids.refresh.one', 'campaigns.refresh', 'admin.orders.verify'];

    /** Route name => [what the log calls it, group]. */
    private const ACTIONS = [
        'login' => ['Signed in', 'signin'], 'logout' => ['Signed out', 'signin'], 'register' => ['Created an account', 'signin'],
        'password.forgot' => ['Asked for a password reset code', 'signin'], 'password.reset' => ['Reset password by SMS code', 'signin'],
        'profile.update' => ['Updated own profile', 'settings'],
        'send.store' => ['Send SMS', 'sms'], 'file-sms.send' => ['Send Excel / File SMS', 'sms'],
        'campaigns.retry' => ['Retried failed messages', 'sms'], 'campaigns.cancel' => ['Cancelled a scheduled SMS', 'sms'],
        'campaigns.send-now' => ['Sent a scheduled SMS now', 'sms'], 'campaigns.destroy' => ['Deleted a campaign', 'sms'], 'campaigns.export' => ['Downloaded a campaign report', 'sms'],
        'templates.store' => ['Added a template', 'sms'], 'templates.update' => ['Edited a template', 'sms'], 'templates.destroy' => ['Deleted a template', 'sms'],
        'contacts.store' => ['Added a contact', 'contacts'], 'contacts.update' => ['Edited a contact', 'contacts'], 'contacts.destroy' => ['Deleted a contact', 'contacts'],
        'contacts.bulk' => ['Changed several contacts', 'contacts'], 'contacts.import.store' => ['Imported contacts', 'contacts'], 'contacts.export' => ['Downloaded contacts', 'contacts'],
        'groups.store' => ['Added a group', 'contacts'], 'groups.update' => ['Renamed a group', 'contacts'], 'groups.destroy' => ['Deleted a group', 'contacts'],
        'billing.buy' => ['Buy credits', 'credits'], 'billing.topup' => ['Buy credits', 'credits'], 'orders.simulate' => ['Approved a test payment', 'credits'],
        'admin.users.adjust' => ['Changed customer credits', 'credits'],
        'admin.bundles.store' => ['Added a credit bundle', 'credits'], 'admin.bundles.update' => ['Edited a credit bundle', 'credits'], 'admin.bundles.destroy' => ['Removed a credit bundle', 'credits'],
        'sender-ids.store' => ['Added a sender ID', 'senders'], 'sender-ids.default' => ['Changed default sender ID', 'senders'], 'sender-ids.destroy' => ['Removed a sender ID', 'senders'],
        'admin.sender-ids.approve' => ['Approved a sender ID', 'senders'], 'admin.sender-ids.decline' => ['Declined a sender ID', 'senders'], 'admin.sender-ids.share' => ['Changed sender ID sharing', 'senders'],
        'admin.users.toggle' => ['Changed account status', 'customers'], 'admin.users.enter' => ['Entered customer account', 'customers'], 'impersonate.leave' => ['Left customer account', 'customers'],
        'admin.users.reset-password' => ['Reset customer password', 'customers'], 'admin.users.destroy' => ['Deleted customer account', 'customers'], 'admin.users.export' => ['Downloaded customer list', 'customers'],
        'admin.import.run' => ['Imported from BMS', 'settings'], 'admin.settings.update' => ['Changed settings', 'settings'],
    ];

    /** These sign-in routes are POSTed to the address of a differently named page. */
    private const POST_NAMES = ['login' => 'login', 'register' => 'register', 'forgot-password' => 'password.forgot', 'reset-password' => 'password.reset'];

    public function handle(Request $request, Closure $next)
    {
        $before = $request->user();
        $ownerId = $request->hasSession() ? $request->session()->get('impersonator_id') : null;

        $response = $next($request);

        try {
            $this->record($request, $response, $before, $ownerId);
        } catch (\Throwable $e) {
            Log::warning('Could not record activity: ' . Str::limit($e->getMessage(), 200));
        }

        return $response;
    }

    private function record(Request $request, $response, ?User $before, ?int $ownerId): void
    {
        $route = $request->route();
        if (!$route) {
            return;
        }
        $status = $response->getStatusCode();
        $name = $request->isMethod('GET') ? (string) $route->getName() : (self::POST_NAMES[$route->uri()] ?? (string) $route->getName());
        $agent = UserAgent::parse($request->userAgent());

        if ($request->isMethod('GET')) {
            if ($status === 403 || $status >= 500) {
                $this->activity($request, $before, $ownerId, $agent, $status === 403 ? 'Blocked from a page' : 'Page error', 'security', false, "/{$route->uri()} (error {$status})");
            } elseif (str_ends_with($name, '.export') && $status === 200) {
                $this->activity($request, $before, $ownerId, $agent, ...[...(self::ACTIONS[$name] ?? ['Downloaded a file', 'contacts']), true, null]);
            } elseif ($status === 200 && !$ownerId && !in_array($name, self::NOT_PAGES, true) && !$request->ajax() && !$request->expectsJson()
                && $request->header('Sec-Purpose') === null && str_contains((string) $response->headers->get('Content-Type'), 'html')) {
                $this->visit($request, $before, $agent, $route->uri());
            }

            return;
        }

        if (in_array($name, self::IGNORED, true) || $status === 422) {
            return;
        }

        [$action, $group] = self::ACTIONS[$name] ?? [Str::headline(str_replace('.', ' ', $name ?: $route->uri())), 'settings'];
        [$ok, $details] = $this->outcome($request, $status);
        $who = $before ?? $request->user();

        if (!$before && in_array($name, ['login', 'password.forgot', 'password.reset'], true)) {
            $typed = trim((string) $request->input($name === 'login' ? 'email' : 'login'));
            $who = $ok && $name === 'login' ? $request->user() : User::findByLogin($typed)->first();
            if (!$who) {
                // People sometimes type a password in the wrong box: only keep what looks like an email or phone.
                $typed = filter_var($typed, FILTER_VALIDATE_EMAIL) || Phone::normalize($typed) && !preg_match('/[a-z]/i', $typed) ? $typed : 'something that is not an email or phone';
                $details = trim("No account for {$typed}. " . ($ok ? '' : $details));
            }
            $action = $ok ? $action : ['login' => 'Failed sign-in'][$name] ?? $action;
        }
        if ($name === 'impersonate.leave') {
            [$who, $details, $ownerId] = [$ok ? $request->user() : $before, $ok ? $before?->name : $details, null];
        } elseif ($details === null && ($target = collect($route->parameters())->first(fn ($p) => $p instanceof Model))) {
            $details = $target->name ?? $target->title ?? $target->order_ref ?? null; // e.g. which customer
        }

        $this->activity($request, $who, $ownerId, $agent, $action, $group, $ok, $details);
    }

    /** @return array{0: bool, 1: ?string} Did it work, and the message the person saw. */
    private function outcome(Request $request, int $status): array
    {
        if ($status >= 400) {
            return [false, match ($status) { 403 => 'Not allowed', 404 => 'Not found', 429 => 'Too many attempts', default => "Error {$status}" }];
        }
        if (!$request->hasSession()) {
            return [true, null];
        }
        // Only what this request flashed: an older message may still be in the session.
        $new = (array) $request->session()->get('_flash.new', []);
        if (in_array('errors', $new, true)) {
            return [false, $request->session()->get('errors')?->first()];
        }
        $toast = in_array('toast', $new, true) ? $request->session()->get('toast') : null;

        return [($toast['type'] ?? '') !== 'error', $toast['message'] ?? null];
    }

    private function activity(Request $request, ?User $who, ?int $ownerId, array $agent, string $action, string $group, bool $ok, ?string $details): void
    {
        ActivityLog::create([
            'user_id' => $who?->id, 'user_name' => $who?->name, 'acting_admin_id' => $ownerId,
            'action' => $action, 'group' => $group, 'ok' => $ok, 'details' => $details ? Str::limit($details, 450) : null,
            'ip' => $request->ip(), 'device' => "{$agent['browser']} on {$agent['os']}",
        ]);
    }

    private function visit(Request $request, ?User $user, array $agent, string $uri): void
    {
        $id = $request->cookie(self::COOKIE);
        if (!is_string($id) || !Str::isUuid($id)) {
            $id = (string) Str::uuid();
        }
        Cookie::queue(Cookie::make(self::COOKIE, $id, 60 * 24 * 365, null, null, $request->isSecure(), true, false, 'lax'));

        $from = parse_url((string) $request->headers->get('referer'), PHP_URL_HOST);
        Visit::create([
            'visitor_id' => $id, 'user_id' => $user?->id,
            'kind' => $agent['bot'] ? 'bot' : ($user ? ($user->isAdmin() ? 'owner' : 'customer') : 'guest'),
            'page' => Str::limit($uri, 147), 'ip' => $request->ip(),
            'device' => $agent['device'], 'browser' => $agent['browser'], 'os' => $agent['os'],
            'referrer' => $from && $from !== $request->getHost() ? Str::limit($from, 147) : null,
        ]);
    }
}
