<style>
    body {
        font-family: -apple-system, BlinkMacSystemFont, 'Segoe UI', Roboto, Oxygen, Ubuntu, Cantarell, sans-serif;
    }

    @keyframes slideUp {
        from {
            opacity: 0;
            transform: translateY(20px);
        }

        to {
            opacity: 1;
            transform: translateY(0);
        }
    }

    .modal-open {
        animation: slideUp 0.3s ease-out;
    }

    .menu-item {
        transition: all 0.2s ease;
    }

    .menu-item.active {
        color: #2563eb;
    }

    .menu-item:hover {
        transform: scale(1.05);
    }
</style>

<!-- ✅ Bottom Navigation Menu -->
<nav class="md:hidden block fixed bottom-0 left-0 right-0 bg-white border-t border-gray-200 shadow-lg z-50">
    <div class="flex justify-around items-center h-20 px-4">
        <!-- 🏠 Home -->
        <a href="{{ route('home') }}"
            class="menu-item {{ request()->routeIs('home') ? 'active text-blue-500' : 'text-gray-600' }} flex flex-col items-center justify-center w-16 h-16 rounded-lg hover:bg-blue-50">
            <svg class="w-6 h-6 mb-1" fill="currentColor" viewBox="0 0 24 24">
                <path d="M10 20v-6h4v6h5v-8h3L12 3 2 12h3v8z" />
            </svg>
            <span class="text-xs font-medium">الرئيسية</span>
        </a>

        <!-- 🛍 Products -->
        <a href="{{ route('products') }}"
            class="menu-item {{ request()->routeIs('products') ? 'active text-blue-500' : 'text-gray-600' }} flex flex-col items-center justify-center w-16 h-16 rounded-lg hover:bg-blue-50">
            <svg class="w-6 h-6 mb-1" fill="currentColor" viewBox="0 0 24 24">
                <path
                    d="M7 18c-1.1 0-1.99.9-1.99 2S5.9 22 7 22s2-.9 2-2-0.9-2-2-2zM1 2v2h2l3.6 7.59-1.35 2.45c-0.16.28-0.25.61-0.25 0.96 0 1.1 0.9 2 2 2h12v-2H7.42c-0.14 0-0.25-0.11-0.25-0.25l0.03-0.12 0.9-1.63h7.45c0.75 0 1.41-0.41 1.75-1.03l3.58-6.49c0.08-0.14 0.12-0.31 0.12-0.48 0-0.55-0.45-1-1-1H5.21l-0.94-2H1zm16 16c-1.1 0-1.99 0.9-1.99 2s0.89 2 1.99 2 2-0.9 2-2-0.9-2-2-2z" />
            </svg>
            <span class="text-xs font-medium">المنتجات</span>
        </a>

        <!-- 🔍 Search -->
        <button id="searchBtn"
            class="menu-item flex flex-col items-center justify-center w-12 h-12 rounded-full bg-blue-500 text-white shadow-lg hover:bg-blue-600 -mt-8 shadow">
            <svg class="h-6" fill="none" stroke="currentColor" viewBox="0 0 24 24">
                <path stroke-linecap="round" stroke-linejoin="round" stroke-width="2"
                    d="M21 21l-6-6m2-5a7 7 0 11-14 0 7 7 0 0114 0z" />
            </svg>
        </button>

        <!-- 📞 Contact -->
        <a href="{{ route('contact') }}"
            class="menu-item {{ request()->routeIs('contact') ? 'active text-blue-500' : 'text-gray-600' }} flex flex-col items-center justify-center w-16 h-16 rounded-lg hover:bg-blue-50">
            <svg fill="currentColor" class="w-6 h-6 mb-1" version="1.1" id="Filled_Icons"
                xmlns="http://www.w3.org/2000/svg" xmlns:xlink="http://www.w3.org/1999/xlink" x="0px" y="0px"
                viewBox="0 0 24 24" enable-background="new 0 0 24 24" xml:space="preserve">
                <g id="Waypoint-Filled">
                    <path d="M13,21l-3-7l-7-3l19-9L13,21z" />
                </g>
            </svg>
            <span class="text-xs font-medium">تواصل</span>
        </a>

        <!-- 🛒 Cart -->
        <a href="{{ route('cart') }}"
            class="menu-item {{ request()->routeIs('cart') ? 'active text-blue-500' : 'text-gray-600' }} flex flex-col items-center justify-center w-16 h-16 rounded-lg hover:bg-blue-50 relative">
            <svg class="w-6 h-6 mb-1" fill="currentColor" viewBox="0 0 24 24">
                <path
                    d="M7 18c-1.1 0-1.99.9-1.99 2S5.9 22 7 22s2-.9 2-2-0.9-2-2-2zM1 2v2h2l3.6 7.59-1.35 2.45c-0.16.28-0.25.61-0.25 0.96 0 1.1 0.9 2 2 2h12v-2H7.42c-0.14 0-0.25-0.11-0.25-0.25l0.03-0.12 0.9-1.63h7.45c0.75 0 1.41-0.41 1.75-1.03l3.58-6.49c0.08-0.14 0.12-0.31 0.12-0.48 0-0.55-0.45-1-1-1H5.21l-0.94-2H1zm16 16c-1.1 0-1.99 0.9-1.99 2s0.89 2 1.99 2 2-0.9 2-2-0.9-2-2-2z" />
            </svg>
            <span class="text-xs font-medium">السلة</span>

            <!-- Badge -->
            <span id="app-bar-cart-count"
                class="absolute top-1 right-3 bg-red-500 text-white text-xs rounded-full w-5 h-5 flex items-center justify-center">00
            </span>
        </a>
    </div>
</nav>

<!-- Search Modal/Popup -->
<div id="searchModal" class="hidden fixed top-0 left-0 z-40 flex items-end w-full p-2">
    <div class="w-full bg-gray-50 rounded-t-2xl p-6 modal-open shadow shadow-lg">
        <div class="flex items-center justify-between mb-4">
            <h2 class="text-xl font-bold text-gray-900">ابحث عن المنتجات</h2>
            <button id="closeSearch" class="text-gray-500 hover:text-gray-700">
                <svg class="w-6 h-6" fill="none" stroke="currentColor" viewBox="0 0 24 24">
                    <path stroke-linecap="round" stroke-linejoin="round" stroke-width="2" d="M6 18L18 6M6 6l12 12" />
                </svg>
            </button>
        </div>

        <!-- Search Input -->
    <!-- Search Input + Button -->
<form action="{{ route('products') }}" method="GET" class="relative mb-4 flex">
    
    <!-- Input -->
    <div class="relative w-full">
        <svg class="absolute right-3 top-3 w-5 h-5 text-gray-400" fill="none" stroke="currentColor"
            viewBox="0 0 24 24">
            <path stroke-linecap="round" stroke-linejoin="round" stroke-width="2"
                d="M21 21l-6-6m2-5a7 7 0 11-14 0 7 7 0 0114 0z" />
        </svg>

        <input 
            type="text"
            name="q"
            id="searchInput"
            placeholder="ماذا تبحث عن؟"
            class="w-full pr-10 pl-4 py-3 border border-gray-300 rounded-lg
                   focus:outline-none focus:border-green-500 focus:ring-2 focus:ring-green-200"
        >
    </div>

    <!-- Search Button -->
    <button 
        type="submit"
        class="ml-2 px-4 py-3 bg-green-600 text-white rounded-lg 
               hover:bg-green-700 transition">
        بحث
    </button>

</form>


        <!-- Search Results/Suggestions -->
        <div id="searchResults" class="space-y-2 max-h-64 overflow-y-auto">
            <div class="text-gray-500 text-sm text-center py-8">ابدأ البحث عن المنتجات</div>
        </div>


    </div>
</div>
</div>

<script>
    // Get elements
    const searchBtn = document.getElementById('searchBtn');
    const searchModal = document.getElementById('searchModal');
    const closeSearch = document.getElementById('closeSearch');
    const searchInput = document.getElementById('searchInput');
    const searchResults = document.getElementById('searchResults');
    const menuItems = document.querySelectorAll('.menu-item');


    // Open search modal
    searchBtn.addEventListener('click', () => {
        searchModal.classList.remove('hidden');
        searchInput.focus();
    });

    // Close search modal
    closeSearch.addEventListener('click', () => {
        searchModal.classList.add('hidden');
        searchInput.value = '';
        searchResults.innerHTML =
            '<div class="text-gray-500 text-sm text-center py-8">ابدأ البحث عن المنتجات</div>';
    });

    // Close modal when clicking outside
    searchModal.addEventListener('click', (e) => {
        if (e.target === searchModal) {
            searchModal.classList.add('hidden');
            searchInput.value = '';
            searchResults.innerHTML =
                '<div class="text-gray-500 text-sm text-center py-8">ابدأ البحث عن المنتجات</div>';
        }
    });

    // Set search from suggestions
    function setSearch(term) {
        searchInput.value = term;
        searchInput.dispatchEvent(new Event('input'));
    }

    // Menu item selection
    menuItems.forEach(item => {
        item.addEventListener('click', (e) => {
            if (e.target.closest('#searchBtn')) return;

            menuItems.forEach(i => i.classList.remove('active', 'text-blue-500'));
            item.classList.add('active', 'text-blue-500');

            const menu = item.dataset.menu;
            console.log('Selected menu:', menu);
        });
    });

    // Close search on Escape key
    document.addEventListener('keydown', (e) => {
        if (e.key === 'Escape' && !searchModal.classList.contains('hidden')) {
            searchModal.classList.add('hidden');
            searchInput.value = '';
            searchResults.innerHTML =
                '<div class="text-gray-500 text-sm text-center py-8">ابدأ البحث عن المنتجات</div>';
        }
    });
</script>
