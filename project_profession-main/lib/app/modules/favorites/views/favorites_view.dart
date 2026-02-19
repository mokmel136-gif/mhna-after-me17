import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';
import 'package:project_profession/app/core/resources/color_manager.dart';
import 'package:project_profession/app/core/resources/font_manager.dart';
import '../../../routes/app_pages.dart';
import '../../pieces/models/pieces_item.dart';
import '../../pieces/views/details.dart';
import '../../services/models/ServiceCategory.dart';
import '../controllers/favorites_controller.dart';
import '../controllers/favorites_service.dart';

class FavoritesView extends GetView<FavoritesController> {
  const FavoritesView({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Theme.of(context).scaffoldBackgroundColor,
      appBar: AppBar(
        backgroundColor: Theme.of(context).scaffoldBackgroundColor,
        elevation: 0,
        centerTitle: true,
        title: Text(
          'المفضلة',
          style: FontManager.h1_24_700(
              color: Theme.of(context).colorScheme.onSurface),
        ),
        // leading: IconButton(
        //   icon: Icon(Icons.arrow_forward_ios, color: Theme.of(context).colorScheme.onSurface),
        //   onPressed: () => Get.back(),
        // ),
      ),
      body: Obx(() {
        if (controller.favoritesItems.isEmpty) {
          return Center(
            child: Column(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                Icon(
                  Icons.favorite_border,
                  size: 100.w,
                  color: ColorManager.grayShades[300],
                ),
                SizedBox(height: 20.h),
                Text(
                  'قائمة المفضلة فارغة',
                  style: FontManager.h2_18_700(
                      color: ColorManager.grayShades[400]),
                ),
              ],
            ),
          );
        }

        return ListView.builder(
          padding: EdgeInsets.symmetric(horizontal: 16.w, vertical: 10.h),
          itemCount: controller.favoritesItems.length,
          itemBuilder: (context, index) {
            final item = controller.favoritesItems[index];
            return _buildFavoriteItem(context, item);
          },
        );
      }),
    );
  }

// ... (existing imports)

  Widget _buildFavoriteItem(BuildContext context, FavoriteItem item) {
    return InkWell(
      onTap: () {
        if (item.type == 'service') {
          try {
            final serviceItem = ServiceCategory.fromJson(item.data);
            Get.toNamed(
              Routes.SERVICE_PROVIDERS,
              arguments: {
                'categoryId': serviceItem.id,
                'title': serviceItem.c_title,
                'icon': serviceItem.c_icon,
              },
            );
          } catch (e) {
            print('Error navigating to service: $e');
            Get.snackbar('خطأ', 'تعذر تحميل تفاصيل الخدمة');
          }
        } else if (item.type == 'product') {
          try {
            final productItem = PiecesItem.fromJson(item.data);
            Get.to(() => Details(item: productItem));
          } catch (e) {
            Get.snackbar('خطأ', 'تعذر تحميل تفاصيل المنتج');
          }
        }
      },
      child: Container(
        margin: EdgeInsets.only(bottom: 16.h),
        padding: EdgeInsets.all(12.w),
        decoration: BoxDecoration(
          color: Theme.of(context).cardColor,
          border: Border.all(color: ColorManager.primary),
          borderRadius: BorderRadius.circular(16.r),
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
                      color: Theme.of(context).colorScheme.onSurface,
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

            // Delete Action
            IconButton(
              onPressed: () => controller.removeFromFavorites(item.id),
              icon: Icon(
                Icons.delete_outline,
                color: Colors.red[400],
              ),
            ),
          ],
        ),
      ),
    );
  }
}
