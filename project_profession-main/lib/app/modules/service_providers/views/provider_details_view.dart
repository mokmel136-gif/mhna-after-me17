import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';
import 'package:get_storage/get_storage.dart';
import 'package:get/get_state_manager/src/simple/get_view.dart';

import '../../../core/resources/color_manager.dart';
import '../../../core/resources/font_manager.dart';
import '../../../routes/app_pages.dart';
import '../../service_request/views/service_request_view.dart';
import '../../services/models/serviceprovider.dart';
import '../controllers/service_providers_controller.dart';


class ProviderDetailsView extends GetView<ServiceProvidersController> {
  final ServiceProvider item;
  final String serviceTitle;
  final String serviceIcon;

  const ProviderDetailsView({
    super.key,
    required this.item,
    required this.serviceTitle,
    required this.serviceIcon,
  });

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: CustomScrollView(
        slivers: [
          // App Bar with Provider Header
          SliverAppBar(
            expandedHeight: 200.h,
            pinned: true,
            backgroundColor: ColorManager.primary,
            flexibleSpace: FlexibleSpaceBar(
              background: Container(
                decoration: BoxDecoration(
                  gradient: LinearGradient(
                    begin: Alignment.topLeft,
                    end: Alignment.bottomRight,
                    colors: [
                      ColorManager.primary,
                      ColorManager.primary.shade400,
                    ],
                  ),
                ),
                child: Center(
                  child: Column(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      SizedBox(height: 40.h),
                  Container(
                    padding: EdgeInsets.all(4.r),
                    decoration: BoxDecoration(
                      shape: BoxShape.circle,
                      border: Border.all(color: ColorManager.primary, width: 2),
                    ),
                   child: CircleAvatar(
                     radius: 40.r,
                     backgroundColor: Theme.of(context).cardColor,
                     child: Text(
                       item.name.substring(0, 1),
                       style: FontManager.h1_32_500(color: ColorManager.primary),
                     ),
                   ),
                  ),
                      SizedBox(height: 12.h),
                      Text(
                        item.name,
                        style: FontManager.h2_18_700(color: Colors.white),
                      ),
                      SizedBox(height: 8.h),
                      Row(
                        mainAxisAlignment: MainAxisAlignment.center,
                        children: [
                          Icon(Icons.star, color: Colors.amber, size: 18.w),
                          SizedBox(width: 4.w),
                          Text(
                            '${item.rating}',
                            style: FontManager.h2_14_400(color: Colors.white),
                          ),
                          SizedBox(width: 16.w),
                          Text(
                            '${item.distance} كم',
                            style: FontManager.h2_14_400(color: Colors.white.withOpacity(0.8)),
                          ),
                          SizedBox(width: 16.w),
                          Text(
                            'تبدأ من ${item.price.toInt()} ر.س',
                            style: FontManager.h2_14_400(color: Colors.white, fontWeight: FontWeight.bold),
                          ),
                        ],
                      ),
                    ],
                  ),
                ),
              ),
            ),
          ),

          // Content
          SliverToBoxAdapter(
            child: Padding(
              padding: EdgeInsets.all(20.w),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  // About Section
                  Text(
                    'نبذة عن مزود الخدمة',
                    style: FontManager.h2_18_700(color: Theme.of(context).textTheme.bodyLarge!.color,),
                  ),
                  SizedBox(height: 12.h),
                  Text(
                    item.bio,
                    style: FontManager.h2_14_400(color: Theme.of(context).textTheme.bodyLarge!.color,),
                  ),
                  SizedBox(height: 24.h),

                  // Services Section
                  Text(
                    'الخدمات المقدمة',
                    style: FontManager.h2_18_700(color: Theme.of(context).textTheme.bodyLarge!.color,),
                  ),
                  SizedBox(height: 12.h),
                  Wrap(
                    spacing: 8.w,
                    runSpacing: 8.h,
                    children: item.services.map((service) => Container(
                      padding: EdgeInsets.symmetric(horizontal: 12.w, vertical: 8.h),
                      decoration: BoxDecoration(
                        color: ColorManager.primary.withOpacity(0.1),
                        border: Border.all(color: ColorManager.primary),
                        borderRadius: BorderRadius.circular(20.r),
                      ),
                      child: Text(
                        service,
                        style: FontManager.h3_12_400(color: ColorManager.primary),
                      ),
                    )).toList(),
                  ),
                  SizedBox(height: 24.h),

                  // Reviews Section
                  Text(
                    'التقييمات',
                    style: FontManager.h2_18_700(color: Theme.of(context).textTheme.bodyLarge!.color,),
                  ),
                  SizedBox(height: 12.h),
                  // Sample reviews
                  _buildReviewItem(context, 'أحمد علي', 5.0, 'خدمة ممتازة وسريعة'),
                  _buildReviewItem(context, 'سارة محمد', 4.5, 'عمل احترافي'),

                  SizedBox(height: 100.h),
                ],
              ),
            ),
          ),
        ],
      ),
      bottomSheet: Container(
        padding: EdgeInsets.all(20.w),
        decoration: BoxDecoration(
          color: Theme.of(context).cardColor,
          boxShadow: [
            BoxShadow(
              color: Colors.black.withOpacity(0.05),
              blurRadius: 10,
              offset: const Offset(0, -2),
            ),
          ],
        ),
        child: SafeArea(
          child: SizedBox(
            width: double.infinity,
            height: 56.h,
            child: ElevatedButton(
                onPressed: () {
                  final box = GetStorage();
                  final isLoggedIn = box.read('isLoggedIn') ?? false;
                  
                  if (isLoggedIn) {
                    Get.toNamed(
                      Routes.SERVICE_REQUEST,
                      arguments: {
                        'provider': item,
                        'serviceTitle': serviceTitle,
                        'serviceIcon': serviceIcon,
                      },
                    );
                  } else {
                    Get.toNamed(Routes.LOGIN);
                  }
                },
              style: ElevatedButton.styleFrom(
                side: BorderSide(color: ColorManager.primary),
                shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(32.r)),
                padding: EdgeInsets.symmetric(vertical: 16.h),
                backgroundColor: Theme.of(context).cardColor,
              ),
              // style: ElevatedButton.styleFrom(
              //   backgroundColor: ColorManager.primary,
              //   shape: RoundedRectangleBorder(
              //     borderRadius: BorderRadius.circular(16.r),
              //   ),
              // ),
              child: Text(
                'طلب الخدمة',
                style: FontManager.h2_16_400(color: ColorManager.primary, fontWeight: FontWeight.w600),
              ),
            ),
          ),
        ),
      ),
    );
  }

  Widget _buildReviewItem(BuildContext context, String name, double rating, String comment) {
    return Container(
      margin: EdgeInsets.only(bottom: 12.h),
      padding: EdgeInsets.all(12.w),
      decoration: BoxDecoration(
        color: Theme.of(context).cardColor,
        border: Border.all(color: ColorManager.primary),
        borderRadius: BorderRadius.circular(20.r),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withOpacity(0.04),
            blurRadius: 10,
            offset: const Offset(0, 4),
          ),
        ],
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              Container(
                // padding: EdgeInsets.all(4.r),
                decoration: BoxDecoration(
                  shape: BoxShape.circle,
                  border: Border.all(color: ColorManager.primary, width: 2),
                ),
                child: CircleAvatar(
                  radius: 16.r,
                  backgroundColor: Theme.of(context).cardColor,
                  child: Icon(Icons.person, size: 18.w, color: ColorManager.primary),
                ),
              ),

              SizedBox(width: 8.w),
              Text(
                name,
                style: FontManager.h2_14_400(
                  color: Theme.of(context).textTheme.bodyLarge!.color,
                  fontWeight: FontWeight.w600,
                ),
              ),
              const Spacer(),
              Icon(Icons.star, color: Colors.amber, size: 14.w),
              SizedBox(width: 4.w),
              Text(
                rating.toString(),
                style: FontManager.h3_12_400(color: ColorManager.primary,),
              ),
            ],
          ),
          SizedBox(height: 8.h),
          Text(
            comment,
            style: FontManager.h3_12_400(color: Theme.of(context).textTheme.bodyLarge!.color,),
          ),
        ],
      ),
    );
  }
}