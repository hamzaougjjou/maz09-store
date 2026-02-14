@extends('layouts.app')

@section('title', $page->title)

@section('content')


    <section class="container mx-auto">


        <div class="px-6 py-8 bg-white min-h-[50vh]">
            <h1 class="text-4xl font-bold text-main-200"
            dir={{ ho_get_text_direction($page->title) }}
            >
               {{ $page->title }}
            </h1>
        
        <div class="px-1 py-2">
               {!! $page->content !!}
        </div>
    </div>

    </section>

@endsection
