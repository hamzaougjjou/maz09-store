@extends('layouts.app')

@section('title', $store->name . ' | من نحن ')

@section('content')

    <div class="container mx-auto px-4 py-8">
        <h1 class="text-2xl font-bold mb-8 text-right">من نحن - {{ $store->name }}</h1>

        <div class="flex flex-col md:flex-row-reverse gap-8 sm:gap-1 md:gap-1">
        </div>
    </div>
@endsection
