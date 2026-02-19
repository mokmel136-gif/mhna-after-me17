<?php

namespace App\Http\Controllers;

use Illuminate\Http\Request;

class ReviewController extends Controller
{
    public function store(Request $request)
    {
        $request->validate([
            'rater_id' => 'required|exists:users,user_id',
            'rated_id' => 'required|exists:users,user_id',
            'rating' => 'required|integer|min:1|max:5',
            'comment' => 'nullable|string',
            'order_id' => 'nullable|exists:orders,id',
            'maintenance_request_id' => 'nullable|exists:maintenance_requests,id',
        ]);

        // التحقق من وجود علاقة حقيقية (طلب منتج أو خدمة)
        $isVerified = false;
        if ($request->order_id) {
            $isVerified = \DB::table('orders')
                ->where('id', $request->order_id)
                ->where('buyer_id', $request->rater_id)
                ->exists();
        } elseif ($request->maintenance_request_id) {
            $isVerified = \DB::table('maintenance_requests')
                ->where('id', $request->maintenance_request_id)
                ->where('customer_id', $request->rater_id)
                ->exists();
        }

        if (!$isVerified) {
            return response()->json(['error' => 'لا يمكنك التقييم بدون وجود طلب حقيقي مرتبط بك.'], 403);
        }

        // إنشاء التقييم
        $review = \App\Models\Review::create($request->all());

        // تحديث متوسط التقييم للطرف الآخر (فني أو بائع)
        $this->updateAverageRating($request->rated_id);

        return response()->json([
            'message' => 'تم تسجيل التقييم بنجاح، شكراً لمساهمتك!',
            'review' => $review
        ]);
    }

    private function updateAverageRating($rated_id)
    {
        $average = \App\Models\Review::where('rated_id', $rated_id)->avg('rating');

        // تحديث في جدول service_providers إذا كان فنياً
        \DB::table('service_providers')
            ->where('user_id', $rated_id)
            ->update(['rating_average' => $average]);

        // ملاحظة: إذا كان بائعاً (Seller)، قد نحتاج لإضافة حقل rating_average لجدول السيلرز مستقبلاً
        // حالياً نكتفي بتحديث الفنيين لأن الحقل موجود لديهم
    }
}
