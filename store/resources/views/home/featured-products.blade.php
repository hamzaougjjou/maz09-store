<section class="py-16 bg-white">
    <div class="mx-auto px-4">

        <h1 class="text-2xl font-bold text-green-700 text-center">المنتجات المميزة</h1>
        <p class="text-center max-w-4xl p-4 mb-6 mx-auto text-gray-600">
            اكتشف مجموعة منتجاتنا المميزة المختارة بعناية لتناسب جميع احتياجاتك.
        </p>

        <div class="grid grid-cols-2 sm:grid-cols-2 md:grid-cols-3 lg:grid-cols-4 gap-6 md:gap-8 mx-auto w-full md:container">

            @foreach ($featured_products as $product)
                <div class="group bg-green-50 hover:bg-green-100 transition-all duration-300 rounded-2xl shadow-sm overflow-hidden p-2">

                    <!-- IMAGE ONLY CLICKABLE -->
                    <a href="{{ route('products.show', $product->slug) }}">
                        <div class="relative h-[180px] sm:h-[200px] overflow-hidden rounded-xl">
                            <img src="{{ $product->thumbnail }}" alt="{{ $product->name }}"
                                class="w-full h-full object-cover transform transition-transform duration-500 group-hover:scale-105" />
                            <span class="absolute top-3 right-3 bg-red-500 text-white text-xs px-3 py-1 rounded-full shadow">
                                منتج مميز
                            </span>
                        </div>
                    </a>

                    <!-- CONTENT NOW VISIBLE -->
                    <div class="flex flex-col flex-1 mt-3">

                        <h3 class="text-lg sm:text-xl font-bold text-gray-800 mb-1">
                            {{ ho_truncate_text($product->name, 120) }}
                        </h3>

                        <p class="text-sm text-gray-600 flex-1 mb-3">
                            {{ ho_truncate_text($product->description, 100) }}
                        </p>

                        <!-- Rating + Price -->
                        <div class="flex-1 flex justify-between items-center mb-4">
                            <div class="flex items-center gap-1 text-sm font-medium">
                                <span>
                                    @php $review_avg = $product->reviews->avg('rating'); @endphp
                                    {{ $review_avg ? number_format($review_avg, 1) : '5.0' }}
                                </span>

                                <svg xmlns="http://www.w3.org/2000/svg" class="w-5 h-5 text-yellow-400"
                                    fill="currentColor" viewBox="0 0 20 20">
                                    <path
                                        d="M9.049 2.927c.3-.921 1.603-.921 1.902 0l1.07 3.292a1 1 0 00.95.69h3.462c.969 0 1.371 1.24.588 1.81l-2.8 2.034a1 1 0 00-.364 1.118l1.07 3.292c.3.921-.755 1.688-1.54 1.118l-2.8-2.034a1 1 0 00-1.175 0l-2.8 2.034c-.784.57-1.838-.197-1.539-1.118l1.07-3.292a1 1 0 00-.364-1.118L2.98 8.72c-.783-.57-.38-1.81.588-1.81h3.461a1 1 0 00.951-.69l1.07-3.292z" />
                                </svg>
                            </div>

                            <div class="text-right">
                                <p class="rtl text-xl font-extrabold text-green-700">
                                    {{ $product->discount_price ?? $product->price }} {{ $store->abr_currency }}
                                </p>

                                @if ($product->discount_price)
                                    <p class="rtl text-[11px] text-red-400 line-through">
                                        {{ $product->price }} {{ $store->abr_currency }}
                                    </p>
                                @endif
                            </div>
                        </div>

                        <!-- Buttons -->
                        <div class="flex gap-2">
                            <a href="{{ route('checkout', ['product'=> $product->slug]) }}"
                                class="w-full text-center py-2 bg-green-600 hover:bg-green-700 text-white rounded-full text-sm transition-all">
                                شراء الآن
                            </a>

                            <button data-product="{{ $product }}"
                                class="add-to-cart flex items-center justify-center px-4 bg-white border border-green-600
                                text-green-700 hover:bg-green-700 hover:text-white rounded-full transition-all">
                                <svg xmlns="http://www.w3.org/2000/svg" class="h-5 w-5" fill="none"
                                    viewBox="0 0 24 24" stroke="currentColor">
                                    <path stroke-linecap="round" stroke-linejoin="round" stroke-width="2"
                                        d="M3 3h2l.4 2M7 13h10l4-8H5.4M7 13L5.4 5M7 13l-2.293 2.293c-.63.630-.184 1.707.707 1.707H17m0 0a2 2 0 100 4 2 2 0 000-4zm-8 2a2 2 0 11-4 0 2 2 0 014 0z" />
                                </svg>
                            </button>
                        </div>

                    </div>

                </div>
            @endforeach

        </div>

    </div>
</section>
