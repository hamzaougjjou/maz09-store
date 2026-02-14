<style>
    @keyframes slide-up {
        from {
            opacity: 0;
            transform: translateY(20px);
        }

        to {
            opacity: 1;
            transform: translateY(0);
        }
    }

    .animate-slide-up {
        animation: slide-up 0.3s ease-out;
    }
</style>
<a href="{{ route('cart') }}" class="relative rounded-sm mx-4 flex items-end block">

    <section class="h-fit">
        <span href="{{ route('cart') }}" class="p-2  rounded-lg">
            <img src="{{ asset('/icons/shopping_cart.svg') }}" alt="shopping cart" class="w-10 max-h-10" />
        </span>
        <span id="header-cart-count"
            class="absolute top-1 -right-2 bg-green-600 text-white text-xs rounded-full w-5 h-5 flex items-center justify-center">
            00
        </span>
    </section>

    <p class="pb-6 bg-red-90g0">
        <span class="text-sm hidden md:inline" id="header-cart-total">0.00</span>
        <span class="text-sm hidden md:inline">{{ $store->currency }}</span>
    </p>

</a>


<div id="cart-pop-up" class="fixed bottom-[90px] lg:bottom-6 left-6 z-[9999999] p-0"></div>