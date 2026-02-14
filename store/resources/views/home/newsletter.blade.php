<!-- Newsletter -->
<section id="news-letter-container" class="py-8 md:py-16 bg-green-600">
    <div class="container mx-auto px-4 text-center">

        <h3 class="text-2xl md:text-3xl font-bold text-white mb-4">اشترك في نشرتنا الإخبارية</h3>

        <p class="text-green-100 mb-6 md:mb-8 text-sm md:text-base">
            احصل على آخر العروض والمنتجات الجديدة
        </p>


        {{-- Success Message --}}
        @if(session('newsletter_success'))
            <div class="bg-white text-green-700 font-medium py-3 px-4 rounded-lg mb-4 shadow">
                {{ session('newsletter_success') }}
            </div>
        @endif

        {{-- Error Message --}}
        @if(session('newsletter_error'))
            <div class="bg-red-100 text-red-700 font-medium py-3 px-4 rounded-lg mb-4 shadow">
                {{ session('newsletter_error') }}
            </div>
        @endif

        {{-- Validation Error --}}
        @error('email')
            <div class="bg-red-100 text-red-700 font-medium py-3 px-4 rounded-lg mb-4 shadow">
                {{ $message }}
            </div>
        @enderror


        <form method="POST" action="{{ route('newsletter.store') }}" class="max-w-xl mx-auto flex items-center gap-2 sm:gap-4">
            @csrf

            <input 
                type="email"
                name="email"
                value="{{ old('email') }}"
                placeholder="أدخل بريدك الإلكتروني"
                class="flex-1 min-w-0 px-4 py-2 md:py-3 rounded-lg 
                       focus:outline-none focus:ring-2 focus:ring-green-300
                       text-sm md:text-base">

            <button
                class="bg-white whitespace-nowrap text-green-600 px-4 md:px-6 py-2 md:py-3 
                       rounded-lg font-medium hover:bg-gray-100 transition-colors 
                       text-sm md:text-base">
                اشترك
            </button>

        </form>

    </div>
</section>
