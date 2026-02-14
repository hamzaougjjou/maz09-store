@extends('layouts.app')

@section('title', $store->name . '| جميع المنتجات ')

<link rel="stylesheet" href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/6.4.0/css/all.min.css">
@section('content')



    <!-- Offered Products -->
    <section class="py-1">
        <div class="mx-auto">

            <h2
                class="rtl text-4xl font-bold text-transparent bg-clip-text bg-gradient-to-r
                             from-blue-500 to-green-400 py-& p-2">
                جميع المنتجات
            </h2>
            <br />



            <section class="mx-auto md:flex  justify-evenly flex-wrap block">
                <div class="flex-0 sticky top-0 px-2 md:py-0 z-50 mx-auto">
                    @include('products.aside')
                </div>
                <div class="-mt-8 flex-1 md:px-8 flex justify-center sm:mt-2">
                    @if (count($products) > 0)
                        @include('products.all-products')
                    @else
                        @include('products.no-products')
                    @endif
                </div>

            </section>

    </section>

    @include('products.pagination')


@endsection
