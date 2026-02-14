<?php

use App\Http\Controllers\CartController;
use App\Http\Controllers\CategoryController;
use App\Http\Controllers\CheckoutController;
use App\Http\Controllers\ContactController;
use App\Http\Controllers\HomeController;
use App\Http\Controllers\NewsletterController;
use App\Http\Controllers\NotificationController;
use App\Http\Controllers\ProductController;
use App\Http\Controllers\ProfileController;
use App\Http\Controllers\ReviewController;
use App\Http\Controllers\DocsController;
use App\Http\Controllers\PageController;
use Illuminate\Support\Facades\Route;

// صفحات التوثيق
Route::domain('docs.' . config('app.url'))->group(function () {
    Route::get('/', [DocsController::class, 'index'])->name('docs.index');
});

// الرئيسية
Route::get('/', [HomeController::class, 'index'])->name('home');
Route::view('/about',"about")->name('about');

// المتجر والمنتجات
Route::get('/shop', [ProductController::class, 'index'])->name('shop');
Route::get('/products', [ProductController::class, 'index'])->name('products');
Route::get('/products/{slug}', [ProductController::class, 'show'])->name('products.show');
Route::get('/offers', [ProductController::class, 'offers'])->name('offers');

// الفئات
Route::get('/categories', [CategoryController::class, 'index'])->name('categories');
Route::get('/categories/{slug}', [CategoryController::class, 'show'])->name('categories.show');

// السلة والدفع
Route::get('/cart', [CartController::class, 'index'])->name('cart');
Route::get('/checkout', [CheckoutController::class, 'index'])->name('checkout');
Route::post('/checkout', [CheckoutController::class, 'store'])->name('checkout.store');

// الاتصال بنا
Route::get('/contact', [ContactController::class, 'index'])->name('contact');
Route::post('/contact', [ContactController::class, 'store'])->name('contact.store');

// الصفحات الثابتة
Route::get('/pages/{slug}', [PageController::class, 'show'])->name('pages.show');

// الإشعارات
Route::get('/notifications', [NotificationController::class, 'index'])->name('notifications');

// النشرة البريدية
Route::post('/newsletter-subscribe', [NewsletterController::class, 'subscribe'])->name('newsletter.store');

// التقييمات
Route::post('/reviews/store', [ReviewController::class, 'store'])->name('reviews.store');

// لوحة القيادة
Route::get('/dashboard', function () {
    return view('dashboard');
})->middleware(['auth', 'verified'])->name('dashboard');

// الحساب الشخصي
Route::middleware('auth')->group(function () {
    Route::get('/profile', [ProfileController::class, 'edit'])->name('profile.edit');
    Route::patch('/profile', [ProfileController::class, 'update'])->name('profile.update');
    Route::delete('/profile', [ProfileController::class, 'destroy'])->name('profile.destroy');
});

require __DIR__ . '/auth.php';
