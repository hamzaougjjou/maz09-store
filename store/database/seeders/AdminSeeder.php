<?php

namespace Database\Seeders;

use Illuminate\Database\Seeder;
use Illuminate\Support\Facades\DB;
use Illuminate\Support\Facades\Hash;
use Illuminate\Support\Facades\Validator;

class AdminSeeder extends Seeder
{
    public function run()
    {
        $this->command->info("Create a new Admin account :");

        $firstName = $this->command->ask("first name : ");
        $lastName = $this->command->ask("last name");
        $email = $this->command->ask("Email Adress :");
        $password = $this->command->secret("Password :");
        $password_confiramation = $this->command->secret("Confirm your Password :");

        // تحقق من صحة البيانات
        $validator = Validator::make([
            'first_name' => $firstName,
            'last_name' => $lastName,
            'email' => $email,
            'password' => $password,
            'password_confirmation' => $password_confiramation,
        ], [
            'first_name' => 'required|string|max:255',
            'last_name' => 'required|string|max:255',
            'email' => 'required|email|unique:users,email',
            'password' => 'required|min:6|confirmed'
        ]);


        if ($validator->fails()) {
            $this->command->error("Error tray again by runing : php artisan make:seeder AdminSeeder");
            return;
        }

        // إدخال بيانات المسؤول في قاعدة البيانات
        DB::table('users')->insert([
            'first_name' => $firstName,
            'last_name' => $lastName,
            'email' => $email,
            'password' => Hash::make($password),
            'role' => 'admin',
            'created_at' => now(),
            'updated_at' => NULL,
        ]);

        $dashboardUrl = config('app.dashboard_url'); // ✅ استخدام الرابط المخزن
        $this->command->info("Admin account created " , );
        $this->command->warn("you can login into admin dashboard using this account ,in this Link :  $dashboardUrl");
    }
}
