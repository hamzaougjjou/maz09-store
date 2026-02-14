<?php

namespace App\Http\Controllers\API\ADMIN\ARCHIVE;

use App\Http\Controllers\Controller;
use App\Models\Category;
use Illuminate\Support\Facades\Cache;

class CategoryController extends Controller
{
    //    Get all soft-deleted pages

    public function getDeletedCategories()
    {
        $deletedCategories = Category::onlyTrashed()->get();
        return response()->json([
            'success' => true,
            'message' => 'Categories retrieved successfully',
            'categories' => $deletedCategories
        ]);
    }

    // Restore a deleted page by ID
    public function restore($id)
    {
        $category = Category::onlyTrashed()->find($id);

        if (!$category) {
            return response()->json([
                'success' => false,
                'message' => 'category not found or not deleted'
            ], 404);
        }

        $category->restore();
        Cache::delete("global_categories");
        return response()->json([
            'success' => true,
            'message' => 'category restored successfully'
        ]);
    }

}
