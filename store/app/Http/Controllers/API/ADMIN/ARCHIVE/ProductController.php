<?php

namespace App\Http\Controllers\API\ADMIN\ARCHIVE;

use App\Http\Controllers\Controller;
use App\Models\Product;

class ProductController extends Controller
{
    //    Get all soft-deleted products

    public function getDeletedProducts()
    {
        $deletedProducts = Product::onlyTrashed()->get();
        return response()->json([
            'success' => true,
            'message' => 'products retrieved successfully',
            'products' => $deletedProducts
        ]);
    }

    // Restore a deleted product by ID
    public function restore($id)
    {
        $product = Product::onlyTrashed()->find($id);

        if (!$product) {
            return response()->json([
                'success' => false,
                'message' => 'Product not found or not deleted'
            ], 404);
        }

        $product->restore();

        return response()->json([
            'success' => true,
            'message' => 'Product restored successfully'
        ]);
    }

}
