import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';
import 'package:project_profession/app/core/resources/color_manager.dart';
import 'package:project_profession/app/core/resources/font_manager.dart';
import 'package:project_profession/app/modules/cart/controllers/cart_controller.dart';
import 'package:project_profession/app/modules/pieces/controllers/pieces_controller.dart';
import 'package:project_profession/app/modules/pieces/views/details.dart';

class StoreView extends GetView<PiecesController> {
  final String storeName;
  final String storeIcon;

  const StoreView({super.key, required this.storeName, required this.storeIcon});

  @override
  Widget build(BuildContext context) {
    // Filter services by store name
    final storeProducts = controller.services.where((s) => s.storeName == storeName).toList();

    return Directionality(
      textDirection: TextDirection.ltr,
      child: Scaffold(
        appBar: AppBar(
          backgroundColor: Theme.of(context).cardColor,
          elevation: 0,
          leading: IconButton(
            icon: Icon(Icons.arrow_back, color: ColorManager.primary),
            onPressed: () => Get.back(),
          ),
          centerTitle: true,
          title: Text(
            'تفاصيل المتجر',
            style: FontManager.h2_18_700(color: ColorManager.primary),
          ),
        ),
        body: SingleChildScrollView(
          child: Column(
            children: [
              SizedBox(height: 20.h),
              // Store Header
              Container(
                margin: EdgeInsets.symmetric(horizontal: 16.w),
                padding: EdgeInsets.all(16.r),
                decoration: BoxDecoration(
                  color: Theme.of(context).cardColor,
                  borderRadius: BorderRadius.circular(16.r),
                  border: Border.all(color: ColorManager.primary.withOpacity(0.2)),
                  boxShadow: [
                    BoxShadow(
                      color: Colors.black.withOpacity(0.05),
                      blurRadius: 10,
                      offset: const Offset(0, 4),
                    ),
                  ],
                ),
                child: Row(
                  children: [
                    CircleAvatar(
                      radius: 30.r,
                      backgroundImage: AssetImage(storeIcon),
                      backgroundColor: ColorManager.primary.withOpacity(0.1),
                    ),
                    SizedBox(width: 16.w),
                    Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          storeName,
                          style: FontManager.h2_18_700(color: Theme.of(context).textTheme.bodyLarge!.color),
                        ),
                        SizedBox(height: 4.h),
                        Text(
                          '${storeProducts.length} منتجات',
                          style: FontManager.h3_12_400(color: ColorManager.grayShades[500]),
                        ),
                      ],
                    ),
                  ],
                ),
              ),
              SizedBox(height: 20.h),
              Padding(
                padding: EdgeInsets.symmetric(horizontal: 16.w),
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.end,
                  children: [
                    Text(
                      'منتجات المتجر',
                      style: FontManager.h2_18_700(color: Theme.of(context).textTheme.bodyLarge!.color),
                    ),
                  ],
                ),
              ),
              SizedBox(height: 10.h),
              // Products Grid
              Padding(
                padding: EdgeInsets.symmetric(horizontal: 10.w),
                child: GridView.builder(
                  shrinkWrap: true,
                  physics: const NeverScrollableScrollPhysics(),
                  gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
                    crossAxisCount: 2,
                    mainAxisSpacing: 10.w,
                    crossAxisSpacing: 10.w,
                    childAspectRatio: 0.52,
                  ),
                  itemCount: storeProducts.length,
                  itemBuilder: (context, index) {
                    final it = storeProducts[index];
                    return InkWell(
                      onTap: () => Get.to(() => Details(item: it)),
                      child: Container(
                        decoration: BoxDecoration(
                          color: Theme.of(context).cardColor,
                          borderRadius: BorderRadius.circular(24.r),
                          border: Border.all(color: ColorManager.primary),
                          boxShadow: [
                            BoxShadow(
                              color: Colors.black.withOpacity(0.04),
                              blurRadius: 10,
                              offset: const Offset(0, 4),
                            )
                          ],
                        ),
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Container(
                              height: 160.h,
                              width: double.infinity,
                              decoration: BoxDecoration(
                                image: DecorationImage(
                                  image: AssetImage(it.image),
                                  fit: BoxFit.cover,
                                ),
                                borderRadius: BorderRadius.only(
                                  topLeft: Radius.circular(24.r),
                                  topRight: Radius.circular(24.r),
                                ),
                              ),
                            ),
                            Padding(
                              padding: EdgeInsets.all(12.w),
                              child: Column(
                                crossAxisAlignment: CrossAxisAlignment.start,
                                children: [
                                  Row(
                                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                                    children: [
                                      Expanded(
                                        child: Text(
                                          it.title,
                                          style: FontManager.h2_16_400(
                                            color: Theme.of(context).textTheme.bodyLarge!.color,
                                            fontWeight: FontWeight.bold,
                                          ),
                                          maxLines: 1,
                                          overflow: TextOverflow.ellipsis,
                                        ),
                                      ),
                                    ],
                                  ),
                                  SizedBox(height: 4.h),
                                    Row(
                                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                                      children: [
                                        Row(
                                          children: [
                                            Text(
                                              it.price,
                                              style: FontManager.h2_18_700(color: ColorManager.primary),
                                            ),
                                            SizedBox(width: 4.w),
                                            Text(
                                              "ريال",
                                              style: FontManager.h3_12_400(color: Theme.of(context).textTheme.bodySmall!.color),
                                            ),
                                          ],
                                        ),
                                      ],
                                    ),
                                  SizedBox(height: 16.h),
                                  SizedBox(
                                    width: double.infinity,
                                    child: ElevatedButton(
                                      style: ElevatedButton.styleFrom(
                                        backgroundColor: ColorManager.primary.withOpacity(0.1),
                                        foregroundColor: ColorManager.primary,
                                        elevation: 0,
                                        minimumSize: Size(double.infinity, 36.h),
                                        shape: RoundedRectangleBorder(
                                          borderRadius: BorderRadius.circular(12.r),
                                        ),
                                      ),
                                      onPressed: () {
                                        final cartController = Get.find<CartController>();
                                        cartController.addToCart(CartItem(
                                          id: it.id.toString(),
                                          title: it.title,
                                          price: double.tryParse(it.price) ?? 0,
                                          image: it.image,
                                          quantity: 1.obs,
                                        ));
                                        Get.snackbar(
                                          'سلة التسوق',
                                          'تم إضافة المنتج إلى السلة',
                                          backgroundColor: ColorManager.primary,
                                          colorText: Colors.white,
                                          snackPosition: SnackPosition.BOTTOM,
                                        );
                                      },
                                      child: Text(
                                        'أضف للسلة',
                                        style: FontManager.h3_12_400(
                                          color: ColorManager.primary,
                                          fontWeight: FontWeight.bold,
                                        ),
                                      ),
                                    ),
                                  ),
                                ],
                              ),
                            ),
                          ],
                        ),
                      ),
                    );
                  },
                ),
              ),
              SizedBox(height: 20.h),
            ],
          ),
        ),
      ),
    );
  }
}
