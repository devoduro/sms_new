<?php

namespace Database\Seeders;

use App\Models\Bundle;
use App\Models\User;
use Illuminate\Database\Seeder;

class DatabaseSeeder extends Seeder
{
    public function run(): void
    {
        // The account owner. Everyone who registers later is a regular user.
        $admin = User::firstOrCreate(
            ['email' => env('ADMIN_EMAIL', 'admin@bulksms.test')],
            ['name' => 'Administrator', 'password' => env('ADMIN_PASSWORD', 'ChangeMe123!')]
        );
        $admin->forceFill(['role' => User::ROLE_ADMIN])->save();

        // Example bundles: change the names, credits and prices in Admin > Bundles.
        if (Bundle::count() === 0) {
            foreach ([['Starter', 200, 12], ['Standard', 1000, 55], ['Business', 5000, 250]] as $i => [$name, $credits, $price]) {
                Bundle::create(['name' => $name, 'credits' => $credits, 'price' => $price, 'sort' => $i, 'is_active' => true]);
            }
        }
    }
}
