<!-- resources/views/layouts/seo.blade.php -->
<title>
    @yield('title', $store->name . ' | الصفحة الرئيسية')
</title>

<meta name="description" content="@yield('seo_description', $store->about)">
<meta name="keywords"
    content="@yield('seo_keywords', 'شراء أونلاين, الدفع عند الاستلام, متجر إلكتروني, تسوق, عروض, شحن سريع')">

<meta property="og:title" content="@yield('og_title', $store->name)">
<meta property="og:description" content="@yield('og_description', $store->about)">
<meta property="og:image" content="@yield('og_image', $store->logo)">
<meta property="og:url" content="@yield('og_url', config('app.url'))">
<meta property="og:type" content="@yield('og_type', 'website')">

<meta name="twitter:card" content="summary_large_image">
<meta name="twitter:title" content="@yield('twitter_title', $store->name)">
<meta name="twitter:description" content="@yield('twitter_description', $store->about)">
<meta name="twitter:image" content="@yield('twitter_image', $store->logo)">

<link rel="icon" href="{{ $store->icon }}" type="image/x-icon">
