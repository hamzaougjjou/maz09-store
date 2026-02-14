<header class="bg-white shadow-sm border-b">

    @include('header.sm-menu')
    <div class="container mx-auto px-4">
        <!-- Top bar -->
        <div class="flex justify-between items-center py-1 text-sm text-gray-600 border-b">
            <div class="flex items-center gap-4">
                <span>شحن مجاني للطلبات أكثر من 200 درهم</span>
            </div>
        </div>

        <!-- Main header -->
        <div class="flex items-center justify-between py-1">
            <div class="flex items-center gap-8">
                <!-- Logo -->
                <div class="flex items-center gap-2">
                    <a href="{{ route('home') }}" class="flex-shrink-0">
                        <img src="{{ $store->logo }}" alt="{{ $store->name ?? 'Logo' }}" class="w-12 max-h-12" />
                    </a>
                </div>

                <!-- Navigation -->
                <nav class="hidden md:flex items-center gap-8">
                    <a href="{{ route('home') }}" class="text-gray-700 hover:text-green-600 font-medium">الرئيسية</a>
                    <a href="{{ route('products') }}" class="text-gray-700 hover:text-green-600">المنتجات</a>
                    <a href="{{ route('contact') }}" class="text-gray-700 hover:text-green-600">اتصل بنا</a>
                </nav>

            </div>

            <div class="flex items-center gap-4">
                <!-- Search -->
                @if (!request()->routeIs('products'))
                    <form action="{{ route('products') }}" method="GET" class="relative hidden md:block">
                        <input type="text" name="q" placeholder="البحث عن المنتجات..."
                            class="w-64 lg:w-[300px] px-4 py-2 border rounded-lg focus:outline-none focus:ring-2 
                            focus:ring-green-500">

                        <!-- Search Button -->
                        <button type="submit"
                            class="absolute left-0 top-0 h-full px-4 bg-green-600 text-white text-sm rounded-l-lg hover:bg-green-700 transition">
                            بحث
                        </button>
                    </form>
                @endif



                <!-- Cart -->
                @include('header.cart')

            </div>
        </div>
    </div>
</header>
