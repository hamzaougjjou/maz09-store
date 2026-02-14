<?php

namespace App\Http\Controllers\API\ADMIN;
use App\Http\Controllers\Controller;
use App\Models\Page;
use Illuminate\Http\Request;
use Illuminate\Support\Facades\Cache;

class PageController extends Controller
{// جلب جميع الصفحات
    public function index()
    {
         return response()->json([
            "success" => true,
            "pages" => Page::latest('id')->get(),
            'message' => 'pages retrieved successfully'
        ]);
    }

    // إنشاء صفحة جديدة
    public function store(Request $request)
    {
        $validated = $request->validate([
            'title' => 'required|string',
            'content' => 'required|string'
        ]);

        $page = Page::create($validated);
        Cache::forget("pages");
        return response()->json([
            "success" => true,
            "page" => $page,
            'message' => 'Page created successfully'
        ]);
    }

    // جلب صفحة معينة
    public function show($id)
    {
        $page = Page::findOrFail($id);
        return response()->json([
            "success" => true,
            "page" => $page,
            'message' => 'Page deleted successfully'
        ]);
    }

    // تحديث صفحة
    public function update(Request $request, $id)
    {

        $validated = $request->validate([
            'title' => 'required|string',
            'content' => 'required|string'
        ]);
        $page = Page::findOrFail($id);
        $page->update($validated);
        Cache::forget("pages");
        return response()->json([
            "success" => true,
            "page" => $page,
            'message' => 'Page updated successfully'
        ]);
    }

    // حذف صفحة ديناميكية فقط
    public function destroy($id)
    {
        $page = Page::findOrFail($id);

        if ($page->is_static) {
            return response()->json(['error' => 'Cannot delete a static page'], 403);
        }

        $page->delete();
        Cache::forget("pages");
        return response()->json(['message' => 'Page deleted successfully']);
    }
}
