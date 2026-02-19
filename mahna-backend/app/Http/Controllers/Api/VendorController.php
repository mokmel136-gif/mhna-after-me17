<?php

namespace App\Http\Controllers\Api;

use App\Http\Controllers\Controller;
use Illuminate\Http\Request;
use Illuminate\Support\Facades\Validator;
use Illuminate\Support\Facades\Storage;
use App\Models\Seller;
use App\Models\Product;
use App\Models\ProductImage;
use App\Models\Order;

class VendorController extends Controller
{
    // ══════════════════════════════════════════════
    //  بيانات المتجر (Store Data)
    // ══════════════════════════════════════════════

    /**
     * جلب بيانات المتجر الحالي
     * GET /api/vendor/store
     *
     * إذا لم يكن هناك سجل للمتجر، ننشئ واحداً فارغاً تلقائياً
     */
    public function getStore(Request $request)
    {
        $user = $request->user();

        // جلب أو إنشاء سجل المتجر تلقائياً
        $seller = Seller::firstOrCreate(
            ['user_id' => $user->user_id],
            ['shop_name' => null, 'shop_description' => null]
        );

        return response()->json([
            'status' => true,
            'data'   => $this->formatSellerResponse($seller),
        ]);
    }

    /**
     * إنشاء أو تحديث بيانات المتجر
     * POST /api/vendor/store
     */
    public function updateStore(Request $request)
    {
        if ($request->hasFile('shop_image')) {
            $file = $request->file('shop_image');
            \Log::info('File Details:', [
                'name' => $file->getClientOriginalName(),
                'mime' => $file->getClientMimeType(),
                'size' => $file->getSize(),
            ]);
        }
        \Log::info('UpdateStore Request All:', $request->all());
        
        $user = $request->user();
        $seller = Seller::where('user_id', $user->user_id)->first();
        $isFirstTime = !$seller || empty($seller->shop_image);

        // إذا كانت الصورة مرسلة كنص وليست ملفاً، نحذفها لتجنب فشل التحقق
        if ($request->has('shop_image') && !$request->hasFile('shop_image')) {
            $request->request->remove('shop_image');
        }

        $rules = [
            'shop_name'           => 'required|string|max:255',
            'email'               => 'required|email|max:255',
            'phone'               => 'required|string|max:20',
            'location'            => 'required|string|max:255',
            'shop_description'    => 'required|string|max:1000',
            'commercial_register' => 'nullable|string|max:255',
        ];

        // التحقق من الصورة: إجبارية فقط في المرة الأولى
        if ($isFirstTime) {
            $rules['shop_image'] = 'required|image|mimes:jpeg,png,jpg,webp,ico,gif|max:2048';
        } else {
            $rules['shop_image'] = 'nullable|image|mimes:jpeg,png,jpg,webp,ico,gif|max:2048';
        }
        
        $validator = Validator::make($request->all(), $rules, [
            'shop_name.required'        => 'اسم المتجر مطلوب',
            'email.required'            => 'البريد الإلكتروني للمتجر مطلوب',
            'phone.required'            => 'رقم هاتف المتجر مطلوب',
            'location.required'         => 'موقع المتجر مطلوب',
            'shop_description.required' => 'وصف المتجر مطلوب',
            'shop_image.required'       => 'صورة المتجر مطلوبة',
            'shop_image.image'          => 'الملف المرفوع يجب أن يكون صورة صحيحة',
            'shop_image.mimes'          => 'الصيغ المسموحة هي: jpeg, png, jpg, webp, ico, gif',
        ]);

        if ($validator->fails()) {
            return response()->json([
                'status'  => false,
                'message' => 'خطأ في التحقق من البيانات',
                'errors'  => $validator->errors(),
            ], 422);
        }

        try {
            // استخدام السجل الموجود أو إنشاء واحد جديد
            if (!$seller) {
                $seller = new Seller();
                $seller->user_id = $user->user_id;
            }
            
            $seller->shop_name = $request->shop_name;
            $seller->email = $request->email;
            $seller->phone = $request->phone;
            $seller->location = $request->location;
            $seller->shop_description = $request->shop_description;
            $seller->commercial_register = $request->commercial_register;

            // رفع صورة المتجر إذا وجدت
            if ($request->hasFile('shop_image')) {
                // حذف الصورة القديمة
                if ($seller->shop_image) {
                    Storage::disk('public')->delete($seller->shop_image);
                }
                $seller->shop_image = $request->file('shop_image')->store('sellers', 'public');
            }

            $seller->save();

            return response()->json([
                'status'  => true,
                'message' => 'تم حفظ بيانات المتجر بنجاح',
                'data'    => $this->formatSellerResponse($seller),
            ]);
        } catch (\Exception $e) {
            \Log::error('Seller save error: ' . $e->getMessage(), [
                'user_id' => $user->user_id,
                'request' => $request->except('shop_image'),
            ]);
            return response()->json([
                'status'  => false,
                'message' => 'حدث خطأ أثناء حفظ البيانات',
                'error'   => config('app.debug') ? $e->getMessage() : null,
            ], 500);
        }
    }

    // ══════════════════════════════════════════════
    //  المنتجات (Products)
    // ══════════════════════════════════════════════

    /**
     * جلب منتجات التاجر
     * GET /api/vendor/products
     */
    public function getProducts(Request $request)
    {
        $user = $request->user();
        $seller = Seller::where('user_id', $user->user_id)->first();

        if (!$seller) {
            return response()->json([
                'status' => true,
                'data'   => [],
            ]);
        }

        $products = Product::where('seller_id', $seller->id)
            ->with('images')
            ->latest()
            ->get();

        return response()->json([
            'status' => true,
            'data'   => $products->map(fn($p) => $this->formatProductResponse($p)),
        ]);
    }

    /**
     * إضافة منتج جديد
     * POST /api/vendor/products
     */
    public function addProduct(Request $request)
    {
        $user = $request->user();
        $seller = Seller::where('user_id', $user->user_id)->first();

        if (!$seller) {
            return response()->json([
                'status'  => false,
                'message' => 'يجب إنشاء بيانات المتجر أولاً',
            ], 400);
        }

        $validator = Validator::make($request->all(), [
            'product_name'   => 'required|string|max:255',
            'description'    => 'nullable|string',
            'price'          => 'required|numeric|min:0',
            'stock_quantity' => 'required|integer|min:0',
            'category'       => 'nullable|string|max:100',
            'images'         => 'nullable|array',
            'images.*'       => 'image|mimes:jpeg,png,jpg|max:2048',
        ], [
            'product_name.required'   => 'اسم المنتج مطلوب',
            'price.required'          => 'السعر مطلوب',
            'stock_quantity.required'  => 'الكمية مطلوبة',
        ]);

        if ($validator->fails()) {
            return response()->json([
                'status'  => false,
                'message' => 'خطأ في البيانات',
                'errors'  => $validator->errors(),
            ], 422);
        }

        $product = Product::create([
            'seller_id'      => $seller->id,
            'product_name'   => $request->product_name,
            'description'    => $request->description,
            'price'          => $request->price,
            'stock_quantity' => $request->stock_quantity,
        ]);

        // رفع صور المنتج
        if ($request->hasFile('images')) {
            foreach ($request->file('images') as $index => $file) {
                $path = $file->store('products', 'public');
                ProductImage::create([
                    'product_id' => $product->id,
                    'image_path' => $path,
                    'is_primary' => $index === 0,
                ]);
            }
        }

        $product->load('images');

        return response()->json([
            'status'  => true,
            'message' => 'تم إضافة المنتج بنجاح',
            'data'    => $this->formatProductResponse($product),
        ], 201);
    }

    /**
     * تحديث منتج
     * POST /api/vendor/products/{id}
     */
    public function updateProduct(Request $request, $id)
    {
        $user = $request->user();
        $seller = Seller::where('user_id', $user->user_id)->first();

        if (!$seller) {
            return response()->json(['status' => false, 'message' => 'متجر غير موجود'], 404);
        }

        $product = Product::where('id', $id)->where('seller_id', $seller->id)->first();

        if (!$product) {
            return response()->json(['status' => false, 'message' => 'المنتج غير موجود'], 404);
        }

        $validator = Validator::make($request->all(), [
            'product_name'   => 'sometimes|string|max:255',
            'description'    => 'nullable|string',
            'price'          => 'sometimes|numeric|min:0',
            'stock_quantity' => 'sometimes|integer|min:0',
            'images'         => 'nullable|array',
            'images.*'       => 'image|mimes:jpeg,png,jpg|max:2048',
        ]);

        if ($validator->fails()) {
            return response()->json([
                'status' => false,
                'errors' => $validator->errors(),
            ], 422);
        }

        $product->update($request->only(['product_name', 'description', 'price', 'stock_quantity']));

        // رفع صور جديدة
        if ($request->hasFile('images')) {
            foreach ($request->file('images') as $index => $file) {
                $path = $file->store('products', 'public');
                ProductImage::create([
                    'product_id' => $product->id,
                    'image_path' => $path,
                    'is_primary' => $product->images->isEmpty() && $index === 0,
                ]);
            }
        }

        $product->load('images');

        return response()->json([
            'status'  => true,
            'message' => 'تم تحديث المنتج بنجاح',
            'data'    => $this->formatProductResponse($product),
        ]);
    }

    /**
     * حذف منتج
     * DELETE /api/vendor/products/{id}
     */
    public function deleteProduct(Request $request, $id)
    {
        $user = $request->user();
        $seller = Seller::where('user_id', $user->user_id)->first();

        if (!$seller) {
            return response()->json(['status' => false, 'message' => 'متجر غير موجود'], 404);
        }

        $product = Product::where('id', $id)->where('seller_id', $seller->id)->first();

        if (!$product) {
            return response()->json(['status' => false, 'message' => 'المنتج غير موجود'], 404);
        }

        // حذف صور المنتج من التخزين
        foreach ($product->images as $image) {
            Storage::disk('public')->delete($image->image_path);
        }

        $product->images()->delete();
        $product->delete();

        return response()->json([
            'status'  => true,
            'message' => 'تم حذف المنتج بنجاح',
        ]);
    }

    // ══════════════════════════════════════════════
    //  طلبات التاجر (Vendor Orders)
    // ══════════════════════════════════════════════

    /**
     * جلب طلبات التاجر
     * GET /api/vendor/orders
     */
    public function getOrders(Request $request)
    {
        $user = $request->user();
        $seller = Seller::where('user_id', $user->user_id)->first();

        if (!$seller) {
            return response()->json(['status' => true, 'data' => []]);
        }

        $query = Order::where('seller_id', $seller->id)->with('user')->latest();

        // تصفية حسب الحالة
        if ($request->has('status') && $request->status !== 'all') {
            $query->where('status', $request->status);
        }

        $orders = $query->get();

        return response()->json([
            'status' => true,
            'data'   => $orders->map(fn($o) => $this->formatOrderResponse($o)),
        ]);
    }

    /**
     * تحديث حالة الطلب
     * PUT /api/vendor/orders/{id}/status
     */
    public function updateOrderStatus(Request $request, $id)
    {
        $user = $request->user();
        $seller = Seller::where('user_id', $user->user_id)->first();

        $order = Order::where('order_id', $id)
            ->where('seller_id', $seller->id)
            ->first();

        if (!$order) {
            return response()->json(['status' => false, 'message' => 'الطلب غير موجود'], 404);
        }

        $validator = Validator::make($request->all(), [
            'status' => 'required|string|in:pending,processing,completed,cancelled',
            'reason' => 'nullable|string|max:500',
        ]);

        if ($validator->fails()) {
            return response()->json(['status' => false, 'errors' => $validator->errors()], 422);
        }

        $order->status = $request->status;
        $order->save();

        return response()->json([
            'status'  => true,
            'message' => 'تم تحديث حالة الطلب',
            'data'    => $this->formatOrderResponse($order),
        ]);
    }

    // ══════════════════════════════════════════════
    //  إحصائيات لوحة التحكم (Dashboard Stats)
    // ══════════════════════════════════════════════

    /**
     * جلب إحصائيات التاجر
     * GET /api/vendor/stats
     */
    public function getStats(Request $request)
    {
        $user = $request->user();
        $seller = Seller::where('user_id', $user->user_id)->first();

        if (!$seller) {
            return response()->json([
                'status' => true,
                'data'   => [
                    'product_count'    => 0,
                    'new_orders'       => 0,
                    'completed_orders' => 0,
                    'total_sales'      => 0,
                ],
            ]);
        }

        $productCount = Product::where('seller_id', $seller->id)->count();
        $newOrders = Order::where('seller_id', $seller->id)->where('status', 'pending')->count();
        $completedOrders = Order::where('seller_id', $seller->id)->where('status', 'completed')->count();

        // حساب إجمالي المبيعات (مبسط)
        $totalSales = Order::where('seller_id', $seller->id)
            ->where('status', 'completed')
            ->count(); // يمكن تحسينه لاحقاً بحساب المجموع الفعلي

        return response()->json([
            'status' => true,
            'data'   => [
                'product_count'    => $productCount,
                'new_orders'       => $newOrders,
                'completed_orders' => $completedOrders,
                'total_sales'      => $totalSales,
            ],
        ]);
    }

    // ══════════════════════════════════════════════
    //  دوال التنسيق (Format Helpers)
    // ══════════════════════════════════════════════

    private function formatSellerResponse(Seller $seller): array
    {
        return [
            'id'                  => $seller->id,
            'user_id'             => $seller->user_id,
            'shop_name'           => $seller->shop_name,
            'email'               => $seller->email,
            'phone'               => $seller->phone,
            'location'            => $seller->location,
            'shop_description'    => $seller->shop_description,
            'commercial_register' => $seller->commercial_register,
            'shop_image'          => $seller->shop_image ? asset('storage/' . $seller->shop_image) : null,
        ];
    }

    private function formatProductResponse(Product $product): array
    {
        return [
            'id'             => $product->id,
            'product_name'   => $product->product_name,
            'description'    => $product->description,
            'price'          => $product->price,
            'stock_quantity' => $product->stock_quantity,
            'images'         => $product->images->map(fn($img) => [
                'id'         => $img->id,
                'url'        => asset('storage/' . $img->image_path),
                'is_primary' => $img->is_primary,
            ])->toArray(),
            'created_at'     => $product->created_at?->toDateTimeString(),
        ];
    }

    private function formatOrderResponse(Order $order): array
    {
        return [
            'id'            => $order->order_id,
            'customer_name' => $order->user?->full_name ?? 'عميل',
            'status'        => $order->status,
            'description'   => $order->description,
            'location'      => $order->location,
            'date'          => $order->created_at?->toDateTimeString(),
            'pending_at'    => $order->pending_at?->toDateTimeString(),
            'processing_at' => $order->processing_at?->toDateTimeString(),
            'completed_at'  => $order->completed_at?->toDateTimeString(),
            'cancelled_at'  => $order->cancelled_at?->toDateTimeString(),
        ];
    }
}
