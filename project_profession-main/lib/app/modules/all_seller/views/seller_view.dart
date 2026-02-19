import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';
import '../../../core/resources/color_manager.dart';
import '../../../core/resources/font_manager.dart';
import '../../cart/controllers/cart_controller.dart';
import '../../cart/views/cart_view.dart';
import '../../pieces/controllers/pieces_controller.dart';
import '../../pieces/views/details.dart';

class SellerView extends GetView<PiecesController> {
  final String storeName;
  final String storeIcon;
  final double storeRating;

  const SellerView(
      {super.key,
      required this.storeName,
      required this.storeIcon,
      required this.storeRating});

  @override
  Widget build(BuildContext context) {
    // Filter products by store name and search query
    controller.services.where((s) => s.storeName == storeName).toList();

    return Directionality(
      textDirection: TextDirection.rtl,
      child: Scaffold(
        appBar: AppBar(
          title: Text(storeName),
          centerTitle: true,
          actions: [
            IconButton(
              icon: Icon(Icons.shopping_cart, color: ColorManager.primary),
              onPressed: () => Get.to(() => const CartView()),
            ),
          ],
        ),
        backgroundColor: Theme.of(context).scaffoldBackgroundColor,
        body: SafeArea(
          child: Column(
            children: [
              /// حقل البحث
              Padding(
                padding: EdgeInsets.all(16.w),
                child: TextField(
                  onChanged: (value) => controller.search(value),
                  decoration: InputDecoration(
                    hintText: 'ابحث في منتجات المتجر...',
                    prefixIcon: const Icon(Icons.search),
                    border: OutlineInputBorder(
                      borderRadius: BorderRadius.circular(20.r),
                      borderSide: BorderSide(color: ColorManager.primary),
                    ),
                    enabledBorder: OutlineInputBorder(
                      borderRadius: BorderRadius.circular(20.r),
                      borderSide: BorderSide(color: ColorManager.primary),
                    ),
                    focusedBorder: OutlineInputBorder(
                      borderRadius: BorderRadius.circular(20.r),
                      borderSide: BorderSide(color: ColorManager.primary),
                    ),
                  ),
                ),
              ),

              /// خيارات الفرز
              Padding(
                padding: EdgeInsets.symmetric(horizontal: 16.w),
                child: Row(
                  children: [
                    ActionChip(
                      avatar: Obx(() => Icon(
                            controller.isPriceAscending.value
                                ? Icons.arrow_upward
                                : Icons.arrow_downward,
                            size: 16.r,
                          )),
                      label: const Text('السعر'),
                      onPressed: () => controller.sortByPrice(),
                    ),
                    SizedBox(width: 8.w),
                    ActionChip(
                      avatar: Obx(() => Icon(
                            controller.isRatingAscending.value
                                ? Icons.arrow_upward
                                : Icons.arrow_downward,
                            size: 16.r,
                          )),
                      label: const Text('التقييم'),
                      onPressed: () => controller.sortByRating(),
                    ),
                  ],
                ),
              ),

              Expanded(
                child: SingleChildScrollView(
                  child: Column(
                    children: [
                      SizedBox(height: 10.h),

                      /// عنوان القسم
                      Padding(
                        padding: EdgeInsets.symmetric(horizontal: 20.w),
                        child: Row(
                          children: [
                            CircleAvatar(
                              radius: 25.r,
                              backgroundImage: AssetImage(storeIcon),
                              backgroundColor:
                                  ColorManager.primary.withOpacity(0.1),
                            ),
                            SizedBox(width: 12.w),
                            Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                Row(
                                  children: [
                                    Text(
                                      storeName,
                                      style: FontManager.h2_18_700(
                                          color: Theme.of(context)
                                              .textTheme
                                              .bodyLarge!
                                              .color),
                                    ),
                                    SizedBox(width: 8.w),
                                    Icon(Icons.star,
                                        color: Colors.amber, size: 18.r),
                                    SizedBox(width: 4.w),
                                    Text(
                                      storeRating.toString(),
                                      style: FontManager.h3_12_400(
                                          color: ColorManager.grayShades[600]),
                                    ),
                                  ],
                                ),
                                Obx(() {
                                  // Filter filteredServices by storeName to show accurate count
                                  final displayList = controller
                                      .filteredServices
                                      .where((s) => s.storeName == storeName)
                                      .toList();
                                  return Text(
                                    '${displayList.length} منتج متوفر',
                                    style: FontManager.h3_12_400(
                                        color: ColorManager.grayShades[500]),
                                  );
                                }),
                              ],
                            ),
                          ],
                        ),
                      ),
                      SizedBox(height: 10.h),

                      /// GridView المنتجات (نفس تصميم PiecesView)
                      Padding(
                        padding: EdgeInsets.symmetric(horizontal: 10.w),
                        child: Obx(() {
                          final displayList = controller.filteredServices
                              .where((s) => s.storeName == storeName)
                              .toList();
                          return GridView.builder(
                            shrinkWrap: true,
                            physics: const NeverScrollableScrollPhysics(),
                            gridDelegate:
                                SliverGridDelegateWithFixedCrossAxisCount(
                              crossAxisCount: 2,
                              mainAxisSpacing: 10.w,
                              crossAxisSpacing: 10.w,
                              childAspectRatio: 0.56,
                            ),
                            itemCount: displayList.length,
                            itemBuilder: (context, index) {
                              final it = displayList[index];
                              return InkWell(
                                onTap: () => Get.to(() => Details(item: it)),
                                child: Container(
                                  decoration: BoxDecoration(
                                    color: Theme.of(context).cardColor,
                                    borderRadius: BorderRadius.circular(24.r),
                                    border:
                                        Border.all(color: ColorManager.primary),
                                    boxShadow: [
                                      BoxShadow(
                                        color: Colors.black.withOpacity(0.04),
                                        blurRadius: 10,
                                        offset: const Offset(0, 4),
                                      )
                                    ],
                                  ),
                                  child: Column(
                                    crossAxisAlignment:
                                        CrossAxisAlignment.start,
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
                                            SizedBox(height: 8.h),
                                            Row(
                                              children: [
                                                Text(
                                                  it.price,
                                                  style: FontManager.h2_18_700(
                                                      color:
                                                          ColorManager.primary),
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
                                                  minimumSize: Size(
                                                      double.infinity, 36.h),
                                                  shape: RoundedRectangleBorder(
                                                    borderRadius:
                                                        BorderRadius.circular(
                                                            12.r),
                                                  ),
                                                ),
                                                onPressed: () {
                                                  final cartController = Get
                                                      .find<CartController>();
                                                  cartController
                                                      .addToCart(CartItem(
                                                    id: it.id.toString(),
                                                    title: it.title,
                                                    price: double.tryParse(
                                                            it.price) ??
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
                          );
                        }),
                      ),
                      SizedBox(height: 20.h),
                    ],
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
