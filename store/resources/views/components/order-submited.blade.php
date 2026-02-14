<!-- Backdrop -->
<section id='order-submited-pop-up' class="fixed inset-0 bg-black bg-opacity-50 flex items-center justify-center z-50">
    <!-- Pop-up container -->
    <div class="bg-white rounded-lg shadow-xl p-6 max-w-sm w-full mx-4 relative">
        <!-- Success icon -->
        <div class="mx-auto flex items-center justify-center h-12 w-12 rounded-full bg-green-100 mb-4">
            <svg class="h-6 w-6 text-green-600" fill="none" stroke="currentColor" viewBox="0 0 24 24"
                xmlns="http://www.w3.org/2000/svg">
                <path stroke-linecap="round" stroke-linejoin="round" stroke-width="2" d="M5 13l4 4L19 7"></path>
            </svg>
        </div>

        <!-- Title -->
        <h2 class="text-2xl font-bold text-center text-gray-900 mb-4">تم تقديم الطلب بنجاح!</h2>

        <!-- Message -->
        <p class="text-center text-gray-600 mb-6">
            شكراً لك. لقد تم استلام طلبك وسيتم معالجته في أقرب وقت ممكن.
        </p>

        <section class="flex items-center justify-between">
            <a href="{{ route('home') }}"
                class="w-fit bg-green-500 text-white rounded-sm px-4 py-2 hover:bg-green-600 focus:outline-none focus:ring-2 transition-colors duration-300">
                الصفحة الرئيسية
            </a>
            <!-- Button -->
            <button id='order-submited-button'
                class="w-fit bg-red-500 text-white rounded-sm px-4 py-2 hover:bg-red-600 focus:outline-none focus:ring-2 transition-colors duration-300">
                اغلاق
            </button>
        </section>

    </div>
</section>

<script>
    // Function to hide the pop-up
    function hidePopup() {
        document.querySelector('#order-submited-pop-up').style.display = 'none';
    }

    // Add click event to the button to hide the pop-up
    document.querySelector('#order-submited-button').addEventListener('click', hidePopup);
</script>
