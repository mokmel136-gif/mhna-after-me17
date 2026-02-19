import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';
import 'package:get_storage/get_storage.dart';
import 'package:project_profession/app/core/resources/color_manager.dart';
import 'package:project_profession/app/core/widgets/button_custom.dart';
import 'package:project_profession/app/modules/favorites/controllers/favorites_service.dart';

import '../../../core/resources/font_manager.dart';
import 'package:project_profession/app/modules/cart/controllers/cart_controller.dart';
import '../../../routes/app_pages.dart';
import '../controllers/pieces_controller.dart';
import '../models/pieces_item.dart';
import 'package:project_profession/app/modules/pieces/views/store.dart';

class Details extends GetView<PiecesController> {
  final PiecesItem item;
  final favoritesController = Get.find<FavoritesService>();
  Details({super.key,required this.item,});

  @override
  Widget build(BuildContext context) {
    return Directionality(
        textDirection: TextDirection.ltr,
        child: Scaffold(
          appBar: AppBar(
            backgroundColor: Theme.of(context).cardColor,
            centerTitle: true,
            title: Text("تفاصيل المنتج"),
            leading: Obx(() => IconButton(
              onPressed: () => favoritesController.toggleFavorite(
                id: item.id.toString(),
                title: item.title,
                price: item.price,
                image: item.image,
                type: 'product',
                data: item.toJson(),
              ),
              icon: Icon(
                favoritesController.isFavorite(item.id.toString())
                    ? Icons.favorite
                    : Icons.favorite_border,
                color: favoritesController.isFavorite(item.id.toString()) ? Colors.red : Theme.of(context).textTheme.bodyLarge!.color,
              ),
            )),
            actions: [
              IconButton(
                icon: Icon(Icons.arrow_forward),
                onPressed: (){
                  Get.back();
                },
              )
            ],
          ),
          bottomNavigationBar: Container(
            padding: EdgeInsets.all(18),
            color: Theme.of(context).cardColor,
            child: Row(
              mainAxisAlignment: MainAxisAlignment.spaceAround,
              children: [
                Expanded(
                    child: ButtonCustom(
                      text: 'اشترِ الآن',
                      textColor: ColorManager.primary,
                      onTap: (){
                        final box = GetStorage();
                        final isLoggedIn = box.read('isLoggedIn') ?? false;

                        if (isLoggedIn) {
                          final cartController = Get.find<CartController>();
                          cartController.addToCart(CartItem(
                            id: item.id.toString(),
                            title: item.title,
                            price: double.tryParse(item.price) ?? 0,
                            image: item.image,
                            quantity: 1.obs,
                          ));
                          Get.toNamed('/cart');
                        } else {
                          Get.toNamed(Routes.LOGIN);
                        }
                      },
                      height: 60.h,
                      backgroundColor: ColorManager.primary[100],
                    )
                ),
                SizedBox(width: 12,),
                Expanded(
                  child: ButtonCustom(
                    text: 'أضف إلى السلة',
                    textColor: ColorManager.primary,
                    onTap: (){
                      final cartController = Get.find<CartController>();
                      cartController.addToCart(CartItem(
                        id: item.id.toString(),
                        title: item.title,
                        price: double.tryParse(item.price) ?? 0,
                        image: item.image,
                        quantity: 1.obs,
                      ));
                    },
                    height: 60.h,
                    backgroundColor: ColorManager.primary,
                  ),
                ),
              ],
            ),
          ),
          body: SingleChildScrollView(
            child: Column(
              children: [
                Image.asset(item.image),
                SizedBox(height: 20,),
                Container(
                    width: 340,
                    height: 140,
                    padding: EdgeInsets.all(14),
                    decoration: BoxDecoration(
                      borderRadius: BorderRadius.circular(22),
                      border: Border.all(color: ColorManager.primary),
                      color: Theme.of(context).cardColor,
                    ),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.end,
                      children: [
                        Row(
                          mainAxisAlignment: MainAxisAlignment.spaceBetween,
                          children: [


                            InkWell(
                              onTap: () => Get.to(() => StoreView(
                                storeName: item.storeName,
                                storeIcon: item.storeIcon,
                              )),
                              child: Container(
                                  // padding: EdgeInsets.symmetric(horizontal: 12.w, vertical: 4.h),
                                  decoration: BoxDecoration(

                                    borderRadius: BorderRadius.circular(22),
                                    color: ColorManager.primary.withOpacity(0.1),
                                  ),
                                     child:  Row(
                                        children: [
                                          CircleAvatar(
                                            radius: 10.r,
                                            backgroundImage: AssetImage(item.storeIcon),
                                            backgroundColor: Colors.transparent,
                                          ),
                                          SizedBox(width: 8.w),
                                          Text(
                                            item.storeName,
                                            style: FontManager.h3_12_400(color: ColorManager.primary),
                                          ),
                                          SizedBox(width: 8.w),
                                          Icon(Icons.star, color: Colors.amber, size: 14.r),
                                          SizedBox(width: 2.w),
                                          Text(
                                            item.storeRating.toString(),
                                            style: FontManager.h3_10_400(color: ColorManager.grayShades[600]),
                                          ),
                                        ],
                                      ),
                              ),
                            ),
                            Text(
                              item.title,
                              style: FontManager.h1_40_500(color: Theme.of(context).textTheme.bodyLarge!.color,),
                            ),
                          ],
                        ),
                        SizedBox(height: 30,),
                        Row(
                          mainAxisAlignment: MainAxisAlignment.end,
                          children: [
                            Text(
                              "ريال",
                              style: FontManager.h2_18_700(color: Theme.of(context).textTheme.bodyLarge!.color,),
                              textAlign: TextAlign.center,
                            ),
                            SizedBox(width: 3,),
                            Text(
                              item.price,
                              style: FontManager.h2_18_700(color: Theme.of(context).textTheme.bodyLarge!.color,),
                              textAlign: TextAlign.center,
                            ),
                          ],
                        ),
                      ],
                    )
                ),
                SizedBox(height: 20,),
                // الوصف
                Obx(() => AnimatedContainer(
                  duration: const Duration(milliseconds: 300),
                  width: 340,
                  padding: const EdgeInsets.all(14),
                  decoration: BoxDecoration(
                    borderRadius: BorderRadius.circular(22),
                    border: Border.all(color: ColorManager.primary),
                    color: Theme.of(context).cardColor,
                  ),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.end,
                    children: [
                      Row(
                        mainAxisAlignment: MainAxisAlignment.spaceBetween,
                        children: [
                          GestureDetector(
                            onTap: controller.toggleDescription,
                            child: Icon(
                              controller.isDescriptionOpen.value
                                  ? Icons.keyboard_arrow_up_outlined
                                  : Icons.keyboard_arrow_down_outlined,
                            ),
                          ),
                          Text(
                            'الوصف',
                            style: FontManager.h2_18_700(color: Theme.of(context).textTheme.bodyLarge!.color,),
                          ),
                        ],
                      ),
                      AnimatedSize(
                        duration: const Duration(milliseconds: 300),
                        child: controller.isDescriptionOpen.value
                            ? Padding(
                          padding: const EdgeInsets.only(top: 20),
                          child: Text(
                            item.description,
                            style: FontManager.h2_16_400(
                              color: Theme.of(context).textTheme.bodyLarge!.color,
                            ),
                            textAlign: TextAlign.end,
                          ),
                        )
                            : const SizedBox(),
                      ),
                    ],
                  ),
                )),
                SizedBox(height: 20,),
                // الموصفات
                Obx(() => AnimatedContainer(
                  duration: const Duration(milliseconds: 300),
                  width: 340,
                  padding: const EdgeInsets.all(14),
                  decoration: BoxDecoration(
                    borderRadius: BorderRadius.circular(22),
                    border: Border.all(color: ColorManager.primary),
                    color: Theme.of(context).cardColor,
                  ),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.end,
                    children: [
                      Row(
                        mainAxisAlignment: MainAxisAlignment.spaceBetween,
                        children: [
                          GestureDetector(
                            onTap: controller.toggleSpecs,
                            child: Icon(
                              controller.isSpecsOpen.value
                                  ? Icons.keyboard_arrow_up_outlined
                                  : Icons.keyboard_arrow_down_outlined,
                            ),
                          ),
                          Text(
                            'المواصفات',
                            style: FontManager.h2_18_700(color: Theme.of(context).textTheme.bodyLarge!.color,),
                          ),
                        ],
                      ),
                      AnimatedSize(
                        duration: const Duration(milliseconds: 300),
                        child: controller.isSpecsOpen.value
                            ? Padding(
                          padding: const EdgeInsets.only(top: 20),
                          child: Text(
                            item.specifications,
                            style: FontManager.h2_16_400(
                              color: Theme.of(context).textTheme.bodyLarge!.color,
                            ),
                            textAlign: TextAlign.end,
                          ),
                        )
                            : const SizedBox(),
                      ),
                    ],
                  ),
                )),
                SizedBox(height: 20,),
                SizedBox(height: 20,),
              ],
            ),
          ),
        ),
    );
  }
}
