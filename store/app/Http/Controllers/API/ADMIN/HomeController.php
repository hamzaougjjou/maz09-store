<?php
namespace App\Http\Controllers\API\ADMIN;
use App\Http\Controllers\Controller;
use App\Models\Order;
use App\Models\OrderItem;
use App\Models\Product;
use App\Models\User;
use App\Models\Visitor;
use Illuminate\Support\Carbon;
use App\Enums\OrderStatus;
use Illuminate\Http\Request;

class HomeController extends Controller
{

    public $startDate;
    public $endDate;

    public function __construct(Request $request)
    {
        $this->startDate = $request->input('start_date')
            ? Carbon::parse($request->input('start_date'))->startOfDay()
            : Carbon::now()->startOfMonth();

        $this->endDate = $request->input('end_date')
            ? Carbon::parse($request->input('end_date'))->endOfDay()
            : Carbon::now()->endOfMonth();
    }

    //heading info in dashboard home page
    public function index()
    {

        $orders = Order::
            whereBetween('created_at',[$this->startDate , $this->endDate]);

        $total_sales = $orders
            ->where('order_status', OrderStatus::COMPLETED)
            ->sum('amount');

        $usersCount = User::where('role', 'user')
            ->whereBetween('created_at',[$this->startDate , $this->endDate])
            ->count();

        $visits = Visitor::
            whereBetween('created_at',[$this->startDate , $this->endDate])
            ->count();

        $visitors = Visitor::whereNotNull("client_id")
            ->whereBetween('created_at',[$this->startDate , $this->endDate])
            ->distinct('client_id') // جلب client_id الفريد
            ->count('client_id'); // عدّ عدد القيم الفريدة



        return response()->json([
            "success" => true,
            "message" => 'data retrieved successfully',
            "info" => "this statistics is only for current Month 1->30",

            "data" => [

                "total_sales" => $total_sales,

                "users_count" => $usersCount,

                "visitors" => $visitors,

                "visits" => $visits,

                "orders_count" => Order::whereBetween('created_at',[$this->startDate , $this->endDate])->count(),
                "products_count" => Product::whereBetween('created_at',[$this->startDate , $this->endDate])->count(),
            ]

        ], 200);

    }


    public function bestSellingProducts()
    {
        $products_high_ordered = Product::select('products.id')
            ->join('order_items', 'order_items.product_id', '=', 'products.id')
            ->selectRaw('SUM(order_items.quantity) as total_sold')
            ->groupBy('products.id')
            ->orderBy('total_sold', 'desc')
            ->limit(6)
            ->get();


        // Step 1: Extract the product IDs
        $product_ids = $products_high_ordered->pluck('id');

        $bestSellingProducts = Product::whereIn('id', $product_ids)->get();

        foreach ($bestSellingProducts as $product) {
            // $product->image = $this->getFilePath($product->image_id);
            $sales = 0;
            $revenue = 0;

            $orderItems = OrderItem::where('product_id', $product->id)->get();

            $sales = $orderItems->sum('quantity');
            $revenue = $orderItems->sum(function ($orderItem) {
                return $orderItem->quantity * $orderItem->price;
            });

            $product->sales = [
                "totale_sales" => $sales,
                "revenue" => $revenue
            ];
        }

        // Use reverse() method to reverse the collection
        // $bestSellingProducts = $bestSellingProducts->reverse();

        return response()->json([
            "success" => true,
            "message" => 'products retrieved successfully',
            "products" => $bestSellingProducts->values() // Ensure collection is indexed by numbers

        ], 200);
    }


    public function orders()
    {

        $orders = Order::withCount('orderItems')
            ->latest()
            ->limit(6)
            ->get();

        foreach ($orders as $order) {
            # code...
            $order->date = $order->created_at->toDateTimeString();
        }

        return response()->json([
            "success" => true,
            "message" => 'orders retrieved successfully',
            "orders" => $orders
        ], 200);
    }




    public function users()
    {
        $users = User::where("role", 'user')
            ->latest()
            ->limit(6)
            ->get();

        foreach ($users as $user) {
            # code...
            $user->joined_at = $user->created_at->diffForHumans();
            $user->name = $user->name;
        }

        return response()->json([
            "success" => true,
            "message" => 'users retrieved successfully',
            "users" => $users
        ], 200);
    }

}
