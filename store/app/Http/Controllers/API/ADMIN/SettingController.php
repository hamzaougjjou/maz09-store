<?php
namespace App\Http\Controllers\API\ADMIN;

use App\Http\Controllers\Controller;
use Illuminate\Http\Request;
use App\Models\Setting;
use App\Enums\CodeLocation;
use Illuminate\Support\Facades\Cache;

class SettingController extends Controller
{
    /**
     * Display a list of settings.
     */
    public function index()
    {
        $settings = Setting::latest()->get();
        return response()->json(
            [
                'success' => true,
                'message' => 'Settings retrieved successfully',
                'settings' => $settings
            ]
        );
    }

    /**
     * Store a new setting.
     */
    public function store(Request $request)
    {
        $request->validate([
            'code' => 'required|string',
            'location' => 'required|in:head,footer',
        ]);

        $setting = Setting::create([
            'code' => $request->code,
            'location' => CodeLocation::from($request->location),
        ]);
        
        Cache::forget("settings"); 
        return response()->json(
            [
                'success' => true,
                'message' => 'Settings created successfully',
                'settings' => $setting
            ]
        );
    }

    /**
     * Update an existing setting.
     */
    public function update(Request $request, $id)
    {
        $request->validate([
            'code' => 'required|string',
            'location' => 'required|in:head,footer',
        ]);

        $setting = Setting::findOrFail($id);
        $setting->update([
            'code' => $request->code,
            'location' => CodeLocation::from($request->location),
        ]);
        Cache::forget("settings"); 

        return response()->json(
            [
                'success' => true,
                'message' => 'Settings updated successfully',
                'settings' => $setting
            ]
        );
    }

    /**
     * Delete a setting.
     */
    public function delete($id)
    {
        $setting = Setting::findOrFail($id);
        $setting->delete();
        Cache::forget("settings");
        return response()->json(
            [
                'success' => true,
                'message' => 'tem deleted successfully',
                'settings' => $setting
            ]
        );
    }
}

