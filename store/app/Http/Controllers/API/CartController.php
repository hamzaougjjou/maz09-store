<?php

namespace App\Http\Controllers\API;

use App\Http\Controllers\Controller;
use App\Models\Product;
use Illuminate\Http\Request;

class CartController extends Controller
{
    public function checkCartItems(Request $request)
    {
        $productIds = $request->input('product_ids', []);
        // جلب المنتجات التي لا تزال موجودة في قاعدة البيانات
        $existingProducts = Product::whereIn('id', $productIds)->pluck('id')->toArray();
        return response()->json($existingProducts);
    }
}
