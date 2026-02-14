<section id="offers" class="container mx-auto px-4 py-8 max-w-7xl">

    <!-- Header Section -->
    <div class="text-center mb-8">
        <h3 class="text-3xl font-bold text-gray-800 mb-4">
            العروض والخصومات الحصرية
        </h3>
        <p class="text-lg text-gray-600 max-w-2xl mx-auto">
            لا تفوت فرصة الحصول على أفضل الصفقات! تصفح قسم العروض والخصومات واستفد من تخفيضات كبيرة على مجموعة واسعة من
            المنتجات.
        </p>
    </div>

    <section class="py-10">
        <div class="container mx-auto px-2">

            <div
                class="grid grid-cols-2 sm:grid-cols-2 md:grid-cols-3 lg:grid-cols-4 xl:grid-cols-5 gap-3 sm:gap-4 md:gap-6">

                @foreach ($offers as $product)
                    <div class="bg-white rounded-lg overflow-hidden flex flex-col shadow-sm hover:shadow-md transition">

                        <!-- Image -->
                        <a href="{{ route('products.show', $product->slug) }}" class="block p-1 relative">
                            <img src="{{ $product->thumbnail }}" alt="{{ $product->name }}"
                                class="w-full h-40 sm:h-48 md:h-56 lg:h-64 object-cover rounded-md bg-gray-50"
                                loading="lazy">

                            @if ($product->discount_price)
                                <span
                                    class="absolute top-2 right-2 bg-red-500 text-white text-[10px] sm:text-xs px-1.5 py-0.5 rounded">
                                    خصم
                                </span>
                            @endif
                        </a>

                        <!-- Body -->
                        <div class="p-2 flex flex-col flex-1 h-full">

                            <a href="{{ route('products.show', $product->slug) }}" 
                                class="flex-1 block">

                                <h6 dir="{{ ho_get_text_direction($product->name) }}"
                                    class="text-sm sm:text-md font-serif mb-1">
                                    {{ $product->name }}
                                </h6>

                                <p class="text-gray-600 text-[10px] sm:text-sm mb-2"
                                    dir="{{ ho_get_text_direction(ho_truncate_text($product->description, 120)) }}">
                                    {{ ho_truncate_text($product->description, 100) }}
                                </p>
                            </a>

                            <!-- Price -->
                            <div class="flex items-center gap-2 py-1">
                                @if ($product->discount_price)
                                    <span class="text-green-600 font-bold text-sm sm:text-lg">
                                        {{ $product->discount_price }} {{ $store->currency }}
                                    </span>
                                    <span class="text-gray-500 line-through text-[10px] sm:text-xs">
                                        {{ $product->price }} {{ $store->currency }}
                                    </span>
                                @else
                                    <span class="text-green-600 font-bold text-sm sm:text-lg">
                                        {{ $product->price }} {{ $store->currency }}
                                    </span>
                                @endif
                            </div>

                            <!-- Buttons -->
                            <div class="w-full flex gap-2 mt-auto">

                                <a href="{{ route('checkout', ['product' => $product->slug]) }}"
                                    class="w-full inline-block border border-gray-900 text-gray-900 py-1.5 sm:py-2
                                     px-2 sm:px-4 rounded-full text-xs text-center sm:text-sm hover:bg-gray-900
                                      hover:text-white transition">
                                    شراء الان
                                </a>

                                <button data-product="{{ $product }}"
                                    class="add-to-cart inline-flex items-center justify-center border border-gray-900 text-gray-900 
                                               py-1.5 sm:py-2 px-2 sm:px-4 rounded-full text-xs sm:text-sm hover:bg-gray-900 hover:text-white transition">

                                    <svg xmlns="http://www.w3.org/2000/svg" class="h-4 w-4 sm:h-5 sm:w-5" fill="none"
                                        viewBox="0 0 24 24" stroke="currentColor">
                                        <path stroke-linecap="round" stroke-linejoin="round" stroke-width="2" d="M3 3h2l.4 2M7 13h10l4-8H5.4M7 13L5.4 5M7 13l-2.293 2.293c-.63.63-.184 1.707.707 1.707H17m0
                                                0a2 2 0 100 4 2 2 0 000-4zm-8 2a2 2 0 11-4 0 2 2 0 014 0z" />
                                    </svg>
                                </button>

                            </div>
                        </div>
                    </div>
                @endforeach
            </div>

            <a href="{{ route('products') }}"
                class="block w-fit mx-auto mt-6 bg-green-600 text-white px-4 md:px-6 py-2 md:py-3 rounded-lg hover:bg-green-700  
                       transition text-sm md:text-base">
                عرض جميع المنتجات
            </a>

        </div>
    </section>

</section>
