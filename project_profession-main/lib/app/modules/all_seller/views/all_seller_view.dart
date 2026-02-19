import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';
import '../../../core/resources/color_manager.dart';
import '../../../core/resources/font_manager.dart';
import '../controllers/all_seller_controller.dart';
import 'seller_view.dart';

class AllSellerView extends GetView<AllSellerController> {
  const AllSellerView({super.key});
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('المتاجر'),
        centerTitle: true,
      ),
      body: Column(
        children: [
          /// حقل البحث
          Padding(
            padding: EdgeInsets.all(16.w),
            child: TextField(
              onChanged: (value) => controller.searchStores(value),
              decoration: InputDecoration(
                hintText: 'ابحث عن متجر...',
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
              child: Container(
                padding: EdgeInsets.all(20.w),
                decoration: BoxDecoration(
                  color: Theme.of(context).scaffoldBackgroundColor,
                  borderRadius: BorderRadius.only(
                    topLeft: Radius.circular(20.r),
                    topRight: Radius.circular(20.r),
                  ),
                ),
                child: Row(
                  children: [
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
              )),

          Expanded(
            child: Obx(() => GridView.builder(
                  padding: EdgeInsets.all(16.w),
                  gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
                    crossAxisCount: 2,
                    crossAxisSpacing: 16.w,
                    mainAxisSpacing: 16.h,
                    childAspectRatio: 0.9,
                  ),
                  itemCount: controller.filteredStores.length,
                  itemBuilder: (context, index) {
                    final store = controller.filteredStores[index];
                    return GestureDetector(
                      onTap: () {
                        Get.to(() => SellerView(
                              storeName: store['name']!,
                              storeIcon: store['icon']!,
                              storeRating: (store['rating'] ?? 0.0).toDouble(),
                            ));
                      },
                      child: Container(
                        decoration: BoxDecoration(
                          color: Theme.of(context).cardColor,
                          borderRadius: BorderRadius.circular(16.r),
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
                          mainAxisAlignment: MainAxisAlignment.center,
                          children: [
                            CircleAvatar(
                              radius: 40.r,
                              backgroundImage: AssetImage(store['icon']!),
                              backgroundColor:
                                  ColorManager.primary.withOpacity(0.1),
                            ),
                            SizedBox(height: 12.h),
                            Text(
                              store['name']!,
                              style: FontManager.h2_16_400(
                                color: Theme.of(context)
                                    .textTheme
                                    .bodyLarge!
                                    .color,
                                fontWeight: FontWeight.bold,
                              ),
                              textAlign: TextAlign.center,
                              maxLines: 1,
                              overflow: TextOverflow.ellipsis,
                            ),
                            SizedBox(height: 4.h),
                            Row(
                              mainAxisAlignment: MainAxisAlignment.center,
                              children: [
                                Icon(Icons.star,
                                    color: Colors.amber, size: 16.r),
                                SizedBox(width: 4.w),
                                Text(
                                  (store['rating'] ?? 0.0).toString(),
                                  style: FontManager.h3_12_400(
                                      color: ColorManager.grayShades[600]),
                                ),
                              ],
                            ),
                          ],
                        ),
                      ),
                    );
                  },
                )),
          )
        ],
      ),
    );
  }
}
