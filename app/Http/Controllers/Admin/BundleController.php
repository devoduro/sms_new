<?php

namespace App\Http\Controllers\Admin;

use App\Http\Controllers\Controller;
use App\Models\Bundle;
use App\Models\Order;
use Illuminate\Http\Request;

class BundleController extends Controller
{
    public function index()
    {
        return view('admin.bundles', ['bundles' => Bundle::orderBy('sort')->orderBy('price')->get()]);
    }

    private function rules(): array
    {
        return [
            'name' => ['required', 'string', 'max:80'],
            'credits' => ['required', 'integer', 'min:1', 'max:10000000'],
            'price' => ['required', 'numeric', 'min:0.1', 'max:1000000'],
            'sort' => ['nullable', 'integer', 'min:0', 'max:1000'],
            'is_active' => ['nullable', 'boolean'],
        ];
    }

    public function store(Request $request)
    {
        $data = $request->validate($this->rules());
        Bundle::create(['sort' => 0, 'is_active' => $request->boolean('is_active', true)] + collect($data)->except('is_active')->all());
        $this->flash('Bundle created.');

        return back();
    }

    public function update(Request $request, Bundle $bundle)
    {
        $data = $request->validate($this->rules());
        $bundle->update(['is_active' => $request->boolean('is_active'), 'sort' => $data['sort'] ?? 0] + collect($data)->except(['is_active', 'sort'])->all());
        $this->flash('Bundle updated. Existing orders keep the price they were placed at.');

        return back();
    }

    public function destroy(Bundle $bundle)
    {
        if (Order::where('bundle_id', $bundle->id)->exists()) {
            $bundle->update(['is_active' => false]);
            $this->flash('This bundle has orders, so it was hidden from customers instead of deleted.');
        } else {
            $bundle->delete();
            $this->flash('Bundle deleted.');
        }

        return back();
    }
}
