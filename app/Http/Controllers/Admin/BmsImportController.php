<?php

namespace App\Http\Controllers\Admin;

use App\Http\Controllers\Controller;
use App\Models\Contact;
use App\Models\SenderId;
use App\Services\BmsImporter;
use App\Services\MNotifyClient;
use Illuminate\Http\Request;

/** Pull the existing BMS/mNotify account (groups, contacts, templates, sender IDs, history) into the owner's account. */
class BmsImportController extends Controller
{
    public function show(MNotifyClient $client)
    {
        return view('admin.import', [
            'hasKey' => $client->hasKey(),
            'balance' => $client->hasKey() ? $client->liveBalance() : null,
            'log' => session('import_log'),
            'known' => ['contacts' => Contact::count(), 'senders' => SenderId::where('user_id', auth()->id())->count()],
        ]);
    }

    public function run(Request $request, BmsImporter $importer, MNotifyClient $client)
    {
        $data = $request->validate([
            'contacts' => ['nullable', 'boolean'],
            'templates' => ['nullable', 'boolean'],
            'senders' => ['nullable', 'boolean'],
            'history_days' => ['nullable', 'integer', 'min:0', 'max:365'],
            'extra_senders' => ['nullable', 'string', 'max:500'],
        ]);
        if (!$client->hasKey()) {
            return back()->withErrors(['contacts' => 'Add your mNotify API key first (in .env or Settings).']);
        }

        $log = [];
        try {
            $stats = $importer->run($request->user(), [
                'contacts' => $request->boolean('contacts'),
                'templates' => $request->boolean('templates'),
                'senders' => $request->boolean('senders'),
                'history_days' => (int) ($data['history_days'] ?? 0),
                'extra_senders' => array_filter(array_map('trim', preg_split('/[,\n]+/', (string) ($data['extra_senders'] ?? '')))),
            ], function (string $line) use (&$log) {
                $log[] = $line;
            });
        } catch (\Throwable $e) {
            return back()->withInput()->with('import_log', $log)->withErrors(['contacts' => 'Import stopped: ' . $e->getMessage()]);
        }

        $this->flash('Import finished: ' . collect($stats)->map(fn ($v, $k) => str_replace('_', ' ', $k) . " {$v}")->implode(', ') . '.');

        return redirect()->route('admin.import')->with('import_log', $log);
    }
}
