<section class="relative overflow-hidden" id="home" dir="ltr">
    <div class="relative w-full min-h-[550px]  max-w-[1700px] mx-auto">
        <div id="slider" class="relative w-full h-full" dir="rtl">
            @foreach ($sliders as $index => $slide)
                <div
                    class="absolute inset-0 transition-opacity duration-700 ease-in-out
                        {{ $index === 0 ? 'opacity-100 z-10' : 'opacity-0 z-0' }} slide-item">

                    <div class="container mx-auto px-4 grid grid-cols-1 md:grid-cols-2 gap-6 items-start h-full">

                        {{-- النصوص --}}
                        <div dir="rtl" class="pt-6 text-center md:text-lefts">
                            <h1 dir="rtl"
                                class="text-2xl text-right md:text-5xl font-bold text-gray-900 leading-tight">
                                {{ $slide['title'] }}
                            </h1>

                            @if (!empty($slide['subtitle']))
                                <p dir="rtl" class="text-gray-600 md:text-lg w-full text-right py-4">
                                    {{ $slide['subtitle'] }}
                                </p>
                            @endif

                            <div class="hidden md:flex flex-col sm:flex-row justify-center md:justify-start gap-4">
                                @if (!empty($slide->button1_text) && !empty($slide->button1_link))
                                    <a href="{{ url($slide->button1_link) }}"
                                        class="bg-green-500 hover:bg-green-600 text-white px-6 py-3 rounded-lg font-semibold transition">
                                        {{ $slide->button1_text }}
                                    </a>
                                @endif

                                @if (!empty($slide->button2_text) && !empty($slide->button2_link))
                                    <a href="{{ url($slide->button2_link) }}"
                                        class="border border-green-500 hover:bg-green-100 text-green-700 px-6 py-3 rounded-lg font-semibold transition">
                                        {{ $slide->button2_text }}
                                    </a>
                                @endif
                            </div>
                        </div>

                        {{-- الصورة --}}
                        <div class="relative flex justify-center md:justify-end">
                            <img loading="lazy" src="{{ $slide['background'] }}" alt="{{ $slide['title'] }}"
                                class="w-full md:w-[90%] h-[250px] md:h-[450px] object-cover rounded-2xl">
                            <div class="absolute -top-6 -right-6 w-24 h-24 bg-green-300/30 rounded-full blur-3xl"></div>
                            <div class="absolute -bottom-6 -left-6 w-32 h-32 bg-blue-300/30 rounded-full blur-3xl">
                            </div>
                        </div>
                        <div class="md:hidden flex flex-col justify-center md:justify-start gap-4">
                            @if (!empty($slide->button1_text) && !empty($slide->button1_link))
                                <a href="{{ $slide->button1_link }}"
                                    class="w-fit bg-green-500 hover:bg-green-600 text-white px-6 py-3 rounded-lg font-semibold transition">
                                    {{ $slide->button1_text }}
                                </a>
                            @endif

                            @if (!empty($slide->button2_text) && !empty($slide->button2_link))
                                <a href="{{  $slide->button2_link }}"
                                    class="w-fit border border-green-500 hover:bg-green-100 text-green-700 px-6 py-3 rounded-lg font-semibold transition">
                                    {{ $slide->button2_text }}
                                </a>
                            @endif
                        </div>
                    </div>
                </div>
            @endforeach
        </div>

        <!-- Prev/Next Buttons -->
        <button id="prev"
            class="z-40 absolute cursor-pointer left-3 top-1/2 transform -translate-y-1/2 text-white text-3xl md:text-5xl px-3 pb-2
                bg-blue-500 bg-opacity-60 rounded-full hover:bg-opacity-60 transition shadow-lg">‹</button>

        <button id="next"
            class="z-40 absolute cursor-pointer right-3 top-1/2 transform -translate-y-1/2 text-white text-3xl md:text-5xl px-3 pb-2
                bg-blue-500 bg-opacity-60 rounded-full hover:bg-opacity-60 transition shadow-lg">›</button>
    </div>
</section>
{{-- Script للتحكم بالسلايدر --}}
<script>
    document.addEventListener("DOMContentLoaded", function() {
        const slides = document.querySelectorAll(".slide-item");
        let current = 0;

        function showSlide(index) {
            slides.forEach((slide, i) => {
                slide.classList.remove("opacity-100", "z-10");
                slide.classList.add("opacity-0", "z-0");
                if (i === index) {
                    slide.classList.add("opacity-100", "z-10");
                }
            });
        }

        document.getElementById("next").addEventListener("click", () => {
            current = (current + 1) % slides.length;
            showSlide(current);
        });

        document.getElementById("prev").addEventListener("click", () => {
            current = (current - 1 + slides.length) % slides.length;
            showSlide(current);
        });

        // auto play
        setInterval(() => {
            current = (current + 1) % slides.length;
            showSlide(current);
        }, 5000);
    });
</script>
