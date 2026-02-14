@extends('layouts.app')
@section('content')
    <section class="font-arabic bg-gray-50">

        <!-- Hero -->
        @include('home.slider')

        <!-- Categories Section -->
        @if (count($global_categories) > 0)
            @include('home.categories')
        @endif

         <!-- Newsletter -->
        @include('home.featured-products')

        <!-- Sustainability Section -->
        <section class="py-8 md:py-16 bg-green-50">
            <div class="container mx-auto px-4">
                <div class="flex flex-col lg:flex-row items-start gap-8 lg:gap-12">
                    <div class="flex-1 order-2 lg:order-1 max-w-[500px]">
                        <img src="http://127.0.0.1:8000/storage/images/products/pzUTGnfYLpBjwpFu4Fx40ZOQmjUOItkfDzAPQQGJ.jpg" 
                        alt="منتجات طبيعية"
                            class="rounded-lg shadow-sm w-full h-auto">
                    </div>

                    <div class="flex-1 order-1 lg:order-2 text-center lg:text-right">
                        <span class="text-green-600 font-medium text-sm md:text-base">مرحباً بكم في Herboristerie El
                            Baraka</span>
                        <h3 class="text-2xl md:text-3xl font-bold text-gray-800 mt-2 mb-4">
                            التزامنا بالجودة والطبيعة
                        </h3>
                        <p class="text-gray-600 mb-6 text-sm md:text-base">
                            نحن ملتزمون بتقديم أفضل المنتجات الطبيعية المغربية الأصيلة. جميع منتجاتنا مصنوعة من أعشاب طبيعية
                            100% ومعتمدة عضوياً لضمان أعلى جودة لعملائنا الكرام.
                        </p>
                        <button
                            class="bg-green-600 text-white px-4 md:px-6 py-2 md:py-3 rounded-lg hover:bg-green-700 transition-colors text-sm md:text-base">
                            اقرأ المزيد
                        </button>
                    </div>
                </div>
            </div>
        </section>

        <!-- Popular Products -->
        @include('home.offers')

      
        <!-- features -->
        @include('home.features')
      
        <!-- Newsletter -->
        @include('home.newsletter')

    </section>
@endsection
