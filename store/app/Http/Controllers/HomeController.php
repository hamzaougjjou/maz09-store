<?php

namespace App\Http\Controllers;

use App\Enums\SliderLocation;
use App\Models\Category;
use App\Models\Faq;
use App\Models\HomeReview;
use App\Models\Product;
use App\Models\Slider;
use Illuminate\Http\Request;

class HomeController extends Controller
{
    //
    public function index(Request $request)
    {

        $sliders = Slider::all();
        $reviews = HomeReview::get();

        $category_search_slug = $request->input("category");

        $faqs = Faq::latest('id')->get(["question", "answer"]);
        $offers = Product::whereNotNull("discount_price")->latest()->limit(5)->get();
        $featured_products = Product::where("featured",true)->latest()->limit(5)->get();


        return view("home")
            ->with(compact([
                "sliders",
                "featured_products",
                "reviews",
                "offers",
                "faqs"]
            ));
    }

    public function featuredProducts()
    {
        $products = Product::where("featured", true)->limit(4)
            ->withCount('reviews')
            ->get();
        if (!$products)
            return [];
        return $products;
    }
    public function offerProducts()
    {
        $products = Product::
            where("discount_price", "!=", null)
            ->limit(3)
            ->get();
        if (!$products)
            return [];
        return $products;
    }
    public function bestSelling()
    {
        $products = Product::inRandomOrder()
            ->limit(3)
            ->get();
        if (!$products)
            return [];
        return $products;
    }
}


