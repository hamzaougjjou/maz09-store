<?php

namespace Database\Seeders;

use Illuminate\Database\Seeder;
use Illuminate\Support\Facades\DB;

class ShippingSeeder extends Seeder
{
    public function run(): void
    {

        // التحقق مما إذا كان المتجر موجودًا بالفعل
        $existingShipping = DB::table('stores')->where('id', 1)->first();

        if (!$existingShipping) {
            $this->command->info("Let's add a new shipping information.");

            $price = $this->command->ask("Enter shipping price (default: 0)", 0);
            $estimated_delivery_days = $this->command->ask("Enter estimated delivery days (default: 2)", 2);

            DB::table('shippings')->insert([
                'id' => 1,
                'price' => $price,
                'estimated_delivery_days' => $estimated_delivery_days,
                'created_at' => now(),
                'updated_at' => NULL,
            ]);

            $this->command->info("Shipping information added successfully!");
        } else {
            $this->command->warn("⚠️ Shipping info already exists, you can update data from admin dashboard");
        }

    }
}
