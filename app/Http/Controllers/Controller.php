<?php

namespace App\Http\Controllers;

abstract class Controller
{
    protected function flash(string $message, string $type = 'success')
    {
        session()->flash('toast', ['type' => $type, 'message' => $message]);
    }
}
