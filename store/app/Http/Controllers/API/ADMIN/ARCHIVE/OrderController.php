<?php

namespace App\Http\Controllers\API\ADMIN\ARCHIVE;

use App\Http\Controllers\Controller;
use App\Models\Order;
use Illuminate\Support\Facades\Cache;

class OrderController extends Controller
{
    //    Get all soft-deleted pages

    public function getDeletedOrders()
    {
        $deletedOrders = Order::onlyTrashed()->withCount("orderItems")->get();

        foreach ($deletedOrders as $order) {
            # code...
            $order->date = $order->created_at->toDateTimeString();
        }

        return response()->json([
            'success' => true,
            'message' => 'orders retrieved successfully',
            'orders' => $deletedOrders
        ]);
    }

    // Restore a deleted page by ID
    public function restore($id)
    {
        $order = Order::onlyTrashed()->find($id);

        if (!$order) {
            return response()->json([
                'success' => false,
                'message' => 'order not found or not deleted'
            ], 404);
        }

        $order->restore();
        Cache::delete("global_Orders");
        return response()->json([
            'success' => true,
            'message' => 'order restored successfully'
        ]);
    }

}
