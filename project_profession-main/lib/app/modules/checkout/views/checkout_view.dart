import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';
import 'package:project_profession/app/core/resources/color_manager.dart';
import 'package:project_profession/app/core/resources/font_manager.dart';
import 'package:project_profession/app/routes/app_pages.dart';

import '../../notifications/views/notification_service.dart';
import '../controllers/checkout_controller.dart';

class CheckoutView extends GetView<CheckoutController> {
  const CheckoutView({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Theme.of(context).scaffoldBackgroundColor,
      appBar: AppBar(
        backgroundColor: Theme.of(context).cardColor,
        elevation: 0,
        centerTitle: true,
        title: Text(
          'إتمام الشراء',
          style: FontManager.h2_18_700(color: Theme.of(context).textTheme.bodyLarge!.color,),
        ),
        leading: IconButton(
          icon: Icon(Icons.arrow_forward, color: Theme.of(context).textTheme.bodyLarge!.color,), // Arabic RTL back arrow
          onPressed: () => Get.back(),
        ),
      ),
      body: SingleChildScrollView(
        padding: EdgeInsets.symmetric(horizontal: 20.w, vertical: 12.h),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // Order Summary Section
            _buildSectionTitle('ملخص الطلب',context),
            SizedBox(height: 12.h),
            _buildOrderSummaryCard(context),
            SizedBox(height: 24.h),

            // Delivery Address Section
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                TextButton(
                  onPressed: () => controller.changeAddress(),
                  child: Text(
                    'تغيير',
                    style: FontManager.h3_12_400(color: Color(0xFF4FC3F7), fontWeight: FontWeight.bold),
                  ),
                ),
                _buildSectionTitle('عنوان التوصيل',context),
              ],
            ),
            _buildAddressCard(context),
            SizedBox(height: 24.h),

            // Coupon Section




            // Payment Method Section

            SizedBox(height: 12.h),
            SizedBox(height: 100.h),

            // Payment Summary
            _buildPaymentSummary(context),
            SizedBox(height: 100.h),
          ],
        ),
      ),
      bottomSheet: _buildBottomButton(context),
    );
  }

  Widget _buildSectionTitle(String title,BuildContext context) {
    return Text(
      title,
      style: FontManager.h2_14_400(color: Theme.of(context).textTheme.bodyLarge!.color, fontWeight: FontWeight.bold),
    );
  }

  Widget _buildOrderSummaryCard(BuildContext context,) {
    return Container(
      padding: EdgeInsets.all(16.w),
      decoration: BoxDecoration(
        color: Theme.of(context).cardColor,
        borderRadius: BorderRadius.circular(20.r),
        border: Border.all(color: ColorManager.primary),
        boxShadow: [
          BoxShadow(color: Colors.black.withOpacity(0.02), blurRadius: 10, offset: Offset(0, 4)),
        ],
      ),
      child: Obx(() => Column(
        children: controller.orderItems.map((item) => Padding(
          padding: EdgeInsets.only(bottom: 16.h),
          child: Row(
            mainAxisAlignment: MainAxisAlignment.end,
            children: [
              Text(
                '${item['price'].toStringAsFixed(0)} ر.س',
                style: FontManager.h2_14_400(color: Theme.of(context).textTheme.bodyLarge!.color, fontWeight: FontWeight.bold),
              ),
              Spacer(),
              Column(
                crossAxisAlignment: CrossAxisAlignment.end,
                children: [
                  Text(
                    item['title'] ?? '',
                    style: FontManager.h2_14_400(color: Theme.of(context).textTheme.bodyLarge!.color, fontWeight: FontWeight.bold),
                  ),
                  Text(
                    'الكمية: ${item['quantity']}',
                    style: FontManager.h3_12_400(color: Theme.of(context).textTheme.bodyLarge!.color,),
                  ),
                ],
              ),
              SizedBox(width: 12.w),
              Container(
                width: 64.w,
                height: 64.w,
                decoration: BoxDecoration(
                  border: Border.all(color: ColorManager.primary),
                  borderRadius: BorderRadius.circular(16.r),
                  color: ColorManager.grayShades[50],
                  image: item['image'] != null ? DecorationImage(
                    image: AssetImage(item['image']),
                    fit: BoxFit.cover,
                  ) : null,
                ),
                child: item['image'] == null ? Icon(Icons.shopping_bag_outlined, color: ColorManager.primary) : null,
              ),
            ],
          ),
        )).toList(),
      )),
    );
  }

  Widget _buildAddressCard(BuildContext context,) {
    return Obx(() => Container(
      padding: EdgeInsets.all(16.w),
      decoration: BoxDecoration(
        color: Theme.of(context).cardColor,
        borderRadius: BorderRadius.circular(20.r),
        border: Border.all(color: ColorManager.primary),
        boxShadow: [
          BoxShadow(color: Colors.black.withOpacity(0.02), blurRadius: 10, offset: Offset(0, 4)),
        ],
      ),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.end,
        children: [
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.end,
              children: [
                Text(
                  controller.selectedAddress.value['title'] ?? 'المنزل',
                  style: FontManager.h2_16_400(color: Theme.of(context).textTheme.bodyLarge!.color, fontWeight: FontWeight.bold),
                ),
                Text(
                  controller.selectedAddress.value['address'] ?? '',
                  style: FontManager.h3_12_400(color: Theme.of(context).textTheme.bodyLarge!.color,),
                  textAlign: TextAlign.right,
                ),
              ],
            ),
          ),
          SizedBox(width: 12.w),
          Container(
            padding: EdgeInsets.all(10.w),
            decoration: BoxDecoration(
              color: Theme.of(context).cardColor,
              border: Border.all(color: ColorManager.primary),
              shape: BoxShape.circle,
            ),
            child: Icon(Icons.location_on, color: ColorManager.primary, size: 24.w),
          ),
        ],
      ),
    ));
  }







  Widget _buildPaymentSummary(BuildContext context,) {
    return Container(
      padding: EdgeInsets.all(20.w),
      decoration: BoxDecoration(
        color: Theme.of(context).cardColor,
        borderRadius: BorderRadius.circular(20.r),
        border: Border.all(color: ColorManager.primary),
        boxShadow: [
          BoxShadow(color: Colors.black.withOpacity(0.02), blurRadius: 10, offset: Offset(0, 4)),
        ],
      ),
      child: Obx(() => Column(
        children: [
          _buildSummaryRow('ملخص الطلب', controller.subtotal.value,context),
          SizedBox(height: 12.h),
          _buildSummaryRow('رسوم التوصيل', controller.deliveryFee.value,context),
          if (controller.discount.value > 0) ...[
            SizedBox(height: 12.h),
            _buildSummaryRow('الخصم', -controller.discount.value,context, isDiscount: true),
          ],
          SizedBox(height: 16.h),
          Divider(color: ColorManager.primary,),
          SizedBox(height: 16.h),
          _buildSummaryRow('الإجمالي', controller.total.value,context, isTotal: true),
        ],
      )),
    );
  }

  Widget _buildSummaryRow(String label, double value, BuildContext context, {bool isTotal = false, bool isDiscount = false}) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: [
        Text(
          '${value.toInt()} ر.س',
          style: FontManager.h2_16_400(
            color: Theme.of(context).textTheme.bodyLarge!.color,
            fontWeight: isTotal ? FontWeight.bold : FontWeight.bold,
          ),
        ),
        Text(
          label,
          style: isTotal
              ? FontManager.h2_16_400(color: Theme.of(context).textTheme.bodyLarge!.color, fontWeight: FontWeight.bold)
              : FontManager.h3_12_400(color: Theme.of(context).textTheme.bodyLarge!.color,),
        ),
      ],
    );
  }

  Widget _buildBottomButton(BuildContext context,) {
    return Container(
      padding: EdgeInsets.all(20.w),
      decoration: BoxDecoration(
        color: Theme.of(context).cardColor,
        boxShadow: [
          BoxShadow(color: Colors.black.withOpacity(0.05), blurRadius: 10, offset: Offset(0, -5)),
        ],
      ),
      child: SafeArea(
        child: SizedBox(
          width: double.infinity,
          height: 58.h,
          child: Obx(() => ElevatedButton(
            onPressed: controller.isLoading.value ? null : () {
              controller.placeOrder();
              NotificationService.showLocalNotification(
                title: "Shihab",
                body: "مرحبًا بك!",
              );
            },
            style: ElevatedButton.styleFrom(
              side: BorderSide(color: ColorManager.primary),
              shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(32.r)),
              padding: EdgeInsets.symmetric(vertical: 16.h),
              backgroundColor: Theme.of(context).cardColor,
              elevation: 0,
            ),
            // style: ElevatedButton.styleFrom(
            //   backgroundColor: Color(0xFF4DD0E1), // Light blue from image
            //   shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(20.r)),
            //   elevation: 0,
            // ),
            child: controller.isLoading.value
                ? CircularProgressIndicator(color: Colors.white)
                : Text(
                    'تأكيد الطلب ودفع ${controller.total.value.toStringAsFixed(0)} ر.س',
                    style: FontManager.h2_16_400(color: Theme.of(context).textTheme.bodyLarge!.color, fontWeight: FontWeight.bold),
                  ),
          )),
        ),
      ),
    );
  }
}
