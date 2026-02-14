<?php

namespace App\Http\Controllers;

use App\Http\Requests\OrderRequest;
use App\Models\Product;
use App\Services\OrderService;
use Illuminate\Http\Request;

class CheckoutController extends Controller
{

    protected $orderService;




    public function __construct(OrderService $orderService)
    {
        $this->orderService = $orderService;
    }

    /**
     * Display a listing of the resource.
     */
    public function index(Request $request)
    {
        $product = Product::where("slug", $request->product)->first();

        if ($product)
        return view("checkout")->with(compact("product"));
        return view("checkout");
    }

    /**
     * Store a newly created resource in storage.
     */
    public function store(OrderRequest $request)
    {
        // dd( $request->all() );
        // if ($request->fails()) {
        //     return back()->withErrors($request->errors())->withInput()->withFragment('checkout');
        // }
        
        $orderService = new OrderService();
        $order = $orderService->createOrder($request);
        
        if (!$order) {
            return back()->with("order_error", "لم يتم تأكيد طلبيتكم")->withFragment('checkout');
        }

        return back()->with("order_completed", "لقد ثم تأكيد طلبيتكم")
            ->with('source', $request->product ? "product" : "cart")
            ->withFragment('checkout');
    }

}
