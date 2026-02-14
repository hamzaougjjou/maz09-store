@extends('layouts.app')

@section('title', $product->name)

@section('content')

    <section class="flex justify-center">
        <div class="flex flex-col md:flex-row p-2 rtl mx-auto" style="width: fit-content !important">
            <div class="px-2 w-full md:w-[40%] h-fit">
                <div class="max-w-full rounded-lg bg-gray-300 mb-4">
                    <img class="w-full h-full max-w-full max-h-[650px] aspect-square object-cover bg-gray-200"
                        src="{{ $product->thumbnail }}" alt={{ $product->name }} id="mainImage">
                </div>
                <div class="flex flex-wrap py-1 gap-2 -mx-2 mb-4 custom-scroll">

                    <div class="w-20 h-20 px-2">
                        <img class="w-20 h-20 object-cover bg-gray-200 rounded-lg cursor-pointer"
                            src="{{ $product->thumbnail }}" alt={{ $product->name }} onclick="changeMainImage(this.src)" />
                    </div>

                    @foreach ($product->subImages as $item)
                        <div class="w-20 h-20 px-2">
                            <img class="w-20 h-20 object-cover bg-gray-200 rounded-lg cursor-pointer"
                                src="{{ $item->image_path }}" alt="" onclick="changeMainImage(this.src)">
                        </div>
                    @endforeach


                </div>
                <div class="flex -mx-2 mb-4">
                    <div class="w-1/2 px-2">
                        <button data-product="{{ $product }}"
                            class="w-full bg-gray-900 text-white py-2 px-4 rounded-full font-bold hover:bg-gray-800 add-to-cart">
                            اضافة الى السلة
                        </button>
                    </div>
                    <div class="w-1/2 px-2">
                        <a href="{{ $product->buy_from_product_page ? '#checkout' : route('checkout', ['product' => $product->slug]) }}"
                            class="w-full bg-green-200 text-center inline-block text-gray-800 py-2 px-4 rounded-full font-bold hover:bg-green-300">
                            اشتري الان
                        </a>
                    </div>
                </div>
            </div>
            <div class="px-2 w-full md:w-[50%]">
                <h2 class="text-2xl font-bold mb-2">
                    {{ $product->name }}
                </h2>
                <p class="text-gray-600 text-sm mb-4">
                    {{ $product->description }}
                </p>
                <div class="flex mb-4">
                    <div class="mr-4">
                        <span class="font-bold text-gray-700">السعر</span>
                        <span class="text-gray-600 flex gap-8 mb-4">
                            @if ($product->discount_price)
                                <p class="text-sm text-red-400  line-through">
                                    {{ $product->price }}
                                    {{ $store->currency }}
                                </p>
                                <p class="text-sm text-black">
                                    {{ $product->discount_price }}
                                    {{ $store->currency }}
                                </p>
                            @else
                                {{ $product->price }}
                                {{ $store->currency }}
                            @endif
                        </span>
                    </div>
                </div>
                @if (count($product->colors) > 0)
                    <div class="mb-4">
                        <span class="font-bold text-gray-700">
                            الالوان المتوفرة :
                        </span>
                        <div class="flex items-center my-4">
                            @foreach ($product->colors as $color_item)
                                <button style="background-color:{{ $color_item->hex_code }}"
                                    class="w-6 h-6 rounded-full mr-2"></button>
                            @endforeach
                        </div>
                    </div>
                @endif
                @if (count($product->sizes))
                    <div class="mb-4">
                        <span class="font-bold text-gray-700">
                            القياسات المتوفرة :
                        </span>
                        <div class="flex items-center mt-2">
                            @foreach ($product->sizes as $size)
                                <button
                                    class="bg-gray-300 text-gray-700 py-2 px-4 rounded-full font-bold mr-2 hover:bg-gray-400">
                                    {{ $size->name }}
                                </button>
                            @endforeach
                        </div>
                    </div>
                @endif

                <div>
                    @if ($product->body)
                        <span class="font-bold text-gray-700">وصف المنتج</span>
                        <p class="text-gray-600 text-sm mt-2">
                            {!! $product->body !!}
                        </p>
                    @endif
                </div>
            </div>
        </div>
    </section>

    @if ($product->buy_from_product_page)
        <div class="max-w-lg mx-auto">
            @include('components.checkout')
        </div>
    @endif

    <div class="mx-auto container">
        <!-- Reviews -->
        <div class="bg-white p-2 rounded-lg shadow mt-8">
            <h2 class="text-2xl font-bold mb-4 rtl">تقييم العملاء</h2>

            @if (count($product->reviews) === 0)
                @include('product-item.no-reviews')
            @endif

            <div class="flex flex-wrap gap-5 justify-start">

                @foreach ($product->reviews as $review)
                    <div class="border-b pb-3 mb-6 p-3 max-w-md bg-slate-50 w-full">
                        <section class="flex gap-4">
                            <!-- User Avatar and Rating -->
                            <div class="w-fit">
                                <!-- User Avatar (Placeholder) -->
                                <div class="w-16 h-16 bg-gray-200 rounded-full flex items-center justify-center mb-2">
                                    <span
                                        class="text-xl font-semibold text-gray-700">{{ substr($review->name, 0, 1) }}</span>
                                </div>
                            </div>
                            <!-- Review Content -->
                            <div class="flex-1">
                                <!-- User Name -->
                                <span class="text-sm font-bold text-gray-700 text-center">{{ $review->name }}</span>
                                <!-- Rating Stars -->
                                <div class="flex items-center mb-2">
                                    <span class="text-yellow-500 flex gap-1">
                                        @php
                                            // Round rating to nearest 0.5
                                            $rating = $review->rating;
                                            $fullStars = floor($rating); // Full stars count
                                            $emptyStars = 5 - $fullStars; // Remaining empty stars
                                        @endphp

                                        <!-- Full Stars -->
                                        @for ($i = 0; $i < $fullStars; $i++)
                                            <svg width="20px" height="20px" viewBox="0 0 24 24" fill="none"
                                                xmlns="http://www.w3.org/2000/svg">
                                                <path
                                                    d="M21.12 9.88005C21.0781 9.74719 20.9996 9.62884 20.8935 9.53862C20.7873 9.4484 20.6579 9.38997 20.52 9.37005L15.1 8.58005L12.67 3.67005C12.6008 3.55403 12.5027 3.45795 12.3853 3.39123C12.2678 3.32451 12.1351 3.28943 12 3.28943C11.8649 3.28943 11.7322 3.32451 11.6147 3.39123C11.4973 3.45795 11.3991 3.55403 11.33 3.67005L8.89999 8.58005L3.47999 9.37005C3.34211 9.38997 3.21266 9.4484 3.10652 9.53862C3.00038 9.62884 2.92186 9.74719 2.87999 9.88005C2.83529 10.0124 2.82846 10.1547 2.86027 10.2907C2.89207 10.4268 2.96124 10.5512 3.05999 10.6501L6.99999 14.4701L6.06999 19.8701C6.04642 20.0091 6.06199 20.1519 6.11497 20.2826C6.16796 20.4133 6.25625 20.5267 6.36999 20.6101C6.48391 20.6912 6.61825 20.7389 6.75785 20.7478C6.89746 20.7566 7.03675 20.7262 7.15999 20.6601L12 18.1101L16.85 20.6601C16.9573 20.7189 17.0776 20.7499 17.2 20.7501C17.3573 20.7482 17.5105 20.6995 17.64 20.6101C17.7537 20.5267 17.842 20.4133 17.895 20.2826C17.948 20.1519 17.9636 20.0091 17.94 19.8701L17 14.4701L20.93 10.6501C21.0305 10.5523 21.1015 10.4283 21.1351 10.2922C21.1687 10.1561 21.1634 10.0133 21.12 9.88005Z"
                                                    fill="#F7C52A" />
                                            </svg>
                                        @endfor

                                        <!-- Empty Stars -->
                                        @for ($i = 0; $i < $emptyStars; $i++)
                                            <svg width="20px" height="20px" viewBox="0 0 24 24" fill="none"
                                                xmlns="http://www.w3.org/2000/svg">
                                                <path
                                                    d="M21.12 9.88005C21.0781 9.74719 20.9996 9.62884 20.8935 9.53862C20.7873 9.4484 20.6579 9.38997 20.52 9.37005L15.1 8.58005L12.67 3.67005C12.6008 3.55403 12.5027 3.45795 12.3853 3.39123C12.2678 3.32451 12.1351 3.28943 12 3.28943C11.8649 3.28943 11.7322 3.32451 11.6147 3.39123C11.4973 3.45795 11.3991 3.55403 11.33 3.67005L8.89999 8.58005L3.47999 9.37005C3.34211 9.38997 3.21266 9.4484 3.10652 9.53862C3.00038 9.62884 2.92186 9.74719 2.87999 9.88005C2.83529 10.0124 2.82846 10.1547 2.86027 10.2907C2.89207 10.4268 2.96124 10.5512 3.05999 10.6501L6.99999 14.4701L6.06999 19.8701C6.04642 20.0091 6.06199 20.1519 6.11497 20.2826C6.16796 20.4133 6.25625 20.5267 6.36999 20.6101C6.48391 20.6912 6.61825 20.7389 6.75785 20.7478C6.89746 20.7566 7.03675 20.7262 7.15999 20.6601L12 18.1101L16.85 20.6601C16.9573 20.7189 17.0776 20.7499 17.2 20.7501C17.3573 20.7482 17.5105 20.6995 17.64 20.6101C17.7537 20.5267 17.842 20.4133 17.895 20.2826C17.948 20.1519 17.9636 20.0091 17.94 19.8701L17 14.4701L20.93 10.6501C21.0305 10.5523 21.1015 10.4283 21.1351 10.2922C21.1687 10.1561 21.1634 10.0133 21.12 9.88005Z"
                                                    fill="#E4E4E4" />
                                            </svg>
                                        @endfor
                                    </span>
                                </div>
                            </div>
                        </section>
                        <!-- Review Comment -->
                        <section class="flex gap-4">
                            <div class="w-16 h-16">
                            </div>
                            <p class="text-gray-600 col-span-12">
                                {{ $review->comment }}
                            </p>
                        </section>
                    </div>
                @endforeach
            </div>
        </div>

        <section class="rtl my-10 px-4 bg-white">
            <div class="rounded-2xl p-6 md:p-8 max-w-6xl mx-auto" id="add-review">

                {{-- Success message --}}
                @if (session('add_review_success'))
                    <p
                        class="text-green-800 bg-green-100 border border-green-300 rounded-md py-3 px-4 text-center font-medium mb-6">
                        {{ session('add_review_success') }}
                    </p>
                @endif

                {{-- Title --}}
                <h2 class="text-2xl md:text-3xl font-bold text-gray-800 mb-6 border-b pb-2 w-fit">
                    📝 أضف تقييمك للمنتج
                </h2>

                {{-- Review Form --}}
                <form method="POST" action="{{ route('reviews.store') }}" class="space-y-6">
                    @csrf
                    <input type="hidden" name="product_id" value="{{ $product->id }}">

                    <section class="block md:grid grid-cols-2 gap-4">
                        {{-- Name --}}
                        <div>
                            <label for="name" class="block text-gray-700 font-medium mb-2">
                                الاسم <span class="text-red-500">*</span>
                            </label>
                            @if ($errors->has('name'))
                                <span class="text-red-500 text-sm mb-1 block">
                                    {{ $errors->first('name') }}
                                </span>
                            @endif
                            <input type="text" name="name" value="{{ old('name') }}" placeholder="ادخل اسمك..."
                                class="w-full border-gray-300 focus:border-blue-500 focus:ring focus:ring-blue-200 rounded-lg p-2.5 transition duration-200">
                        </div>

                        {{-- Email --}}
                        <div>
                            <label for="email" class="block text-gray-700 font-medium mb-2">
                                البريد الإلكتروني <span class="text-red-500">*</span>
                            </label>
                            @if ($errors->has('email'))
                                <span class="text-red-500 text-sm mb-1 block">
                                    {{ $errors->first('email') }}
                                </span>
                            @endif
                            <input type="email" name="email" value="{{ old('email') }}"
                                placeholder="example@mail.com"
                                class="w-full border-gray-300 focus:border-blue-500 focus:ring focus:ring-blue-200 rounded-lg p-2.5 transition duration-200">
                        </div>
                    </section>

                    <section class="block md:grid grid-cols-2 gap-4">
                        {{-- Rating --}}
                        <div>
                            <label for="rating" class="block text-gray-700 font-medium mb-2 flex items-center gap-1">
                                التقييم <span class="text-red-500">*</span>
                            </label>
                            <select name="rating"
                                class="w-full border-gray-300 focus:border-blue-500 focus:ring focus:ring-blue-200 rounded-lg p-2.5 transition duration-200">
                                <option value="5" selected>⭐⭐⭐⭐⭐ (5 نجوم)</option>
                                <option value="4">⭐⭐⭐⭐ (4 نجوم)</option>
                                <option value="3">⭐⭐⭐ (3 نجوم)</option>
                                <option value="2">⭐⭐ (2 نجوم)</option>
                                <option value="1">⭐ (1 نجمة)</option>
                            </select>
                        </div>

                        {{-- Comment --}}
                        <div>
                            <label for="comment" class="block text-gray-700 font-medium mb-2">اترك رسالتك</label>
                            @if ($errors->has('comment'))
                                <span class="text-red-500 text-sm mb-1 block">
                                    {{ $errors->first('comment') }}
                                </span>
                            @endif
                            <textarea name="comment" rows="4" placeholder="اكتب تعليقك هنا..."
                                class="w-full border-gray-300 focus:border-blue-500 focus:ring focus:ring-blue-200 rounded-lg p-2.5 transition duration-200">{{ old('comment') }}</textarea>
                        </div>
                    </section>
                    {{-- Submit --}}
                    <div class="flex justify-start">
                        <button type="submit"
                            class="bg-blue-600 hover:bg-blue-700 text-white font-medium py-2.5 px-6 rounded-lg transition duration-300">
                            إرسال التقييم
                        </button>
                    </div>
                </form>
            </div>
        </section>

        <!-- Related Products -->
        <div class="mt-8">
            <h2 class="text-2xl font-bold mb-4 text-center text-green-500">منتجات دات صلة</h2>
            <section class="py-10">
                <div class="container mx-auto px-2">

                    <div
                        class="grid grid-cols-2 sm:grid-cols-2 md:grid-cols-3 lg:grid-cols-4 xl:grid-cols-5 gap-3 sm:gap-4 md:gap-6">

                        @foreach ($related_products as $product)
                            <div
                                class="bg-white rounded-lg overflow-hidden flex flex-col shadow-sm hover:shadow-md transition">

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

                                    <a href="{{ route('products.show', $product->slug) }}" class="flex-1 block">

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

                                            <svg xmlns="http://www.w3.org/2000/svg" class="h-4 w-4 sm:h-5 sm:w-5"
                                                fill="none" viewBox="0 0 24 24" stroke="currentColor">
                                                <path stroke-linecap="round" stroke-linejoin="round" stroke-width="2" d="M3 3h2l.4 2M7 13h10l4-8H5.4M7 13L5.4 5M7 13l-2.293 2.293c-.63.63-.184 1.707.707 1.707H17m0
                                                    0a2 2 0 100 4 2 2 0 000-4zm-8 2a2 2 0 11-4 0 2 2 0 014 0z" />
                                            </svg>
                                        </button>

                                    </div>
                                </div>
                            </div>
                        @endforeach
                    </div>

                </div>
            </section>
        </div>
    </div>

    <script>
        function changeMainImage(src) {
            document.getElementById('mainImage').src = src;
        }
    </script>


@endsection
