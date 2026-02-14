<?php

namespace App\Http\Controllers\API\ADMIN;
use App\Http\Controllers\Controller;
use Illuminate\Http\Request;
use App\Models\User; // Assuming admins are stored in the users table
use App\Http\Requests\AdminLoginRequest;
use Tymon\JWTAuth\Facades\JWTAuth;
use Illuminate\Support\Facades\Auth;

class AdminController extends Controller
{


    //get all admins in the systeme ( users with role admin )
    public function index(Request $request)
    {
        $query = User::where('role', 'admin'); // Adjust this if you're using a roles relationship or pivot table

        // Check for search input in first_name or last_name
        if ($request->has('search')) {
            $search = $request->input('search');
            $query->where(function ($q) use ($search) {
                $q->where('first_name', 'like', "%{$search}%")
                    ->orWhere('last_name', 'like', "%{$search}%");
            });
        }

        // Get results with optional pagination
        $admins = $query->get(); // Use ->paginate(10) for pagination if desired

        return response()->json([
            "success" => true,
            "message" => 'admins retrieved successfully',
            "admins" => $admins
        ], 200);

    }


    public function login(AdminLoginRequest $request)
    {
        // بيانات الاعتماد للمحاولة
        $credentials = $request->only('email', 'password');

        // إضافة شرط التحقق من دور المستخدم
        $credentials['role'] = 'admin';

        // محاولة تسجيل الدخول
        if (!$token = Auth::guard('api')->attempt($credentials)) {
            return response()->json(['error' => 'Unauthorized'], 401);
        }

        // جلب المستخدم المصادق عليه
        $user = Auth::guard('api')->user();

        // جلب وقت انتهاء صلاحية التوكن
        $tokenTTL = JWTAuth::factory()->getTTL();

        return response()->json([
            "success" => true,
            "auth" => [
                'token' => $token,
                'expires_in' => $tokenTTL * 60, // تحويل الدقائق إلى ثوانٍ
            ],
            'user' => [
                'id' => $user->id,
                'name' => $user->name,
                'first_name' => $user->first_name,
                'last_name' => $user->last_name,
                'email' => $user->email,
                'role' => $user->role,
            ],
        ]);
    }


    /**
     * Admin Logout
     * @param  \Illuminate\Http\Request  $request
     * @return \Illuminate\Http\JsonResponse
     */
    public function logout(Request $request)
    {
        try {
            // Invalidate the token
            Auth::guard('api')->logout();

            return response()->json([
                'success' => true,
                'message' => 'Successfully logged out',
            ]);
        } catch (\Exception $e) {
            return response()->json([
                'success' => false,
                'error' => 'Could not log out',
            ], 500);
        }
    }
}
