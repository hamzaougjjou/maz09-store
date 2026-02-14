<?php
namespace App\Http\Controllers\API\ADMIN;

use App\Http\Controllers\Controller;
use App\Models\Order;
use App\Models\Visitor;
use Carbon\Carbon;
use Carbon\CarbonPeriod;
use DB;
use Illuminate\Http\Request;
use App\Enums\OrderStatus;

class AnlyticsController extends Controller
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

    //get users analytycs
    public function users()
    {


        // Create a list of days between the start and end dates
        $dateRange = [];
        $period = CarbonPeriod::create($this->startDate, $this->endDate);

        foreach ($period as $date) {
            $dateRange[] = [
                'created_day' => $date->format('Y-m-d'),
                'user_count' => 0
            ];
        }

        // Fetch user data grouped by day within the date range
        $usersByDay = Visitor::select(
            DB::raw('DATE(created_at) as created_day'),
            DB::raw('COUNT(DISTINCT client_id) as user_count')
        )
            ->whereBetween('created_at', [$this->startDate, $this->endDate])
            ->groupBy('created_day')
            ->orderBy('created_day')
            ->get();

        $visitors = Visitor::whereNotNull("client_id")
            ->whereBetween('created_at', [$this->startDate, $this->endDate])
            ->distinct('client_id') // جلب client_id الفريد
            ->count('client_id'); // عدّ عدد القيم الفريدة

        // Merge the date range and user data
        $dataResult = [];
        foreach ($dateRange as $day) {
            $match = $usersByDay->firstWhere('created_day', $day['created_day']);
            $dataResult[] = $match ? $match : $day;
        }

        // Return JSON response
        return response()->json([
            'success' => true,
            'message' => 'Users retrieved successfully',
            'total_visitors' => $visitors,
            'users_by_days' => $dataResult,
        ]);
    }


    public function visitors()
    {


        // Retrieve visitors within the specified range
        $visitorsByDay = Visitor::select(DB::raw('DATE(created_at) as created_date'), DB::raw('COUNT(*) as visitors_count'))
            ->whereBetween(DB::raw('DATE(created_at)'), [$this->startDate, $this->endDate])
            ->groupBy('created_date')
            ->get();

        // Create the date range array between the start and end date
        $dateRange = [];
        while ($this->startDate <= $this->endDate) {
            $dateRange[] = [
                'created_date' => $this->startDate->format('Y-m-d'),
                'visitors_count' => 0
            ];
            $this->startDate->addDay();
        }

        // Merge visitorsByDay with the complete date range
        $dataResult = [];
        foreach ($dateRange as $day) {
            $match = $visitorsByDay->firstWhere('created_date', $day['created_date']);
            $dataResult[] = $match ? $match : $day;
        }

        // Return JSON response
        return response()->json([
            'success' => true,
            'message' => "Visitors retrieved successfully",
            'visitors' => $dataResult,
        ]);
    }

    public function visitorsByCountry(Request $request)
    {


        // Retrieve visitors count by country within the specified date range using Eloquent
        $visitorsByCountry = Visitor::select('country', DB::raw('count(id) as visitors_count'))
            ->whereBetween('created_at', [$this->startDate, $this->endDate])
            ->groupBy('country')
            ->get();


        // Return response in JSON format
        return response()->json([
            'success' => true,
            'message' => 'Visitors retrieved successfully',
            'visitors' => $visitorsByCountry,
        ]);
    }



    public function orders()
    {
        $order_statuses = OrderStatus::cases();
        $orders = Order::withTrashed()
            ->whereBetween('created_at', [$this->startDate, $this->endDate])
            ->select('order_status', DB::raw('COUNT(*) as count'))
            ->groupBy('order_status')
            ->pluck('count', 'order_status');

        // تعيين القيم الافتراضية (0) للحالات غير الموجودة
        $formattedOrders = [];
        foreach ($order_statuses as $status) {
            $formattedOrders[$status->value] = $orders[$status->value] ?? 0;
        }

        return response()->json([
            'success' => true,
            'message' => "orders retrieved successfully",
            "orders" => $formattedOrders,
        ]);
    }

    public function sales()
    {
        // جلب إجمالي المبيعات لكل يوم، بما في ذلك الطلبات المحذوفة
        $salesByDay = Order::withTrashed()
            ->select(DB::raw('DATE(created_at) as created_date'), DB::raw('SUM(amount) as total_sales'))
            ->where('order_status', OrderStatus::COMPLETED)
            ->whereBetween('created_at', [$this->startDate, $this->endDate])
            ->groupBy('created_date')
            ->pluck('total_sales', 'created_date')
            ->map(fn($value) => (float) $value) // تحويل القيم إلى أعداد عشرية
            ->toArray();

        // إنشاء قائمة بالتواريخ ضمن النطاق الزمني
        $result = [];
        $currentDate = $this->startDate->copy();

        while ($currentDate->lte($this->endDate)) {
            $formattedDate = $currentDate->format('Y-m-d');
            $result[] = [
                'created_date' => $formattedDate,
                'total_sales' => $salesByDay[$formattedDate] ?? 0
            ];
            $currentDate->addDay();
        }

        // إرجاع البيانات كـ JSON
        return response()->json([
            'success' => true,
            'message' => "Sales retrieved successfully",
            'sales' => $result,
        ]);
    }


}