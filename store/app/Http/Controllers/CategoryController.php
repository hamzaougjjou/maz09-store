<?php

namespace App\Http\Controllers;

use App\Models\Category;
use App\Models\Product;
use Illuminate\Http\Request;

class CategoryController extends Controller
{


    public function index()
    {
        return "categories";
    }

    public function show($slug)
    {
        //
        $category = Category::where("slug", $slug)->first();
        if (!$category) {
            abort(404);
        }

        $parent_category = null;
        if ($category->parent_id) {
            $parent_category = Category::find($category->parent_id);
        }

        $children_categories = Category::where("parent_id", $category->id)->get();

        $products = Product::where("category_id", $category->id)
            ->orWhere("category_id", $category->parent_id)
            ->get();

        return view("category_item")
            ->with(compact("category", "parent_category", "children_categories", "products"));
    }
}
