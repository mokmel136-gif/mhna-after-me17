import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';
import '../../../core/resources/color_manager.dart';
import '../controllers/store_evaluation_controller.dart';

class StoreEvaluationView extends GetView<StoreEvaluationController> {
  const StoreEvaluationView({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Theme.of(context).scaffoldBackgroundColor,
      appBar: AppBar(
        title: Text(
          'تقييم المتجر',
          style: TextStyle(
            fontSize: 20.sp,
            fontWeight: FontWeight.bold,
            color: Theme.of(context).textTheme.bodyLarge!.color,
          ),
        ),
        centerTitle: true,
        backgroundColor: Colors.transparent,
        elevation: 0,
      ),
      body: SingleChildScrollView(
        padding: EdgeInsets.symmetric(horizontal: 24.w, vertical: 20.h),
        child: Column(
          children: [
            // Store Info Card
            _buildStoreCard(context),
            SizedBox(height: 40.h),

            // Rating Question
            Text(
              'ما رأيك في تجربة التسوق؟',
              style: TextStyle(
                fontSize: 18.sp,
                fontWeight: FontWeight.bold,
                color: Theme.of(context).textTheme.bodyLarge!.color,
              ),
            ),
            SizedBox(height: 12.h),
            Text(
              'قيم مستوى المتجم من 1 إلى 5',
              style: TextStyle(
                fontSize: 14.sp,
                color: ColorManager.grayShades[400],
              ),
            ),
            SizedBox(height: 30.h),

            // Star Rating
            Obx(() => Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children: List.generate(5, (index) {
                return IconButton(
                  onPressed: () => controller.updateRating(index + 1.0),
                  icon: Icon(
                    index < controller.rating.value ? Icons.star : Icons.star_border,
                    color: Colors.amber,
                    size: 45.sp,
                  ),
                );
              }),
            )),
            
            SizedBox(height: 40.h),

            // Comment Field
            Align(
              alignment: Alignment.centerRight,
              child: Text(
                'أضف ملاحظاتك (اختياري)',
                style: TextStyle(
                  fontSize: 16.sp,
                  fontWeight: FontWeight.bold,
                  color: Theme.of(context).textTheme.bodyLarge!.color,
                ),
              ),
            ),
            SizedBox(height: 12.h),
            TextField(
              maxLines: 4,
              onChanged: controller.updateComment,
              textAlign: TextAlign.right,
              decoration: InputDecoration(
                hintText: 'اكتب تجربتك هنا...',
                hintStyle: TextStyle(color: ColorManager.grayShades[300]),
                filled: true,
                fillColor: Theme.of(context).cardColor,
                border: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(20.r),
                  borderSide: BorderSide.none,
                ),
                contentPadding: EdgeInsets.all(20.r),
              ),
            ),

            SizedBox(height: 60.h),

            // Submit Button
            SizedBox(
              width: double.infinity,
              child: Obx(() => ElevatedButton(
                onPressed: controller.isLoading.value ? null : controller.submitEvaluation,
                style: ElevatedButton.styleFrom(
                  side: BorderSide(color: ColorManager.primary),
                  shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(32.r)),
                  padding: EdgeInsets.symmetric(vertical: 16.h),
                  backgroundColor: Theme.of(context).cardColor,
                  elevation: 5,
                  shadowColor: ColorManager.primary.withOpacity(0.3),
                ),
                child: controller.isLoading.value
                    ? SizedBox(
                        height: 20.h,
                        width: 20.h,
                        child: const CircularProgressIndicator(color: Colors.white, strokeWidth: 2),
                      )
                    : Text(
                        'إرسال التقييم',
                        style: TextStyle(
                          fontSize: 18.sp,
                          fontWeight: FontWeight.bold,
                          color: Theme.of(context).textTheme.bodyLarge!.color,
                        ),
                      ),
              )),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildStoreCard(BuildContext context) {
    final storeName = controller.storeData['storeName'] ?? 'المتجر الرئيسي';
    
    return Container(
      padding: EdgeInsets.all(20.r),
      decoration: BoxDecoration(
        color: Theme.of(context).cardColor,
        borderRadius: BorderRadius.circular(24.r),
        border: Border.all(color: ColorManager.primary),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withOpacity(0.03),
            blurRadius: 15,
            offset: const Offset(0, 8),
          ),
        ],
      ),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.end,
        children: [
          Column(
            crossAxisAlignment: CrossAxisAlignment.end,
            children: [
              Text(
                storeName,
                style: TextStyle(
                  fontSize: 18.sp,
                  fontWeight: FontWeight.bold,
                  color: Theme.of(context).textTheme.bodyLarge!.color,
                ),
              ),
              SizedBox(height: 4.h),
              Text(
                'تقييم تجربة المستخدم العام',
                style: TextStyle(
                  fontSize: 12.sp,
                  color: ColorManager.grayShades[400],
                ),
              ),
            ],
          ),
          SizedBox(width: 16.w),
          CircleAvatar(
            radius: 35.r,
            backgroundColor: ColorManager.primary.withOpacity(0.1),
            child: Icon(Icons.store_outlined, color: ColorManager.primary, size: 35.sp),
          ),
        ],
      ),
    );
  }
}
