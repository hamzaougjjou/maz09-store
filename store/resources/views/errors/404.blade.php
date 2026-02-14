@extends('layouts.app')

@section('title', '404 - الصفحة غير موجودة')

@section('content')

<section class="flex items-center justify-center p-4 min-h-[70vh] bg-gray-50 overflow-hidden">
    <div class="max-w-2xl w-full text-center relative">

        <!-- Decorative Background Blobs -->
        <div class="absolute -top-28 -left-24 w-56 h-56 bg-gradient-to-br from-green-300 to-emerald-400 rounded-full opacity-30 blur-xl"></div>
        <div class="absolute -bottom-28 -right-24 w-56 h-56 bg-gradient-to-br from-green-300 to-emerald-400 rounded-full opacity-30 blur-xl"></div>

        <div class="relative z-10   p-10 rounded-2xl">

            <!-- Main Number -->
            <h1 class="text-8xl md:text-9xl font-extrabold text-green-600 mb-4 drop-shadow-sm">
                404
            </h1>

            <!-- Title -->
            <h2 class="text-2xl md:text-3xl font-bold text-gray-800 mb-4">
                عذراً… الصفحة التي تبحث عنها غير موجودة
            </h2>

            <!-- Description -->
            <p class="text-gray-600 text-lg leading-relaxed mb-8">
                قد يكون الرابط الذي أدخلته غير صحيح، أو ربما تم نقل الصفحة أو حذفها.<br>
                يمكنك العودة للصفحة الرئيسية أو متابعة التسوق بسهولة.
            </p>

            <!-- Buttons -->
            <div class="flex flex-col md:flex-row items-center justify-center gap-4">

                <a href="/"
                    class="bg-green-600 hover:bg-green-700 text-white font-semibold py-3 px-8 rounded-lg shadow-md 
                           transition transform hover:scale-[1.03]">
                    العودة للصفحة الرئيسية
                </a>

                <a href="{{ route('products') }}"
                    class="bg-white border border-green-600 text-green-700 hover:bg-green-50 font-semibold py-3 px-8 rounded-lg 
                           shadow-md transition transform hover:scale-[1.03]">
                    تصفّح المنتجات
                </a>

            </div>
        </div>

    </div>
</section>

@endsection
