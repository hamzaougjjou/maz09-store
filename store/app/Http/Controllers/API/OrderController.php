<?php

namespace App\Http\Controllers\API;

use App\Http\Controllers\Controller;
use App\Http\Requests\OrderRequest;
use App\Services\OrderService;
use Illuminate\Http\JsonResponse;

class OrderController extends Controller
{
    protected $orderService;

    public function __construct(OrderService $orderService)
    {
        $this->orderService = $orderService;
    }

    /**
     * Store a newly created order in storage.
     */
    public function store(OrderRequest $request): JsonResponse
    {
        $order = $this->orderService->createOrder($request);

        if (!$order) {
            return response()->json([
                'success' => false,
                'message' => 'لم يتم تأكيد طلبيتكم',
            ], 400);
        }

        return response()->json([
            'success' => true,
            'message' => 'لقد تم تأكيد طلبيتكم',
            'order' => $order,
        ], 201);
    }
}
