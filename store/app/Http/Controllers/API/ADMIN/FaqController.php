<?php
namespace App\Http\Controllers\API\ADMIN;

use App\Http\Controllers\Controller;
use App\Models\Faq;
use Illuminate\Http\Request;

class FaqController extends Controller
{
    /**
     * Display a listing of the FAQs.
     */
    public function index()
    {
        $faqs = Faq::latest('id')->get();
        return response()->json($faqs);
    }

    public function show($id)
    {
        $faq = Faq::find($id);
        if (!$faq) {
            return response()->json(['message' => 'FAQ Not  found'], 404);
        }
        return response()->json(['message' => 'FAQ retrieved successfully', 'faq' => $faq]);
    }

    /**
     * Store a newly created FAQ in storage.
     */
    public function store(Request $request)
    {
        $validated = $request->validate([
            'question' => 'required|string|max:255',
            'answer' => 'required|string',
        ]);

        $faq = Faq::create($validated);

        return response()->json(['message' => 'FAQ added successfully', 'faq' => $faq], 201);
    }

    /**
     * Update the specified FAQ in storage.
     */
    public function update(Request $request, Faq $faq)
    {
        $validated = $request->validate([
            'question' => 'required|string|max:255',
            'answer' => 'required|string',
        ]);

        $faq->update($validated);

        return response()->json(['message' => 'FAQ updated successfully', 'faq' => $faq]);
    }

    /**
     * Soft delete the specified FAQ.
     */
    public function destroy(Faq $faq)
    {
        $faq->delete();
        return response()->json(['message' => 'FAQ deleted successfully']);
    }

    /**
     * Display a list of deleted FAQs.
     */
    public function trashed()
    {
        $faqs = Faq::onlyTrashed()->get();
        return response()->json($faqs);
    }

    /**
     * Restore a deleted FAQ.
     */
    public function restore($id)
    {
        $faq = Faq::onlyTrashed()->findOrFail($id);
        $faq->restore();
        return response()->json(['message' => 'FAQ restored successfully']);
    }
}
