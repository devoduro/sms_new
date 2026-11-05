<?php

namespace Database\Seeders;

use App\Models\SmsTemplate;
use App\Models\User;
use Illuminate\Database\Seeder;

class DatabaseSeeder extends Seeder
{
    public function run(): void
    {
        User::firstOrCreate(
            ['email' => env('ADMIN_EMAIL', 'admin@bulksms.test')],
            ['name' => 'Administrator', 'password' => env('ADMIN_PASSWORD', 'ChangeMe123!')]
        );

        if (SmsTemplate::count() === 0) {
            SmsTemplate::insert([
                ['title' => 'General notice', 'body' => 'Dear {name}, we would like to inform you that ', 'created_at' => now(), 'updated_at' => now()],
                ['title' => 'Reminder', 'body' => 'Hello {first_name}, this is a friendly reminder about ', 'created_at' => now(), 'updated_at' => now()],
                ['title' => 'Thank you', 'body' => 'Thank you {first_name} for your support. We appreciate you.', 'created_at' => now(), 'updated_at' => now()],
            ]);
        }
    }
}
