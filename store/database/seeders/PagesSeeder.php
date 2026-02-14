<?php
namespace Database\Seeders;

use Illuminate\Database\Seeder;
use Illuminate\Support\Facades\DB;

class PagesSeeder extends Seeder
{
    public function run()
    {
        DB::table('pages')->insert([
            [
                'title' => 'الأسئلة الشائعة',
                'slug' => 'faqs',
                'content' => '<h1>الأسئلة الشائعة</h1><p>هنا يمكنك العثور على الأسئلة الأكثر شيوعًا...</p>',
                'is_static' => true,
            ],
            [
                'title' => 'سياسة الخصوصية',
                'slug' => 'privacy-policy',
                'content' => '<h1>سياسة الخصوصية</h1><p>كيف نحمي بياناتك الشخصية...</p>',
                'is_static' => true,
            ],
            [
                'title' => 'سياسة الإرجاع',
                'slug' => 'return-policy',
                'content' => '<h1>سياسة الإرجاع</h1><p>يمكنك إرجاع المنتج خلال 14 يومًا...</p>',
                'is_static' => true,
            ],
            [
                'title' => 'من نحن',
                'slug' => 'about-us',
                'content' => '<h1>من نحن</h1><p>نحن متجر متخصص في...</p>',
                'is_static' => true,
            ],
            [
                'title' => 'طريقة الدفع',
                'slug' => 'payment-methods',
                'content' => '<h1>طريقة الدفع</h1><p>نقبل جميع وسائل الدفع المتاحة...</p>',
                'is_static' => true,
            ],
            [
                'title' => 'دليل المستخدم',
                'slug' => 'user-guide',
                'content' => '<h1>دليل المستخدم</h1><p>كيفية استخدام المتجر وشراء المنتجات...</p>',
                'is_static' => true,
            ],
            [
                'title' => 'التوصيل',
                'slug' => 'shipping',
                'content' => '<h1><h1>التوصيل</p></p>',
                'is_static' => true,
            ]
        ]);
    }
}
