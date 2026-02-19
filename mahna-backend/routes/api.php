<?php

use Illuminate\Support\Facades\Route;
use App\Http\Controllers\Admin\AuthController as AdminAuthController;
use App\Http\Controllers\Api\AuthController;
use App\Http\Controllers\ChatBotController;
use App\Http\Controllers\ChatBotControllerWithGemni2;
use App\Http\Controllers\Api\VendorController;


header('Access-Control-Allow-Origin: *');
header('Access-Control-Allow-Methods: POST, GET, OPTIONS, PUT, DELETE');
header('Access-Control-Allow-Headers: Content-Type, X-Auth-Token, Origin, Authorization');

/*
|--------------------------------------------------------------------------
| طرق المصادقة للمستخدمين (User Auth Routes)
|--------------------------------------------------------------------------
*/
Route::post('/register', [AuthController::class, 'register']);
Route::post('/login', [AuthController::class, 'login']);

// طرق محمية بالتوكن (Protected Routes)
Route::middleware('auth:sanctum')->group(function () {
    Route::post('/logout', [AuthController::class, 'logout']);
    Route::get('/user', [AuthController::class, 'user']);
    Route::put('/user/update', [AuthController::class, 'updateProfile']);
    Route::put('/user/change-password', [AuthController::class, 'changePassword']);

    /*
    |----------------------------------------------------------------------
    | طرق التاجر (Vendor Routes)
    |----------------------------------------------------------------------
    */
    Route::prefix('vendor')->group(function () {
        // بيانات المتجر
        Route::get('/store', [VendorController::class, 'getStore']);
        Route::post('/store', [VendorController::class, 'updateStore']);

        // المنتجات
        Route::get('/products', [VendorController::class, 'getProducts']);
        Route::post('/products', [VendorController::class, 'addProduct']);
        Route::post('/products/{id}', [VendorController::class, 'updateProduct']);
        Route::delete('/products/{id}', [VendorController::class, 'deleteProduct']);

        // الطلبات
        Route::get('/orders', [VendorController::class, 'getOrders']);
        Route::put('/orders/{id}/status', [VendorController::class, 'updateOrderStatus']);

        // الإحصائيات
        Route::get('/stats', [VendorController::class, 'getStats']);
    });
});

/*
|--------------------------------------------------------------------------
| طرق الإدارة (Admin Routes)
|--------------------------------------------------------------------------
*/
Route::post('/admin/login', [AdminAuthController::class, 'login']);
Route::post('/admin/logout', [AdminAuthController::class, 'logout'])
    ->middleware(['auth:sanctum', 'is_admin']);

/*
|--------------------------------------------------------------------------
| طرق عامة أخرى (Public Routes)
|--------------------------------------------------------------------------
*/
Route::get('/mehna-bot', [ChatBotController::class, 'chat']);
Route::get('/chat', [ChatBotControllerWithGemni2::class, 'chat']);
Route::post('/orders', [\App\Http\Controllers\OrderController::class, 'store']);
Route::post('/complaints', [\App\Http\Controllers\Admin\ComplaintController::class, 'store']);
Route::get('/app-settings', [\App\Http\Controllers\Admin\AppSettingController::class, 'index']);
Route::get('/locations', [\App\Http\Controllers\Api\AuthController::class, 'getLocations']);
