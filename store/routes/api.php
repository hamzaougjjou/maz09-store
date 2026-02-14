<?php

use App\Http\Controllers\API\VisitorController;
use Illuminate\Support\Facades\Route;
use App\Http\Controllers\API\CartController;



Route::post('track-visits', action: [VisitorController::class , 'trackVisit']);
Route::post('/check-cart-items', [CartController::class, 'checkCartItems']);



require __DIR__ . '/admin_api.php';


















































































// Route::post('/verify-email', [VerificationController::class, 'verifyEmail']);
// Route::post('/cart/add-ajax', [CartController::class, 'addAjax'])->name('cart.add.ajax');