<div class="mx-autso px-2 md:px-4 lg:px-8">


    <h2 class="text-2xl font-bold mb-3 text-gray-800 rtl">
        الأسئلة الشائعة
    </h2>




    <div class="px-1 md:px-4">
        @foreach ($faqs as $faq)
            <div>
                <!-- Accordion Item -->
                <div class="accordion-item border-b">
                    <button
                    dir={{ ho_get_text_direction($faq->question)}}
                        class="flex justify-between w-full items-center py-2 text-blue-500 focus:outline-none hover:text-blue-600 transition-colors"
                        aria-expanded="false">
                        
                        <p
                        dir={{ ho_get_text_direction($faq->question)}}
                        class="accordion-title text-start p-4 text-lg leading-5 flex-1">
                            {{ $faq->question }}
                        </p>
                        <span class="icon transform transition-transform duration-200" aria-hidden="true">+</span>
                    </button>
                    <div class="accordion-content max-h-0 overflow-hidden transition-all duration-100 ease-linear">
                        <p class="text-gray-500 leading-10">
                            {!! $faq->answer !!}
                        </p>
                    </div>
                </div>
            </div>
        @endforeach
    </div>
</div> 






<script>
    // Accordion Toggle Functionality
    const accordionButtons = document.querySelectorAll("button[aria-expanded]");

    accordionButtons.forEach(button => {

        button.addEventListener('click', function() {

            const expanded = button.getAttribute('aria-expanded') === 'true';
            button.setAttribute('aria-expanded', !expanded);

            // Toggle accordion content
            const content = button.nextElementSibling;
            if (!expanded) {
                content.style.maxHeight = content.scrollHeight + 'px';
                button.querySelector('.icon').textContent = '−';
            } else {
                content.style.maxHeight = null;
                button.querySelector('.icon').textContent = '+';
            }
        });
    });
</script>
