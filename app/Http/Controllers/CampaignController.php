<?php

namespace App\Http\Controllers;

use App\Models\Campaign;
use App\Services\InsufficientCredits;
use App\Services\SmsDispatcher;
use Illuminate\Http\Request;

class CampaignController extends Controller
{
    public function index(Request $request)
    {
        $campaigns = Campaign::query()
            ->when($request->query('status'), fn ($q, $s) => $q->where('status', $s))
            ->when($request->query('q'), fn ($q, $t) => $q->where(fn ($w) => $w->where('name', 'like', "%{$t}%")->orWhere('message', 'like', "%{$t}%")))
            ->when($request->query('from'), fn ($q, $d) => $q->whereDate('created_at', '>=', $d))
            ->when($request->query('to'), fn ($q, $d) => $q->whereDate('created_at', '<=', $d))
            ->latest()->latest('id')
            ->paginate(15)
            ->withQueryString();

        return view('campaigns.index', compact('campaigns'));
    }

    public function show(Request $request, Campaign $campaign)
    {
        $messages = $campaign->messages()
            ->when($request->query('status'), fn ($q, $s) => $q->where('status', $s))
            ->when($request->query('q'), function ($q, $t) {
                // Numbers are stored as 233241234567 but people type 0241234567: drop the leading zero before matching.
                $digits = ltrim(preg_replace('/\D/', '', $t), '0');

                return $q->where(fn ($w) => $w->where('name', 'like', "%{$t}%")->when($digits !== '', fn ($x) => $x->orWhere('phone', 'like', "%{$digits}%")));
            })
            ->orderBy('id')
            ->paginate(25)
            ->withQueryString();

        return view('campaigns.show', compact('campaign', 'messages'));
    }

    public function refresh(Campaign $campaign, SmsDispatcher $dispatcher)
    {
        $error = $dispatcher->refreshDelivery($campaign);
        $error ? $this->flash("Delivery report not available yet: {$error}", 'warning') : $this->flash('Delivery status updated.');

        return back();
    }

    /** Re-send the messages that failed. */
    public function retry(Campaign $campaign, SmsDispatcher $dispatcher)
    {
        try {
            $n = $dispatcher->retryFailed($campaign);
        } catch (InsufficientCredits $e) {
            $this->flash($e->getMessage() . ' Buy more credits to retry.', 'error');

            return back();
        }
        $n ? $this->flash("Retried {$n} failed message(s).") : $this->flash('There are no failed messages to retry.', 'warning');

        return back();
    }

    public function sendNow(Campaign $campaign, SmsDispatcher $dispatcher)
    {
        abort_unless($campaign->status === 'scheduled', 422);
        $dispatcher->dispatch($campaign);
        $this->flash('Scheduled campaign sent now.');

        return back();
    }

    public function cancel(Campaign $campaign, SmsDispatcher $dispatcher)
    {
        abort_unless($campaign->status === 'scheduled', 422);
        $dispatcher->refundPending($campaign, 'Cancelled schedule');
        $campaign->update(['status' => 'cancelled']);
        $this->flash('Scheduled campaign cancelled. Your credits were returned.');

        return back();
    }

    public function destroy(Campaign $campaign)
    {
        abort_if($campaign->status === 'sending', 422);
        $campaign->delete();
        $this->flash('Campaign deleted.');

        return redirect()->route('campaigns.index');
    }

    public function export(Campaign $campaign)
    {
        return response()->streamDownload(function () use ($campaign) {
            $out = fopen('php://output', 'w');
            fputcsv($out, ['name', 'phone', 'status', 'parts', 'sent_at', 'error', 'message']);
            $campaign->messages()->orderBy('id')->chunk(500, function ($chunk) use ($out) {
                foreach ($chunk as $m) {
                    fputcsv($out, [$m->name, $m->phone, $m->status, $m->parts, $m->sent_at, $m->error, $m->body]);
                }
            });
            fclose($out);
        }, "campaign-{$campaign->id}.csv", ['Content-Type' => 'text/csv']);
    }
}
