<?php

namespace App\Providers;

use App\Models\Shipping;
use Illuminate\Support\Facades\View;
use Illuminate\Support\ServiceProvider;
use App\Models\Category;
use App\Models\Store;
use App\Models\Page;
use App\Models\Setting;
use Illuminate\Support\Facades\Cache;

class AppServiceProvider extends ServiceProvider
{
    /**
     * Register any application services.
     */
    public function register(): void
    {
        //
    }

    /**
     * Bootstrap any application services.
     */
    public function boot(): void
    {
        
        try {
            $store = Cache::get("store");
            if (!$store) {
                $store = Store::first();
                Cache::put('store', $store, now()->addDay());
            }

            $shipping = Cache::get("shipping");
            if (!$shipping) {
                $shipping = Shipping::first();
                Cache::put('shipping', $shipping, now()->addDay());
            }

            $global_categories = Cache::get("global_categories");
            if (!$global_categories) {
                $global_categories = Category::get(); // Retrieve categories from the database
                Cache::put('global_categories', $global_categories, now()->addDay());
            }

            $settings = Cache::get("settings");
            if (!$settings) {
                $settings = Setting::all();
                Cache::put('settings', $settings, now()->addDay());
            }
           
            $pages = Cache::get("pages");
            if (!$pages) {
                $pages = Page::where('is_static' , false)->get();
                Cache::put('pages', $pages, now()->addDay());
            }

        } catch (\Exception $e) {

        }

        View::share([
            'global_categories' => $global_categories ?? [],
            "store" => $store ?? ["id" => 1],
            "shipping" => $shipping ?? ["id" => 1],
            "settings" => $settings ?? [],
            "pages" => $pages ?? []
        ]); // Share data globally with all views
    }

}