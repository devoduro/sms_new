<?php

namespace App\Http\Controllers;

use App\Models\ContactGroup;
use Illuminate\Http\Request;
use Illuminate\Validation\Rule;

class GroupController extends Controller
{
    public function index()
    {
        return view('groups.index', ['groups' => ContactGroup::withCount('contacts')->orderBy('name')->get()]);
    }

    public function store(Request $request)
    {
        $data = $request->validate([
            'name' => ['required', 'string', 'max:100', Rule::unique('contact_groups', 'name')->where('user_id', auth()->id())],
            'description' => ['nullable', 'string', 'max:255'],
        ]);
        ContactGroup::create($data);
        $this->flash('Group created.');

        return back();
    }

    public function update(Request $request, ContactGroup $group)
    {
        $data = $request->validate([
            'name' => ['required', 'string', 'max:100', Rule::unique('contact_groups', 'name')->where('user_id', auth()->id())->ignore($group->id)],
            'description' => ['nullable', 'string', 'max:255'],
        ]);
        $group->update($data);
        $this->flash('Group updated.');

        return back();
    }

    public function destroy(ContactGroup $group)
    {
        $group->delete(); // contacts stay; only the membership goes
        $this->flash('Group deleted. Its contacts were kept.');

        return back();
    }
}
