@extends('layouts.app')

@section('title', $store->name . ' | ' . $category->title)

@section('content')

    <!-- Offered Products -->
    <section class="pb-16 pt-4 dark:bg-black">
        <div class="container mx-auto px-4">

            <section
                class="header sticky top-[85px] bg-white p-6 mb-10
            flex justify-between flex-wrap items-center z-30 gap-4 rtl
            ">

                <div class="rtl sm:w-auto w-full flex gap-2">
                    <a href="{{ route('home') }}" class="text-sm">الرئيسية</a>

                    @if ($parent_category)
                        <a class="text-sm">🡠</a>
                        <a href="{{ route('categories.show', $parent_category->slug) }}" class="text-sm">
                            {{ $parent_category->title }}
                        </a>
                    @endif

                    <a class="text-sm">🡠</a>
                    <a href="" class="text-sm text-blue-600">
                        {{ $category->title }}
                    </a>
                </div>



            </section>
            @if (count($products) == 0)
                <div class="flex items-center justify-center">
                    <div class="p-8 rounded-lg text-center">
                        <svg xmlns="http://www.w3.org/2000/svg" class="h-24 w-24 text-gray-400 mb-4 mx-auto" fill="none"
                            viewBox="0 0 24 24" stroke="currentColor">
                            <path stroke-linecap="round" stroke-linejoin="round" stroke-width="2"
                                d="M9.172 16.172a4 4 0 015.656 0M9 10h.01M15 10h.01M21 12a9 9 0 11-18 0 9 9 0 0118 0z" />
                        </svg>
                        <h1 class="text-3xl font-bold text-gray-800 mb-4">عذراً، لم يتم العثور على منتجات</h1>
                        <p class="text-gray-600 mb-6">لم نتمكن من العثور على أي منتجات في هذه الفئة. يرجى المحاولة مرة أخرى
                            لاحقاً أو تصفح الفئات الأخرى.</p>
                        <a href="{{ route('products') }}"
                            class="bg-blue-500 hover:bg-blue-600 text-white font-bold py-2 px-4 rounded transition duration-300 ease-in-out">
                            العودة إلى المنتجات
                        </a>
                    </div>
                </div>
            @endif

            <section class="children_categories flex gap-6 mb-8 rtl">

                @if (count($children_categories) > 0)
                    @foreach ($children_categories as $category)
                        <a href="{{ route('categories.show', $category->slug) }}" class="px-6 py-2 rounded bg-[# F7F9F9]">
                            {{ $category->title }}
                        </a>
                    @endforeach
                @endif


            </section>


        </div>


        <main class="relative z-10 w-full max-w-4xl mx-auto">
            <div class="grid grid-cols-1 md:grid-cols-3 gap-8 p-2">
                @foreach ($products as $product)
                    <div class="bg-pink-50 rounded-lg overflow-hidden flex flex-col">
                        <a href="{{ route('products.show', $product->slug) }}" class="block p-1">
                            <img src="{{ $product->thumbnail }}" alt="{{ $product->name }}"
                                class="w-full h-64 bg-gray-50 object-cover rounded-md" loading='lazy'>
                        </a>
                        <div class="p-2 flex flex-col flex-1">
                            <a href="{{ route('products.show', $product->slug) }}" class="flex-1">
                                <h6 dir="{{ ho_get_text_direction($product->name) }}" class="text-md font-serif mb-2">
                                    {{ $product->name }}</h6>
                                <p class="text-gray-600 text-sm mb-2"
                                    dir="{{ ho_get_text_direction(ho_truncate_text($product->description, 120)) }}">
                                    {{ ho_truncate_text($product->description, 100) }}
                                </p>
                            </a>
                            <p class="font-bold text-lg rtl p-2">
                                {{ $product->discount_price ?? $product->price }}
                                {{ $store->abr_currency }}
                            </p>
                            <div class="w-full flex gap-2">
                                <a href="{{ route('checkout', ['product' => $product->slug]) }}"
                                    class="w-full inline-block border border-gray-900 text-gray-900 py-2 px-4 rounded-full hover:bg-gray-900
                                        hover:text-white transition-colors duration-300 text-center">
                                    شراء الان
                                </a>
                                <button data-product="{{ $product }}"
                                    class="add-to-cart inline-block
                                w-fit border border-gray-900 text-gray-900 py-2 px-4 rounded-full hover:bg-gray-900
                             hover:text-white transition-colors duration-300 text-center
                                ">
                                    <svg xmlns="http://www.w3.org/2000/svg" class="h-5 w-5" fill="none"
                                        viewBox="0 0 24 24" stroke="currentColor">
                                        <path stroke-linecap="round" stroke-linejoin="round" stroke-width="2"
                                            d="M3 3h2l.4 2M7 13h10l4-8H5.4M7 13L5.4 5M7 13l-2.293 2.293c-.63.63-.184 1.707.707 1.707H17m0 0a2 2 0 100 4 2 2 0 000-4zm-8 2a2 2 0 11-4 0 2 2 0 014 0z" />
                                    </svg>
                                </button>

                            </div>
                        </div>
                    </div>
                @endforeach
            </div>
        </main>

        <div class="mt-[50px] mx-auto rtl">
            {{-- {{ $products->links('pagination::simple-tailwind') }} --}}
        </div>

    </section>


@endsection
