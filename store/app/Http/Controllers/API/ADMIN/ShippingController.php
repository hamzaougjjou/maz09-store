<?php

namespace App\Http\Controllers\API\ADMIN;
use App\Http\Controllers\Controller;
use App\Models\Shipping;
use Illuminate\Http\Request;
use Illuminate\Support\Facades\Cache;

class ShippingController extends Controller
{
    // استرجاع بيانات الشحن
    public function show()
    {
        $shipping = Shipping::find(1);
        return response()->json($shipping);
    }

    // حفظ أو تحديث بيانات الشحن (دائمًا ID = 1)
    public function store(Request $request)
    {
        $validated = $request->validate([
            'price' => 'required|numeric',
            'estimated_delivery_days' => 'nullable|integer',
        ]);

        $shipping = Shipping::find(1);
        if ($shipping) {
            $shipping->price = $validated["price"];
            $shipping->estimated_delivery_days = $validated["estimated_delivery_days"];
            $shipping->save(); // الحفظ مع التأكد من أن id يظل 1
        }else{
            $shipping = Shipping::create([
                'id'=>1,
                'price' => $validated["price"],
                'estimated_delivery_days' => $validated["estimated_delivery_days"]
            ]);
        }

        Cache::forget("shipping");
        return response()->json(['message' => 'تم حفظ معلومات الشحن بنجاح!', 'shipping' => $shipping]);
    }
}