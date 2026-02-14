<?php

namespace App\Http\Controllers\API\ADMIN\ARCHIVE;

use App\Http\Controllers\Controller;
use App\Models\Page;
use Illuminate\Support\Facades\Cache;

class PageController extends Controller
{
    //    Get all soft-deleted pages

    public function getDeletedPages()
    {
        $deletedPages = Page::onlyTrashed()->get();
        return response()->json([
            'success' => true,
            'message' => 'pages retrieved successfully',
            'pages' => $deletedPages
        ]);
    }

    // Restore a deleted page by ID
    public function restore($id)
    {
        $page = Page::onlyTrashed()->find($id);

        if (!$page) {
            return response()->json([
                'success' => false,
                'message' => 'page not found or not deleted'
            ], 404);
        }

        $page->restore();
        Cache::delete("pages");
        return response()->json([
            'success' => true,
            'message' => 'page restored successfully'
        ]);
    }

}
