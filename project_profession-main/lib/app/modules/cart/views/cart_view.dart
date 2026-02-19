import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';
import 'package:get_storage/get_storage.dart';
import 'package:project_profession/app/core/resources/color_manager.dart';
import 'package:project_profession/app/core/resources/font_manager.dart';
import 'package:project_profession/app/routes/app_pages.dart';

import '../controllers/cart_controller.dart';

class CartView extends GetView<CartController> {
  const CartView({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Theme.of(context).scaffoldBackgroundColor,
      appBar: AppBar(
        backgroundColor: Theme.of(context).scaffoldBackgroundColor,
        elevation: 0,
        centerTitle: true,
        title: Text(
          'سلة التسوق',
          style: FontManager.h1_24_700(color: Theme.of(context).textTheme.bodyLarge!.color,),
        ),
        // leading: IconButton(
        //   icon: Icon(Icons.arrow_forward_ios, color: Theme.of(context).textTheme.bodyLarge!.color,),
        //   onPressed: () => Get.back(),
        // ),
      ),
      body: Obx(() {
        if (controller.cartItems.isEmpty) {
          return Center(
            child: Column(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                Icon(
                  Icons.shopping_cart_outlined,
                  size: 100.w,
                  color: Theme.of(context).textTheme.bodyLarge!.color,
                ),
                SizedBox(height: 20.h),
                Text(
                  'سلة التسوق فارغة',
                  style: FontManager.h2_18_700(color: Theme.of(context).textTheme.bodyLarge!.color,),
                ),
              ],
            ),
          );
        }

        return Column(
          children: [
            Expanded(
              child: ListView.builder(
                padding: EdgeInsets.symmetric(horizontal: 16.w, vertical: 10.h),
                itemCount: controller.cartItems.length,
                itemBuilder: (context, index) {
                  final item = controller.cartItems[index];
                  return _buildCartItem(context,item);
                },
              ),
            ),
            _buildOrderSummary(context),
          ],
        );
      }),
    );
  }

  Widget _buildCartItem(BuildContext context,CartItem item) {
    return Container(
      margin: EdgeInsets.only(bottom: 16.h),
      padding: EdgeInsets.all(12.w),
      decoration: BoxDecoration(
        color: Theme.of(context).cardColor,
        borderRadius: BorderRadius.circular(16.r),
        border: Border.all(color: ColorManager.primary),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withOpacity(0.05),
            blurRadius: 10,
            offset: const Offset(0, 2),
          ),
        ],
      ),
      child: Row(
        children: [
          // Product Image
          Container(
            width: 80.w,
            height: 80.w,
            decoration: BoxDecoration(
              borderRadius: BorderRadius.circular(12.r),
              color: ColorManager.grayShades[50],
            ),
            child: ClipRRect(
              borderRadius: BorderRadius.circular(12.r),
              child: Image.asset(
                item.image,
                fit: BoxFit.cover,
                errorBuilder: (context, error, stackTrace) => Icon(
                  Icons.image_outlined,
                  color: ColorManager.grayShades[300],
                  size: 40.w,
                ),
              ),
            ),
          ),
          SizedBox(width: 12.w),
          
          // Product Details
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  item.title,
                  style: FontManager.h2_16_400(
                    color: Theme.of(context).textTheme.bodyLarge!.color,
                    fontWeight: FontWeight.w600,
                  ),
                  maxLines: 2,
                  overflow: TextOverflow.ellipsis,
                ),
                SizedBox(height: 8.h),
                Text(
                  '${item.price} ريال',
                  style: FontManager.h2_14_400(
                    color: ColorManager.primary[400],
                    fontWeight: FontWeight.w700,
                  ),
                ),
              ],
            ),
          ),
          
          // Quantity Controls
          Column(
            children: [
              _buildQuantityButton(
                context,
                icon: Icons.add,
                onTap: () => controller.incrementQuantity(item.id),
              ),
              SizedBox(height: 8.h),
              Obx(() => Text(
                '${item.quantity.value}',
                style: FontManager.h2_16_400(
                  color: Theme.of(context).textTheme.bodyLarge!.color,
                  fontWeight: FontWeight.w600,
                ),
              )),
              SizedBox(height: 8.h),
              _buildQuantityButton(
                context,
                icon: Icons.remove,
                onTap: () => controller.decrementQuantity(item.id),
              ),
            ],
          ),
        ],
      ),
    );
  }

  Widget _buildQuantityButton(BuildContext context,{required IconData icon, required VoidCallback onTap}) {
    return InkWell(
      onTap: onTap,
      borderRadius: BorderRadius.circular(8.r),
      child: Container(
        width: 32.w,
        height: 32.w,
        decoration: BoxDecoration(
          color: ColorManager.primary,
          borderRadius: BorderRadius.circular(8.r),
        ),
        child: Icon(
          icon,
          size: 18.w,
          color: Theme.of(context).cardColor,
        ),
      ),
    );
  }

  Widget _buildOrderSummary(BuildContext context,) {
    return Container(
      padding: EdgeInsets.all(20.w),
      decoration: BoxDecoration(
        // color: ColorManager.surface,
        border: Border.all(color: ColorManager.primary),
        color: Theme.of(context).cardColor,
        borderRadius: BorderRadius.only(
          topLeft: Radius.circular(24.r),
          topRight: Radius.circular(24.r),
        ),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withOpacity(0.08),
            blurRadius: 20,
            offset: const Offset(0, -5),
          ),
        ],
      ),
      child: SafeArea(
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            _buildSummaryRow('المجموع الفرعي', controller.subtotal,context),
            SizedBox(height: 10.h),
            _buildSummaryRow('رسوم التوصيل', controller.deliveryFee,context),
            SizedBox(height: 10.h),
            Divider(color: Theme.of(context).textTheme.bodyLarge!.color,),
            SizedBox(height: 10.h),
            _buildSummaryRow('الإجمالي', controller.total,context, isTotal: true),
            SizedBox(height: 20.h),
            SizedBox(
              width: double.infinity,
              height: 56.h,
              child: ElevatedButton(
                onPressed: () {
                  final box = GetStorage();
                  final isLoggedIn = box.read('isLoggedIn') ?? false;
                  
                  if (isLoggedIn) {
                    Get.toNamed(Routes.CHECKOUT);
                  } else {
                    Get.toNamed(Routes.LOGIN);
                  }
                },
                style: ElevatedButton.styleFrom(
                  side: BorderSide(color: ColorManager.primary),
                  shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(32.r)),
                  padding: EdgeInsets.symmetric(vertical: 16.h),
                  backgroundColor: Theme.of(context).cardColor,
                  elevation: 0,
                ),
                // style: ElevatedButton.styleFrom(
                //   backgroundColor: ColorManager.primary,
                //   shape: RoundedRectangleBorder(
                //     borderRadius: BorderRadius.circular(16.r),
                //   ),
                //   elevation: 0,
                // ),
                child: Text(
                  'إتمام الشراء',
                  style: FontManager.h2_18_700(color: Theme.of(context).textTheme.bodyLarge!.color,),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildSummaryRow(String label, RxDouble value, BuildContext context, {bool isTotal = false}) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: [
        Text(
          label,
          style: isTotal
              ? FontManager.h2_18_700(color: Theme.of(context).textTheme.bodyLarge!.color,)
              : FontManager.h2_14_400(color: Theme.of(context).textTheme.bodyLarge!.color,),
        ),
        Obx(() => Text(
          '${value.value.toStringAsFixed(2)} ريال',
          style: isTotal
              ? FontManager.h2_18_700(color: Theme.of(context).textTheme.bodyLarge!.color,)
              : FontManager.h2_14_400(
            color: Theme.of(context).textTheme.bodyLarge!.color,
                  fontWeight: FontWeight.w600,
                ),
        )),
      ],
    );
  }
}
