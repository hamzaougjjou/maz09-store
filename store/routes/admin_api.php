<?php

use App\Http\Controllers\API\ADMIN\CourseItemController;
use App\Http\Controllers\API\ADMIN\MediaController;
use App\Http\Controllers\API\ADMIN\ProductTypeController;
use App\Http\Controllers\API\ADMIN\UserController;
use App\Http\Controllers\API\ADMIN\AdminController;
use App\Http\Controllers\API\ADMIN\ConversationController;
use App\Http\Controllers\API\ADMIN\HomeController;
use App\Http\Controllers\API\ADMIN\MessageController;
use App\Http\Controllers\API\ADMIN\SliderController;
use App\Http\Controllers\API\ADMIN\ProductController;
use App\Http\Controllers\API\ADMIN\CategoryController;
use App\Http\Controllers\API\ADMIN\AnlyticsController;
use App\Http\Controllers\API\ADMIN\OrderController;
use App\Http\Controllers\API\ADMIN\ShippingController;
use App\Http\Controllers\API\ADMIN\StoreController;
use App\Http\Controllers\API\ADMIN\SettingController;
use App\Http\Controllers\API\ADMIN\FaqController;
use App\Http\Controllers\API\ADMIN\NewsletterController;
use App\Http\Controllers\API\ADMIN\PageController;

use App\Http\Controllers\API\ADMIN\ARCHIVE\ProductController as ArchiveProductController;
use App\Http\Controllers\API\ADMIN\ARCHIVE\PageController as ArchivePageController;
use App\Http\Controllers\API\ADMIN\ARCHIVE\CategoryController as ArchiveCategoryController;
use App\Http\Controllers\API\ADMIN\ARCHIVE\OrderController as ArchiveOrderController;
use Illuminate\Support\Facades\Route;

// Example admin login route
Route::post('admin/login', [AdminController::class, 'login']);
Route::get('admin/store', [StoreController::class, 'getInfo']);


// Admin routes with prefix '/admin' and JWT authentication middleware
Route::group(['prefix' => 'admin', 'middleware' => ['jwt.auth', 'admin']], function () {

    Route::post('logout', [AdminController::class, 'logout']);

    Route::controller(HomeController::class)->group(function () {
        Route::get('home/info', 'index');
        Route::get('home/best-selling', 'bestSellingProducts');
        Route::get('home/orders', 'orders');
        Route::get('home/users', 'users');
    });

    Route::controller(AnlyticsController::class)->group(function () {
        Route::get('anlytics/users', 'users');
        Route::get('anlytics/orders', 'orders');
        Route::get('anlytics/visitors', 'visitors');
        Route::get('anlytics/visitors-by-country', 'visitorsByCountry');
        Route::get('anlytics/sales', 'sales');
        Route::get('anlytics/orders', 'orders');
    });

    Route::get('admins', [AdminController::class, 'index']);

    Route::post('/store/update', action: [StoreController::class, 'update']);


    Route::get('/conversations', [ConversationController::class, 'conversations']);
    Route::get('/conversations/{id}', [ConversationController::class, 'show']);

    Route::get('/messages/{conversation_id}', [MessageController::class, 'messages']);
    Route::post('/conversations/send-message', [MessageController::class, 'sendMessage']);

    Route::controller(UserController::class)->group(function () {
        Route::get('users', 'index');
        Route::put('/user/toggle-status/{id}', 'toggleUserStatus');
    });


    Route::controller(OrderController::class)->group(function () {
        Route::get('orders', 'index');
        Route::get('orders/{id}', 'show');
        Route::delete('orders/{id}', 'destroy');
        Route::put('/orders/{order}/status', 'updateStatus');

    });

    Route::controller(CategoryController::class)->group(function () {
        Route::get('categories', 'index');
        Route::post('categories', 'store');
        Route::delete('categories/{id}', 'destroy');
        Route::get('categories/{id}', 'show');
        Route::put('categories/{id}', 'update');
        Route::get('parents-categories', action: 'parentsCategories');
        Route::get('categories/{parent_id}/sub-categories', action: 'getSubCategories');
    });

    Route::controller(ProductController::class)->group(function () {
        Route::get('products', 'index');
        Route::post('products', 'store');
        Route::get('/products/{id}', 'show');
        Route::delete('/products/{id}', 'destroy');
    });

    Route::controller(ProductTypeController::class)->group(function () {
        Route::get('product-types', 'index');
    });

    Route::controller(CourseItemController::class)->group(function () {
        Route::get('/course-items/product_id', 'index');  // get all course item 
        Route::post('/course-items/{product_id}', 'store');  // Add a new course item
        Route::delete('/course-items/{item}', 'destroy');  // Delete a course item
    });

    Route::controller(MediaController::class)->group(function () {
        // Fetch all media folders
        Route::get('media/folders', 'folders');
        // Fetch all media files
        Route::get('media/files', 'files');
        // Store a new media file or folder
        Route::post('media', 'store');
        // Show details of a specific media file or folder
        Route::get('media/{id}', 'show');
        // Update the name or details of a specific media file or folder
        Route::put('media/{id}', 'update');
        // Delete a media file or folder
        Route::delete('media/{id}', 'destroy');
    });

    Route::get('/shipping', [ShippingController::class, 'show']);  // GET SHINPPIN INFORMATION
    Route::post('/shipping', [ShippingController::class, 'store']); // UPDATE SHINPPIN INFORMATION

    Route::get('/sliders', [SliderController::class, 'index']);
    Route::post('/sliders', [SliderController::class, 'store']);
    Route::put('/sliders/{id}', [SliderController::class, 'update']);
    Route::delete('/sliders/{id}', [SliderController::class, 'destroy']);

    Route::controller(SettingController::class)->group(function () {
        Route::get('/settings', 'index');
        Route::post('/settings', 'store');
        Route::put('/settings/{id}', 'update');
        Route::delete('/settings/{id}', 'delete');
    });

    Route::controller(FaqController::class)->group(function () {
        Route::get('faqs', 'index');  // جلب جميع الأسئلة
        Route::get('faqs/{id}', 'show');  // جلب جميع الأسئلة
        Route::post('faqs', 'store'); // إضافة سؤال
        Route::put('faqs/{faq}', 'update'); // تعديل سؤال
        Route::delete('faqs/{faq}', 'destroy'); // حذف سؤال (حذف ناعم)
        Route::get('faqs/trashed', 'trashed'); // عرض الأسئلة المحذوفة
        Route::post('faqs/restore/{id}', 'restore'); // استعادة سؤال محذوف
    });

    Route::get('/newsletters', [NewsletterController::class, 'index']);

    Route::controller(PageController::class)->group(function () {
        Route::get('/pages', 'index');
        Route::post('/pages', 'store');
        Route::get('/pages/{id}', 'show');
        Route::put('/pages/{id}', 'update');
        Route::delete('/pages/{id}', 'destroy');
    });


    Route::prefix('archive/products')->group(function () {
        Route::get('/', [ArchiveProductController::class, 'getDeletedProducts']);
        Route::post('/restore/{id}', [ArchiveProductController::class, 'restore']);
    });
    Route::prefix('archive/pages')->group(function () {
        Route::get('/', [ArchivePageController::class, 'getDeletedPages']);
        Route::post('/restore/{id}', [ArchivePageController::class, 'restore']);
    });
    Route::prefix('archive/categories')->group(function () {
        Route::get('/', [ArchiveCategoryController::class, 'getDeletedCategories']);
        Route::post('/restore/{id}', [ArchiveCategoryController::class, 'restore']);
    });
    Route::prefix('archive/orders')->group(function () {
        Route::get('/', [ArchiveOrderController::class, 'getDeletedorders']);
        Route::post('/restore/{id}', [ArchiveOrderController::class, 'restore']);
    });

});





