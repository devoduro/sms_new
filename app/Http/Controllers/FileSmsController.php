<?php

namespace App\Http\Controllers;

use App\Models\SenderId;
use App\Services\InsufficientCredits;
use App\Services\SenderVerifier;
use App\Services\MNotifyClient;
use App\Services\SmsDispatcher;
use App\Services\SpreadsheetReader;
use App\Support\Phone;
use App\Support\Sms;
use Illuminate\Http\Request;
use Illuminate\Support\Carbon;
use Illuminate\Support\Facades\Storage;
use Illuminate\Support\Str;

/** "Excel SMS": one personalised message per spreadsheet row. */
class FileSmsController extends Controller
{
    public function create()
    {
        return view('send.file-upload');
    }

    public function sample()
    {
        $csv = "phone,name,message,balance\n0241234567,Kofi Mensah,,GHS 150\n0201234567,Ama Boateng,,GHS 0\n";

        return response($csv, 200, ['Content-Type' => 'text/csv', 'Content-Disposition' => 'attachment; filename="sms-sample.csv"']);
    }

    public function upload(Request $request)
    {
        $request->validate(['file' => ['required', 'file', 'mimes:csv,txt,xlsx,xls', 'max:10240']]);

        try {
            $parsed = SpreadsheetReader::read($request->file('file')->getRealPath());
        } catch (\Throwable $e) {
            return back()->withErrors(['file' => 'Could not read that file. Save it as .xlsx or .csv and try again.']);
        }
        if (!$parsed['rows']) {
            return back()->withErrors(['file' => 'The file has no data rows.']);
        }

        $token = Str::random(32);
        Storage::disk('local')->put("uploads/{$token}.json", json_encode($parsed + ['name' => $request->file('file')->getClientOriginalName()]));

        return redirect()->route('file-sms.review', $token);
    }

    private function load(string $token): array
    {
        abort_unless(Storage::disk('local')->exists("uploads/{$token}.json"), 404);

        return json_decode(Storage::disk('local')->get("uploads/{$token}.json"), true);
    }

    public function review(string $token)
    {
        $file = $this->load($token);

        return view('send.file-review', [
            'token' => $token,
            'file' => $file,
            'guess' => SpreadsheetReader::guessColumns($file['headers']),
            'senders' => SenderId::approved()->visibleTo(auth()->user())->orderByDesc('is_default')->orderBy('name')->get(),
            'preview' => array_slice($file['rows'], 0, 5),
        ]);
    }

    public function send(Request $request, string $token, SmsDispatcher $dispatcher, MNotifyClient $client, SenderVerifier $verifier)
    {
        $file = $this->load($token);

        $data = $request->validate([
            'name' => ['nullable', 'string', 'max:120'],
            'phone_column' => ['required', 'string'],
            'message_mode' => ['required', 'in:column,template'],
            'message_column' => ['nullable', 'required_if:message_mode,column', 'string'],
            'template' => ['nullable', 'required_if:message_mode,template', 'string', 'max:5000'],
            'sender_id' => ['required', 'string'],
            'schedule' => ['nullable', 'boolean'],
            'scheduled_at' => ['nullable', 'required_if:schedule,1', 'date'],
        ]);

        foreach (['phone_column', 'message_column'] as $col) {
            if (!empty($data[$col]) && !in_array($data[$col], $file['headers'], true)) {
                return back()->withInput()->withErrors([$col => 'That column is not in the file.']);
            }
        }

        $sender = SenderId::approved()->visibleTo($request->user())->where('name', $data['sender_id'])->first();
        if (!$sender) {
            return back()->withInput()->withErrors(['sender_id' => 'Choose one of your approved sender IDs.']);
        }
        if ($problem = $verifier->problem($sender)) {
            return back()->withInput()->withErrors(['sender_id' => $problem]);
        }

        $scheduleAt = $request->boolean('schedule') ? Carbon::parse($data['scheduled_at']) : null;
        if ($scheduleAt && $scheduleAt->lt(now()->addMinute())) {
            return back()->withInput()->withErrors(['scheduled_at' => 'Pick a time at least a minute from now.']);
        }

        $nameCol = $request->input('name_column');
        $rows = collect();
        $seen = [];
        $invalid = 0;
        $empty = 0;

        foreach ($file['rows'] as $row) {
            $phone = Phone::normalize($row[$data['phone_column']] ?? null);
            if (!$phone) {
                $invalid++;
                continue;
            }
            $body = $data['message_mode'] === 'column'
                ? trim($row[$data['message_column']] ?? '')
                : Sms::render($data['template'], $row + ['phone' => Phone::pretty($phone)]);
            if ($body === '') {
                $empty++;
                continue;
            }
            // The same number with the same text twice would just double-charge; different texts are kept.
            $key = $phone . '|' . md5($body);
            if (isset($seen[$key])) {
                continue;
            }
            $seen[$key] = true;
            $rows->push(['phone' => $phone, 'name' => $nameCol ? ($row[$nameCol] ?? null) : null, 'body' => $body, 'contact_id' => null]);
        }

        if ($rows->isEmpty()) {
            return back()->withInput()->withErrors(['phone_column' => 'No sendable rows: check the phone and message columns.']);
        }

        $tooLong = $rows->filter(fn ($r) => Sms::parts($r['body']) > Sms::MAX_PARTS)->count();
        if ($tooLong) {
            return back()->withInput()->withErrors(['template' => "{$tooLong} message(s) are longer than " . Sms::MAX_PARTS . ' SMS parts.']);
        }

        try {
            $campaign = $dispatcher->createCampaign([
                'name' => ($data['name'] ?? null) ?: 'File SMS: ' . Str::limit($file['name'], 60),
                'type' => 'file',
                'sender_id' => $data['sender_id'],
                'message' => $data['message_mode'] === 'template' ? $data['template'] : null,
            ], $rows, $scheduleAt);
        } catch (InsufficientCredits $e) {
            return back()->withInput()->withErrors(['phone_column' => $e->getMessage() . ' Buy more credits and try again.']);
        }

        Storage::disk('local')->delete("uploads/{$token}.json");

        $skipped = $invalid + $empty;
        $extra = $skipped ? " {$skipped} row(s) skipped (invalid number or empty message)." : '';

        if ($scheduleAt) {
            $this->flash("Scheduled for {$scheduleAt->format('d M Y, H:i')} to {$rows->count()} recipient(s)." . $extra . $this->creditNote($campaign));

            return redirect()->route('campaigns.show', $campaign);
        }

        $dispatcher->dispatch($campaign);
        $campaign->refresh();
        $note = $client->isSandbox() ? ' (sandbox: nothing was actually sent)' : '';
        $this->flash(
            ($campaign->status === 'failed'
                ? 'Sending failed: ' . rtrim($campaign->error ?: 'unknown error', '.') . '.'
                : "Sent to {$campaign->submitted_count} of {$campaign->total_recipients} recipient(s){$note}." . $extra) . $this->creditNote($campaign),
            $campaign->status === 'completed' ? 'success' : ($campaign->status === 'failed' ? 'error' : 'warning')
        );

        return redirect()->route('campaigns.show', $campaign);
    }
}
