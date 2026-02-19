import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

import 'package:get/get.dart';
import 'package:project_profession/app/core/resources/color_manager.dart';

import '../../../core/resources/font_manager.dart';
import '../../../core/widgets/TextField.dart';
import '../../../routes/app_pages.dart';
import '../../cart/controllers/cart_controller.dart';
import '../../cart/views/cart_view.dart';
import '../controllers/pieces_controller.dart';
import 'details.dart';

class PiecesView extends StatelessWidget {
  const PiecesView({super.key});

  PiecesController get controller {
    try {
      return Get.find<PiecesController>();
    } catch (e) {
      return Get.put(PiecesController());
    }
  }

  @override
  Widget build(BuildContext context) {
    return Directionality(
      textDirection: TextDirection.rtl,
      child: Scaffold(
        appBar: AppBar(
          title: Text('قطع الغيار'),
          centerTitle: true,
          // backgroundColor: Colors.transparent,
          actions: [
            IconButton(
              icon: Icon(
                Icons.shopping_cart,
                color: ColorManager.primary,
              ),
              onPressed: () {
                Get.toNamed(Routes.CART);
              },
            ),
          ],
        ),
        backgroundColor: Theme.of(context).scaffoldBackgroundColor,
        body: SafeArea(
          child: SingleChildScrollView(
            child: Column(
              children: [
                /// البحث
                Padding(
                  padding: EdgeInsets.all(20.w),
                  child: Container(
                    decoration: BoxDecoration(
                      border: Border.all(color: ColorManager.primary),
                      color: Theme.of(context).cardColor,
                      borderRadius: BorderRadius.circular(22),
                      boxShadow: [
                        BoxShadow(
                          color: Colors.black.withOpacity(0.03),
                          blurRadius: 6,
                          offset: const Offset(0, 2),
                        )
                      ],
                    ),
                    child: Textfield(
                      color: Theme.of(context).cardColor,
                      textAlign: TextAlign.right,
                      titl: 'أبحث',
                      styletitl: FontManager.h3_12_400(),
                      prefixIcon: Icon(Icons.search_rounded,
                          color: ColorManager.primary),
                      onChanged: (value) => controller.search(value),
                      enabled_Border: OutlineInputBorder(
                        borderRadius: BorderRadius.circular(22),
                        borderSide: BorderSide(
                            color: Theme.of(context)
                                .dividerColor
                                .withOpacity(0.1)),
                      ),
                      disabled_Border: OutlineInputBorder(
                        borderRadius: BorderRadius.circular(22),
                        borderSide: BorderSide(
                            color: Theme.of(context)
                                .dividerColor
                                .withOpacity(0.1)),
                      ),
                      focused_Border: OutlineInputBorder(
                        borderRadius: BorderRadius.circular(22),
                        borderSide: BorderSide(
                            color: Theme.of(context)
                                .dividerColor
                                .withOpacity(0.1)),
                      ),
                      focused_ErrorBorder: OutlineInputBorder(
                        borderRadius: BorderRadius.circular(22),
                        borderSide: BorderSide(
                            color: Theme.of(context)
                                .dividerColor
                                .withOpacity(0.1)),
                      ),
                    ),
                  ),
                ),
                SizedBox(height: 10.h),

                /// أزرار الفرز
                SingleChildScrollView(
                  scrollDirection: Axis.horizontal,
                  child: Row(
                    mainAxisAlignment: MainAxisAlignment.start,
                    children: [
                      /// فرز السعر
                      Padding(
                        padding: EdgeInsets.symmetric(horizontal: 10.w),
                        child: Obx(() => GestureDetector(
                              onTap: controller.sortByPrice,
                              child: Container(
                                width: 100,
                                height: 50,
                                decoration: BoxDecoration(
                                  color: Theme.of(context)
                                      .colorScheme
                                      .surfaceVariant
                                      .withOpacity(0.5),
                                  borderRadius: BorderRadius.circular(40),
                                ),
                                child: Row(
                                  mainAxisAlignment: MainAxisAlignment.center,
                                  children: [
                                    Icon(
                                      controller.isPriceAscending.value
                                          ? Icons.keyboard_arrow_up
                                          : Icons.keyboard_arrow_down,
                                      color: ColorManager.primary[300],
                                    ),
                                    SizedBox(width: 4.w),
                                    Text('السعر',
                                        style: FontManager.h2_16_400(
                                            color: Theme.of(context)
                                                .colorScheme
                                                .onSurface)),
                                  ],
                                ),
                              ),
                            )),
                      ),
                      SizedBox(
                        width: 1,
                      ),

                      /// زر التصنيف
                      Padding(
                        padding: EdgeInsets.symmetric(horizontal: 10.w),
                        child: GestureDetector(
                          onTap: () {
                            Get.bottomSheet(
                              Container(
                                padding: EdgeInsets.all(20.w),
                                decoration: BoxDecoration(
                                  color:
                                      Theme.of(context).scaffoldBackgroundColor,
                                  borderRadius: BorderRadius.only(
                                    topLeft: Radius.circular(20.r),
                                    topRight: Radius.circular(20.r),
                                  ),
                                ),
                                child: Column(
                                  mainAxisSize: MainAxisSize.min,
                                  children: [
                                    Text(
                                      'اختر التصنيف',
                                      style: FontManager.h2_18_700(
                                          color: Theme.of(context)
                                              .colorScheme
                                              .onSurface),
                                    ),
                                    SizedBox(height: 16.h),
                                    Expanded(
                                      child: ListView.builder(
                                        itemCount:
                                            controller.categories.length +
                                                1, // +1 for "All"
                                        itemBuilder: (context, index) {
                                          if (index == 0) {
                                            return ListTile(
                                              title: Text('الكل',
                                                  style: FontManager.h2_16_400(
                                                      color: Theme.of(context)
                                                          .colorScheme
                                                          .onSurface)),
                                              onTap: () {
                                                controller.search('');
                                                Get.back();
                                              },
                                            );
                                          }
                                          final category =
                                              controller.categories[index - 1];
                                          return ListTile(
                                            title: Text(category.title,
                                                style: FontManager.h2_16_400(
                                                    color: Theme.of(context)
                                                        .colorScheme
                                                        .onSurface)),
                                            onTap: () {
                                              controller.filterByCategory(
                                                  category.id);
                                              Get.back();
                                            },
                                          );
                                        },
                                      ),
                                    ),
                                  ],
                                ),
                              ),
                              backgroundColor: Colors.transparent,
                            );
                          },
                          child: Container(
                            width: 100,
                            height: 50,
                            decoration: BoxDecoration(
                              color: Theme.of(context)
                                  .colorScheme
                                  .surfaceVariant
                                  .withOpacity(0.5),
                              borderRadius: BorderRadius.circular(40),
                              border: Border.all(
                                  color: Theme.of(context)
                                      .dividerColor
                                      .withOpacity(0.1),
                                  width: 1),
                              boxShadow: [
                                BoxShadow(
                                  color: Colors.black.withOpacity(0.03),
                                  blurRadius: 6,
                                  offset: const Offset(0, 2),
                                )
                              ],
                            ),
                            child: Row(
                              mainAxisAlignment: MainAxisAlignment.center,
                              children: [
                                Icon(Icons.keyboard_arrow_down,
                                    color: ColorManager.primary[300]),
                                SizedBox(width: 2.w),
                                Text('تصنيف',
                                    style: FontManager.h2_16_400(
                                        color: Theme.of(context)
                                            .colorScheme
                                            .onSurface)),
                              ],
                            ),
                          ),
                        ),
                      ),

                      /// زر المتاجر
                      Padding(
                        padding: EdgeInsets.symmetric(horizontal: 10.w),
                        child: GestureDetector(
                          onTap: () {
                            final stores = controller.getUniqueStores();
                            Get.toNamed(Routes.ALL_SELLER, arguments: stores);
                          },
                          child: Container(
                            width: 100,
                            height: 50,
                            decoration: BoxDecoration(
                              color: Theme.of(context)
                                  .colorScheme
                                  .surfaceVariant
                                  .withOpacity(0.5),
                              borderRadius: BorderRadius.circular(40),
                              border: Border.all(
                                  color: Theme.of(context)
                                      .dividerColor
                                      .withOpacity(0.1),
                                  width: 1),
                              boxShadow: [
                                BoxShadow(
                                  color: Colors.black.withOpacity(0.03),
                                  blurRadius: 6,
                                  offset: const Offset(0, 2),
                                )
                              ],
                            ),
                            child: Row(
                              mainAxisAlignment: MainAxisAlignment.center,
                              children: [
                                Icon(Icons.storefront,
                                    color: ColorManager.primary[300],
                                    size: 20.r),
                                SizedBox(width: 4.w),
                                Text('المتاجر',
                                    style: FontManager.h2_16_400(
                                        color: Theme.of(context)
                                            .colorScheme
                                            .onSurface)),
                              ],
                            ),
                          ),
                        ),
                      ),
                    ],
                  ),
                ),
                SizedBox(height: 10.h),

                /// GridView المنتجات (ديناميكي)
                Padding(
                  padding: EdgeInsets.symmetric(horizontal: 10.w),
                  child: Obx(() => GridView.builder(
                        shrinkWrap: true,
                        physics: const NeverScrollableScrollPhysics(),
                        gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
                          crossAxisCount: 2,
                          mainAxisSpacing: 10.w,
                          crossAxisSpacing: 10.w,
                          childAspectRatio: 0.52,
                        ),
                        itemCount: controller.filteredServices.length,
                        itemBuilder: (context, index) {
                          final it = controller.filteredServices[index];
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
                                      crossAxisAlignment:
                                          CrossAxisAlignment.start,
                                      children: [
                                        Row(
                                          mainAxisAlignment:
                                              MainAxisAlignment.spaceBetween,
                                          children: [
                                            Text(
                                              it.title,
                                              style: FontManager.h2_16_400(
                                                color: Theme.of(context)
                                                    .textTheme
                                                    .bodyLarge!
                                                    .color,
                                                fontWeight: FontWeight.bold,
                                              ),
                                              maxLines: 1,
                                              overflow: TextOverflow.ellipsis,
                                            ),
                                            Container(
                                              padding: EdgeInsets.all(2.r),
                                              decoration: BoxDecoration(
                                                border: Border.all(
                                                    color:
                                                        ColorManager.primary),
                                                borderRadius:
                                                    BorderRadius.circular(
                                                        120.r),
                                                color:
                                                    Theme.of(context).cardColor,
                                              ),
                                              child: CircleAvatar(
                                                backgroundImage:
                                                    AssetImage(it.storeIcon),
                                                backgroundColor: ColorManager
                                                    .primary
                                                    .withOpacity(0.1),
                                                radius: 15,
                                                // child: Icon(Icons.add_business, size: 20.r, color: ColorManager.primary),
                                              ),
                                            ),
                                          ],
                                        ),
                                        SizedBox(height: 4.h),
                                        Row(
                                          children: [
                                            CircleAvatar(
                                              radius: 8.r,
                                              backgroundImage:
                                                  AssetImage(it.storeIcon),
                                              backgroundColor:
                                                  Colors.transparent,
                                              onBackgroundImageError: (_, __) =>
                                                  Icon(Icons.store,
                                                      size: 10.r,
                                                      color: ColorManager
                                                          .primary), // Fallback
                                            ),
                                            SizedBox(width: 4.w),
                                            Expanded(
                                              child: Row(
                                                children: [
                                                  Flexible(
                                                    child: Text(
                                                      it.storeName,
                                                      style:
                                                          FontManager.h3_12_400(
                                                        color: ColorManager
                                                            .grayShades[500],
                                                      ),
                                                      maxLines: 1,
                                                      overflow:
                                                          TextOverflow.ellipsis,
                                                    ),
                                                  ),
                                                  SizedBox(width: 4.w),
                                                  Icon(Icons.star,
                                                      color: Colors.amber,
                                                      size: 12.r),
                                                  SizedBox(width: 2.w),
                                                  Text(
                                                    it.storeRating.toString(),
                                                    style:
                                                        FontManager.h3_10_400(
                                                            color: ColorManager
                                                                    .grayShades[
                                                                400]),
                                                  ),
                                                ],
                                              ),
                                            ),
                                          ],
                                        ),
                                        SizedBox(height: 4.h),
                                        Row(
                                          children: [
                                            Text(
                                              it.price,
                                              style: FontManager.h2_18_700(
                                                  color: ColorManager.primary),
                                            ),
                                            SizedBox(width: 4.w),
                                            Text(
                                              "ريال",
                                              style: FontManager.h3_12_400(
                                                  color: Theme.of(context)
                                                      .textTheme
                                                      .bodySmall!
                                                      .color),
                                            ),
                                          ],
                                        ),
                                        SizedBox(height: 16.h),
                                        SizedBox(
                                          width: double.infinity,
                                          child: ElevatedButton(
                                            style: ElevatedButton.styleFrom(
                                              backgroundColor: ColorManager
                                                  .primary
                                                  .withOpacity(0.1),
                                              foregroundColor:
                                                  ColorManager.primary,
                                              elevation: 0,
                                              minimumSize:
                                                  Size(double.infinity, 36.h),
                                              shape: RoundedRectangleBorder(
                                                borderRadius:
                                                    BorderRadius.circular(12.r),
                                              ),
                                            ),
                                            onPressed: () {
                                              final cartController =
                                                  Get.find<CartController>();
                                              cartController.addToCart(CartItem(
                                                id: it.id.toString(),
                                                title: it.title,
                                                price:
                                                    double.tryParse(it.price) ??
                                                        0,
                                                image: it.image,
                                                quantity: 1.obs,
                                              ));
                                              Get.snackbar(
                                                'سلة التسوق',
                                                'تم إضافة المنتج إلى السلة',
                                                backgroundColor:
                                                    ColorManager.primary,
                                                colorText: Colors.white,
                                                snackPosition:
                                                    SnackPosition.BOTTOM,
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
                      )),
                ),
                SizedBox(height: 20.h),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
