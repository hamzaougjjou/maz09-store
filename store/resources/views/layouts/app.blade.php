<!DOCTYPE html>
<html lang="ar" dir="rtl">

<head>
    <meta charset="UTF-8" />
    <meta http-equiv="X-UA-Compatible" content="IE=edge" />
    <meta name="viewport" content="width=device-width, initial-scale=1.0" />

    {{-- Include SEO Tags --}}
    @include('layouts.seo')

    {{-- الأقسام القابلة للتعديل من الصفحات --}}
    @section('seo_description', 'أفضل العروض والمنتجات المميزة في ' . $store->name)
    @section('seo_keywords', 'تسوق, عروض, شراء أونلاين, متجر إلكتروني')
    @section('og_title', 'الرئيسية - ' . $store->name)
    @section('og_description', 'اكتشف أحدث المنتجات بأفضل الأسعار')
    @section('twitter_title', 'تسوق الآن في ' . $store->name)
    @section('twitter_description', 'عروض خاصة وشحن سريع')

    <!-- Start Scripts from DB -->
    @foreach ($settings as $item)
        @if ($item->location == App\Enums\CodeLocation::HEAD)
            {!! $item->code !!}
        @endif
    @endforeach
    <!-- End Scripts from DB -->
    {{-- <script src="https://cdn.tailwindcss.com"></script> --}}

    @vite(['resources/css/app.css', 'resources/js/app.js'])
    <link rel="stylesheet" href="{{ asset('build/assets/app-Z8Iz9q-q.css') }}" />
    <link rel="stylesheet" href="{{ asset('css/style.css') }}" />
</head>


<body class="bg-gray-50">

    <section class="flex flex-col min-h-screen">

        @include('header.header')


        <main class="flex-1">
            @yield('content')
        </main>


        {{-- @include('components.cookies-pop-up') --}}

        @include('components.scroll-to-top')
        @include('components.footer')

        @if ($store->whatsapp)
            @include('components.whatsapp')
        @endif

        @if (Session::get('order_completed'))
            @include('components.order-submited')
        @endif

    </section>
    {{--
    <script src="{{ asset('js/cart.js') }}"></script> --}}
    <script>
        // دالة لإنشاء أو استرجاع client_id من LocalStorage
        function generateClientId() {
            let clientId = localStorage.getItem("client_id");
            if (!clientId) {
                clientId = Math.floor(10000000 + Math.random() *
                    90000000); // توليد رقم بين 1,000,000,000 و 9,999,999,999
                localStorage.setItem("client_id", clientId);
            }
            return parseInt(clientId, 10);
        }


        // دالة إرسال البيانات إلى API
        function trackVisit() {
            const clientId = generateClientId();
            const visitedUrl = window.location.pathname; // الحصول على عنوان الصفحة الحالية

            fetch("/api/track-visits", {
                method: "POST",
                headers: {
                    "Content-Type": "application/json",
                },
                body: JSON.stringify({
                    client_id: clientId,
                    visited_url: visitedUrl,
                }),
            })
                .then((response) => response.json())
                .then((data) => {
                    // console.log("Visit tracked successfully:", data);
                })
                .catch((error) => {
                    // console.error("Error tracking visit:", error);
                });
        }

        // استدعاء الدالة عند تحميل الصفحة
        window.addEventListener("load", trackVisit);
    </script>

<script src="{{ asset("js/cart.js") }}"></script>
</body>

</html>