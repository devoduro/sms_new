<?php

namespace App\Http\Controllers;

use App\Models\SmsTemplate;
use App\Support\SmsLibrary;
use Illuminate\Http\Request;

class TemplateController extends Controller
{
    public function index(Request $request)
    {
        $library = SmsLibrary::categories($request->user()->isAdmin());
        $tab = $request->query('tab');

        return view('templates.index', [
            'templates' => SmsTemplate::orderBy('title')->get(),
            'library' => $library,
            'tab' => is_string($tab) && isset($library[$tab]) ? $tab : null,
        ]);
    }

    private function rules(): array
    {
        return ['title' => ['required', 'string', 'max:120'], 'body' => ['required', 'string', 'max:2000']];
    }

    public function store(Request $request)
    {
        SmsTemplate::create($request->validate($this->rules()));
        $this->flash('Template saved.');

        return back();
    }

    public function update(Request $request, SmsTemplate $template)
    {
        $template->update($request->validate($this->rules()));
        $this->flash('Template updated.');

        return back();
    }

    public function destroy(SmsTemplate $template)
    {
        $template->delete();
        $this->flash('Template deleted.');

        return back();
    }
}
