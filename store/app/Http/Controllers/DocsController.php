<?php
namespace App\Http\Controllers;
class DocsController extends Controller
{
    public function index()
    {
        return response()->file(public_path('docs/index.html'));
    }
}
