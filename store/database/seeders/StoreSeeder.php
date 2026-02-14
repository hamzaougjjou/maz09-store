<?php
namespace Database\Seeders;

use Illuminate\Database\Seeder;
use Illuminate\Support\Facades\DB;
use Illuminate\Support\Facades\Validator;

class StoreSeeder extends Seeder
{
    public function run()
    {

        // التحقق مما إذا كان المتجر موجودًا بالفعل
        $existingStore = DB::table('stores')->where('id', 1)->first();

        if (!$existingStore) {

            $this->command->info("Please enter store information:");

            // جمع بيانات الإدخال من المستخدم
            $name = $this->command->ask("Store Name (Required) :");
            $phone = $this->command->ask("Phone (Required) :");
            $email = $this->command->ask("Email (Required) :");

            $currency = $this->command->ask("full Currency (Required) :");
            $abr_currency = $this->command->ask("Curency code (Required) :");

            $address = $this->command->ask("Address (Optional) :");
            $whatsapp = $this->command->ask("WhatsApp (Optional) :");
            $facebook = $this->command->ask("Facebook URL (Optional) :");
            $twitter = $this->command->ask("Twitter URL (Optional) :");
            $instagram = $this->command->ask("Instagram URL (Optional) :");
            $tiktok = $this->command->ask("TikTok URL (Optional) :");
            $linkedin = $this->command->ask("LinkedIn URL (Optional) :");
            $about = $this->command->ask("About Store (Optional) :");

            // التحقق من صحة البيانات المطلوبة
            $validator = Validator::make([
                'name' => $name,
                'phone' => $phone,
                'email' => $email,
            ], [
                'name' => 'required|string|max:255',
                'phone' => 'required|string|max:20',
                'email' => 'required|email|unique:stores,email',
            ]);

            if ($validator->fails()) {
                $this->command->error("Invalid input! Please try again.");
                return;
            }


            DB::table('stores')->insert([
                'id' => 1,
                'name' => $name,
                'phone' => $phone,
                'email' => $email,
                'address' => $address,
                'currency' => $currency,
                'abr_currency' => $abr_currency,
                'whatsapp' => $whatsapp,
                'facebook' => $facebook,
                'twitter' => $twitter,
                'instagram' => $instagram,
                'tiktok' => $tiktok,
                'linkedin' => $linkedin,
                'about' => $about,
            ]);
            $this->command->info("✅ Store created successfully!");
        } else {
            $this->command->warn("⚠️ Store already exists, you can update data from admin dashboard");
        }
    }
}
