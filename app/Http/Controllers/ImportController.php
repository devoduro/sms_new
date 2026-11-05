<?php

namespace App\Http\Controllers;

use App\Models\Setting;
use App\Services\ContactImporter;
use App\Services\SchoolImporter;
use Illuminate\Http\Request;

class ImportController extends Controller
{
    public function school(Request $request, SchoolImporter $school)
    {
        $database = $request->query('database') ?: Setting::get('school_database', config('database.connections.school.database'));
        $school->useDatabase($database);

        $error = $school->check();

        return view('contacts.import-school', [
            'database' => $database,
            'databases' => $school->candidateDatabases(),
            'error' => $error,
            'preview' => $error ? [] : $school->preview(array_keys(SchoolImporter::SOURCES)),
            'sources' => SchoolImporter::SOURCES,
        ]);
    }

    public function runSchool(Request $request, SchoolImporter $school, ContactImporter $importer)
    {
        $data = $request->validate([
            'database' => ['required', 'string', 'max:64', 'regex:/^[A-Za-z0-9_]+$/'],
            'sources' => ['required', 'array', 'min:1'],
            'sources.*' => ['in:' . implode(',', array_keys(SchoolImporter::SOURCES))],
        ], ['sources.required' => 'Tick at least one kind of contact to import.']);

        $school->useDatabase($data['database']);
        if ($error = $school->check()) {
            return back()->withInput()->withErrors(['database' => $error]);
        }

        set_time_limit(0);
        $stats = $school->import($data['sources'], $request->boolean('split_by_class'), $importer);
        Setting::put('school_database', $data['database']);

        $skipped = $stats['invalid'] ? " {$stats['invalid']} record(s) had no usable phone number." : '';
        $this->flash("Imported {$stats['created']} new and updated {$stats['updated']} existing contact(s) into " . count($stats['groups']) . " group(s)." . $skipped, $stats['created'] + $stats['updated'] ? 'success' : 'warning');

        return redirect()->route('contacts.index');
    }
}
