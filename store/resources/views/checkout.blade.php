@extends('layouts.app')

@section('title', 'إنهاء الطلب | Magic Store')

@section('content')

    <div class="min-h-screen bg-gray-100 p-1 md:p-4  text-right" dir="rtl">
        <div class="mx-auto max-w-2xl bg-white rounded-lg shadow my-2 p-2 md:p-6">
            <div class="flex justify-between items-center mb-6">
                @if (Session::get('order_completed'))
                    <div class="p-1 md:p-4  mb-4 text-sm text-green-800 
                                    rounded-lg bg-green-50 w-full text-center"
                        role="alert">
                        <span class="font-blod block">لقد تم تأكيد طلبكم</span>
                    </div>
                    @if (Session::get('source') == 'cart')
                        <script>
                            // localStorage.removeItem('cart');
                        </script>
                    @endif

                @endif


            </div>

            <div class="bg-blue-50 rounded-lg p-1 md:p-4 mb-6 flex items-center justify-between">
                <h3 class="font-bold">مرحبا بك،
                    تأكيد الطلب
                </h3>

                <span class="text-blue-600 font-bold">
                    {{ $store->name }}
                </span>
            </div>

            @if (isset($product))
                <p class="text-sm text-gray-600">
                    <a href="/products/{{ $product->slug }}">
                        {{ $product->name }}
                    </a>
                </p>
            @else
                <p class="text-sm text-gray-600">
                    <a href="{{ route('cart') }}">
                        سلة التسوق بك
                    </a>
                    / تأكيد الطلب
                </p>
            @endif

            @if (isset($product))
                <div class='flex justify-between'>
                    <span>التوصيل</span>
                    <span>
                        {{ $shipping->price }}
                        {{ $store->currency }}
                    </span>
                </div>

                <div class='flex justify-between'>
                    <span>ثمن المنتج</span>
                    {{ $product->discount_price ? $product->discount_price : $product->price }}
                    {{ $store->currency }}
                </div>
                <br />
                <hr />
                <br />
            @endif

            <div class="mb-6 flex justify-between items-start">
                <h4 class="font-semibold">إجمالي الطلب</h4>
                <p class="text-2xl font-bold">
                    @if (isset($product))
                        <span>
                            {{ $product->discount_price ? $product->discount_price + $shipping->price : $product->price + $shipping->price }}
                            {{ $store->currency }}
                        </span>
                    @else
                        <span>
                            <span id="payment_total">00</span>
                            {{ $store->currency }}
                            <span class="text-[10px] text-red-600">شامل التوصيل</span>
                        </span>
                    @endif
                </p>
            </div>

            @include('components.checkout')





            <div class="items-center justify-between text-sm text-gray-600">


                <!-- Payment Method -->
                <div>
                    <div class="bg-blue-50 border border-blue-200 rounded-lg p-4 flex items-center">
                        <svg xmlns="http://www.w3.org/2000/svg" class="h-6 w-6 text-blue-500 ml-2" fill="none"
                            viewBox="0 0 24 24" stroke="currentColor">
                            <path stroke-linecap="round" stroke-linejoin="round" stroke-width="2"
                                d="M17 9V7a2 2 0 00-2-2H5a2 2 0 00-2 2v6a2 2 0 002 2h2m2 4h10a2 2 0 002-2v-6a2 2 0 00-2-2H9a2 2 0 00-2 2v6a2 2 0 002 2zm7-5a2 2 0 11-4 0 2 2 0 014 0z" />
                        </svg>
                        <span class="font-semibold">الدفع عند الاستلام</span>
                    </div>
                </div>

                <div class="mt-6">
                    <div class="flex items-center mb-2">
                        <svg xmlns="http://www.w3.org/2000/svg" class="h-5 w-5 text-green-500 ml-2" fill="none"
                            viewBox="0 0 24 24" stroke="currentColor">
                            <path stroke-linecap="round" stroke-linejoin="round" stroke-width="2"
                                d="M9 12l2 2 4-4m5.618-4.016A11.955 11.955 0 0112 2.944a11.955 11.955 0 01-8.618 3.04A12.02 12.02 0 003 9c0 5.591 3.824 10.29 9 11.622 5.176-1.332 9-6.03 9-11.622 0-1.042-.133-2.052-.382-3.016z" />
                        </svg>
                        <span class="text-sm">دفع آمن</span>
                    </div>
                    <div class="flex items-center">
                        <svg xmlns="http://www.w3.org/2000/svg" class="h-5 w-5 text-green-500 ml-2" fill="none"
                            viewBox="0 0 24 24" stroke="currentColor">
                            <path stroke-linecap="round" stroke-linejoin="round" stroke-width="2"
                                d="M9 5H7a2 2 0 00-2 2v12a2 2 0 002 2h10a2 2 0 002-2V7a2 2 0 00-2-2h-2M9 5a2 2 0 002 2h2a2 2 0 002-2M9 5a2 2 0 012-2h2a2 2 0 012 2m-3 7h3m-3 4h3m-6-4h.01M9 16h.01" />
                        </svg>
                        <span class="text-sm">إرجاع سهل</span>
                    </div>
                </div>
                {{-- <span>تسوق إلكتروني آمن %100</span> --}}
            </div>
        </div>
    </div>
    <script src="{{ asset('js/payment.js') }}"></script>
    <script>
        calcTotal({{ $shipping->price }});
        @if(!isset($product))
            redirectToHome()
        @endif
    </script>
@endsection
