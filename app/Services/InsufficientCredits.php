<?php

namespace App\Services;

class InsufficientCredits extends \RuntimeException
{
    public function __construct(public int $needed, public int $available)
    {
        parent::__construct("Not enough SMS credits: this needs {$needed} but you have {$available}.");
    }
}
