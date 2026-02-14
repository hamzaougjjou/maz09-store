<section class="py-16 bg-white">
    <div class="container mx-auto px-4">
        <h3 class="text-3xl font-bold text-center text-gray-800 mb-12">تسوق حسب الفئات</h3>

        <div class="grid grid-cols-2 sm:grid-cols-3 md:grid-cols-4 lg:grid-cols-7
             gap-4 md:gap-6 justify-center items-center w-full">

            @foreach ($global_categories as $category)
                <a href="{{ route('products',['categories'=>[$category->slug,$category->slug]]) }}" title="{{ $category->title }}"
                    class="block text-center group cursor-pointer">
                    <div
                        class="border border-green-200 w-20 h-20 mx-auto mb-4 bg-green-100 rounded-full flex items-center justify-center group-hover:bg-green-200 transition-colors">
                        <img src="{{ $category->image_path }}" alt="{{ $category->title }}"
                            class="w-20 h-20 text-green-600 p-1 rounded-full" />
                    </div>
                    <h4 dir={{ ho_get_text_direction(ho_truncate_text($category->title, 20)) }}
                        class="font-medium text-gray-800">
                        {{ ho_truncate_text($category->title, 20) }}
                    </h4>
                </a>
            @endforeach
        </div>
    </div>
</section>