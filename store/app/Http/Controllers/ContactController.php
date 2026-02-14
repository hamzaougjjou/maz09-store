<?php

namespace App\Http\Controllers;

use App\Mail\ContactMessage;
use App\Models\Contact;
use App\Models\Store;
use Illuminate\Http\Request;
use Illuminate\Support\Facades\Mail;
use Illuminate\Support\Facades\Cache;

class ContactController extends Controller
{
    /**
     * Display a listing of the resource.
     */
    public function index()
    {
        //
       
        return view("contact");
    }


    /**
     * Store a newly created resource in storage.
     */
    public function store(Request $request)
    {
        // Validate incoming data
        $validatedData = $request->validate([
            'name' => 'required|string|max:255',
            'email' => 'required|email|max:255',
            'message' => 'required|string',
            'phone' => 'nullable|string|max:255',
        ]);

        // Create a new message record
        $message = Contact::create([
            'name' => $validatedData['name'] ?? null,
            'email' => $validatedData['email'],
            'phone' => $validatedData['phone'] ?? null,
            'message' => $validatedData['message'] ?? null,
        ]);


        // Get admin email from .env
        $adminEmail = Cache::get("store")->email;


        try {
            // Attempt to send the email
            Mail::to($adminEmail)->send(new ContactMessage($message ));
            return back()->with("success", "تم إرسال الرسالة بنجاح");
        
        } catch (\Throwable $th) {
            return back()->with("error", "حدث خطأ أثناء إرسال الرسالة. الرجاء المحاولة مرة أخرى لاحقاً.");
        }
    }
}