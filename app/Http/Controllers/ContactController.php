<?php

namespace App\Http\Controllers;

use App\Models\Contact;
use App\Models\ContactGroup;
use App\Services\ContactImporter;
use App\Services\SpreadsheetReader;
use App\Support\Phone;
use Illuminate\Http\Request;
use Illuminate\Validation\Rule;

class ContactController extends Controller
{
    private function filtered(Request $request)
    {
        return Contact::query()
            ->search($request->query('q'))
            ->when($request->query('group'), fn ($q, $g) => $q->whereHas('groups', fn ($w) => $w->where('contact_groups.id', $g)))
            ->when($request->query('status') === 'opted_out', fn ($q) => $q->where('is_opted_out', true))
            ->when($request->query('status') === 'active', fn ($q) => $q->where('is_opted_out', false));
    }

    public function index(Request $request)
    {
        return view('contacts.index', [
            'contacts' => $this->filtered($request)->with('groups')->orderBy('name')->orderBy('phone')->paginate(25)->withQueryString(),
            'groups' => ContactGroup::orderBy('name')->get(),
            'total' => Contact::count(),
        ]);
    }

    private function rules(?Contact $contact = null): array
    {
        return [
            'name' => ['nullable', 'string', 'max:255'],
            'phone' => ['required', 'string', 'max:30'],
            'email' => ['nullable', 'email', 'max:255'],
            'custom1' => ['nullable', 'string', 'max:255'],
            'custom2' => ['nullable', 'string', 'max:255'],
            'group_ids' => ['nullable', 'array'],
            'group_ids.*' => ['integer', Rule::exists('contact_groups', 'id')->where('user_id', auth()->id())],
        ];
    }

    public function store(Request $request)
    {
        $data = $request->validate($this->rules());
        $phone = Phone::normalize($data['phone']);
        if (!$phone) {
            return back()->withInput()->withErrors(['phone' => 'Enter a valid phone number, e.g. 0241234567.']);
        }
        if (Contact::where('phone', $phone)->exists()) {
            return back()->withInput()->withErrors(['phone' => 'A contact with this number already exists.']);
        }

        $contact = Contact::create(['phone' => $phone, 'source' => 'manual'] + collect($data)->only(['name', 'email', 'custom1', 'custom2'])->all());
        $contact->groups()->sync($data['group_ids'] ?? []);
        $this->flash('Contact added.');

        return back();
    }

    public function update(Request $request, Contact $contact)
    {
        $data = $request->validate($this->rules($contact));
        $phone = Phone::normalize($data['phone']);
        if (!$phone) {
            return back()->withInput()->withErrors(['phone' => 'Enter a valid phone number, e.g. 0241234567.']);
        }
        if (Contact::where('phone', $phone)->where('id', '!=', $contact->id)->exists()) {
            return back()->withInput()->withErrors(['phone' => 'Another contact already has this number.']);
        }

        $contact->update(['phone' => $phone] + collect($data)->only(['name', 'email', 'custom1', 'custom2'])->all());
        $contact->groups()->sync($data['group_ids'] ?? []);
        $this->flash('Contact updated.');

        return back();
    }

    public function destroy(Contact $contact)
    {
        $contact->delete();
        $this->flash('Contact deleted.');

        return back();
    }

    public function bulk(Request $request)
    {
        $data = $request->validate([
            'ids' => ['required', 'array', 'min:1'],
            'ids.*' => ['integer'],
            'action' => ['required', Rule::in(['delete', 'add_group', 'remove_group', 'opt_out', 'opt_in'])],
            'group_id' => ['nullable', 'required_if:action,add_group,remove_group', Rule::exists('contact_groups', 'id')->where('user_id', auth()->id())],
        ]);

        $contacts = Contact::whereIn('id', $data['ids']);
        $n = $contacts->count();

        match ($data['action']) {
            'delete' => $contacts->delete(),
            'opt_out' => $contacts->update(['is_opted_out' => true]),
            'opt_in' => $contacts->update(['is_opted_out' => false]),
            'add_group' => ContactGroup::find($data['group_id'])->contacts()->syncWithoutDetaching($data['ids']),
            'remove_group' => ContactGroup::find($data['group_id'])->contacts()->detach($data['ids']),
        };

        $this->flash("{$n} contact(s) updated.");

        return back();
    }

    public function export(Request $request)
    {
        $query = $this->filtered($request)->with('groups')->orderBy('name');

        return response()->streamDownload(function () use ($query) {
            $out = fopen('php://output', 'w');
            fputcsv($out, ['name', 'phone', 'email', 'custom1', 'custom2', 'groups', 'opted_out']);
            $query->chunk(500, function ($chunk) use ($out) {
                foreach ($chunk as $c) {
                    fputcsv($out, [$c->name, '0' . substr($c->phone, 3), $c->email, $c->custom1, $c->custom2, $c->groups->pluck('name')->implode('; '), $c->is_opted_out ? 'yes' : 'no']);
                }
            });
            fclose($out);
        }, 'contacts-' . now()->format('Ymd') . '.csv', ['Content-Type' => 'text/csv']);
    }

    public function importForm()
    {
        return view('contacts.import', ['groups' => ContactGroup::orderBy('name')->get()]);
    }

    public function sample()
    {
        $csv = "name,phone,email,group,custom1,custom2\nKofi Mensah,0241234567,kofi@example.com,Customers,Accra,\nAma Boateng,0201234567,,Customers,Kumasi,\n";

        return response($csv, 200, ['Content-Type' => 'text/csv', 'Content-Disposition' => 'attachment; filename="contacts-sample.csv"']);
    }

    public function import(Request $request, ContactImporter $importer)
    {
        $request->validate([
            'file' => ['required', 'file', 'mimes:csv,txt,xlsx,xls', 'max:10240'],
            'group_ids' => ['nullable', 'array'],
            'group_ids.*' => ['integer', Rule::exists('contact_groups', 'id')->where('user_id', auth()->id())],
            'new_group' => ['nullable', 'string', 'max:100'],
        ]);

        try {
            $parsed = SpreadsheetReader::read($request->file('file')->getRealPath());
        } catch (\Throwable $e) {
            return back()->withErrors(['file' => 'Could not read that file. Save it as .xlsx or .csv and try again.']);
        }

        $guess = SpreadsheetReader::guessColumns($parsed['headers']);
        if (!$guess['phone']) {
            return back()->withErrors(['file' => 'No phone column found. Name a column "phone" (or "mobile" / "number").']);
        }
        $col = fn (array $needles) => collect($parsed['headers'])->first(fn ($h) => in_array(strtolower($h), $needles, true));
        $groupCol = $col(['group', 'groups']);
        $c1 = $col(['custom1', 'custom 1']);
        $c2 = $col(['custom2', 'custom 2']);

        $groupIds = $request->input('group_ids', []);
        if (filled($request->input('new_group'))) {
            $groupIds[] = ContactGroup::firstOrCreate(['name' => trim($request->input('new_group'))])->id;
        }

        $groupCache = [];
        $records = (function () use ($parsed, $guess, $groupCol, $c1, $c2, &$groupCache) {
            foreach ($parsed['rows'] as $row) {
                $groups = [];
                foreach (preg_split('/[;|]/', (string) ($groupCol ? $row[$groupCol] : '')) as $g) {
                    $g = trim($g);
                    if ($g !== '') {
                        $groups[] = $groupCache[$g] ??= ContactGroup::firstOrCreate(['name' => $g])->id;
                    }
                }
                yield [
                    'phone' => $row[$guess['phone']] ?? null,
                    'name' => $guess['name'] ? ($row[$guess['name']] ?? null) : null,
                    'email' => $guess['email'] ? ($row[$guess['email']] ?? null) : null,
                    'custom1' => $c1 ? ($row[$c1] ?? null) : null,
                    'custom2' => $c2 ? ($row[$c2] ?? null) : null,
                    'groups' => $groups,
                ];
            }
        })();

        $stats = $importer->import($records, array_map('intval', $groupIds));
        $this->flash("Import finished: {$stats['created']} added, {$stats['updated']} updated, {$stats['invalid']} skipped (invalid number).");

        return redirect()->route('contacts.index');
    }
}
