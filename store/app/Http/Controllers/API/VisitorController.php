<?php

namespace App\Http\Controllers\API;

use App\Http\Controllers\Controller;
use App\Models\Visitor;
use Illuminate\Http\Request;
use Stevebauman\Location\Facades\Location;

class VisitorController extends Controller
{
    //

    public function trackVisit(Request $request)
    {
        $ipAddress = $request->ip();

        // Get the location information based on the IP address
        $currentUserInfo = Location::get($ipAddress);

        $visitorData = [
            'ip_address' => $ipAddress,
            'client_id' => $request->client_id ?? null,
            'user_agent' => $request->userAgent(),
            'visited_url' => $request->visited_url ? $request->visited_url : null,
            'country' => $currentUserInfo->countryName ?? null,
            'city' => $currentUserInfo->cityName ?? null,
        ];

        // Store visitor data
        Visitor::create($visitorData);

        return response()->json([
            'success' => true,
            'message' => 'Visit tracked successfully',
            'ipAddress' => $ipAddress,
            'currentUserInfo' => $currentUserInfo
        ]);

    }
}
