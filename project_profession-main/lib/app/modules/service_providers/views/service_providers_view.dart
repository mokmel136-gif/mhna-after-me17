import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';
import 'package:project_profession/app/core/resources/color_manager.dart';
import 'package:project_profession/app/core/resources/font_manager.dart';
import 'package:project_profession/app/modules/service_providers/views/provider_details_view.dart';

import '../controllers/service_providers_controller.dart';
import 'package:project_profession/app/modules/services/models/serviceprovider.dart';




class ServiceProvidersView extends GetView<ServiceProvidersController> {
  const ServiceProvidersView({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Obx(() => Text(
          controller.serviceTitle.value,
        )),
        actions: [
          IconButton(
            icon: Icon(Icons.tune, color: Theme.of(context).appBarTheme.iconTheme?.color),
            onPressed: () => _showFilterSheet(context),
          ),
        ],
      ),
      body: Column(
        children: [
          // Search Bar
          Padding(
            padding: EdgeInsets.symmetric(horizontal: 20.w, vertical: 10.h),
            child: Container(
              // padding: EdgeInsets.symmetric(horizontal: 16.w),
              decoration: BoxDecoration(
                // color: Theme.of(context).cardColor,
                borderRadius: BorderRadius.circular(16.r),
                border: Border.all(color: ColorManager.primary),
              ),
              child: TextField(
                controller: controller.searchController,
                textAlign: TextAlign.right,
                decoration: InputDecoration(
                  hintText: 'ابحث بالاسم عن مزود خدمة...',
                  hintStyle: FontManager.h2_14_400(color: ColorManager.grayShades[400]),
                  border: InputBorder.none,
                  prefixIcon: Icon(Icons.search, color: ColorManager.grayShades[400]),
                ),
                onChanged: (value) => controller.filterProviders(value),
              ),
            ),
          ),
          
          // Providers List
          Expanded(
            child: Obx(() {
              if (controller.filteredProviders.isEmpty) {
                return Center(
                  child: Text(
                    'لا يوجد مزودي خدمة',
                    style: FontManager.h2_16_400(color: ColorManager.grayShades[400]),
                  ),
                );
              }
              
              return ListView.builder(
                padding: EdgeInsets.symmetric(horizontal: 20.w),
                itemCount: controller.filteredProviders.length,
                itemBuilder: (context, index) {
                  return _buildProviderCard(context, controller.filteredProviders[index]);
                },
              );
            }),
          ),
        ],
      ),
    );
  }

  Widget _buildProviderCard(BuildContext context, ServiceProvider provider) {
    return InkWell(
      onTap: () => Get.to(() => ProviderDetailsView(
        item: provider, 
        serviceTitle: controller.serviceTitle.value,
        serviceIcon: controller.serviceIcon.value, 
      )),
      child: Container(
        margin: EdgeInsets.only(bottom: 16.h),
        padding: EdgeInsets.all(16.w),
        decoration: BoxDecoration(
          color: Theme.of(context).cardColor,
          border: Border.all(color: ColorManager.primary),
          borderRadius: BorderRadius.circular(24.r),
          boxShadow: [
            BoxShadow(
              color: Colors.black.withOpacity(0.04),
              blurRadius: 10,
              offset: const Offset(0, 4),
            ),
          ],
        ),
        child: Row(
          children: [
            // Provider Avatar
            CircleAvatar(
              radius: 30.r,
              backgroundColor: ColorManager.primary.withOpacity(0.1),
              child: Text(
                provider.name.substring(0, 1),
                style: FontManager.h1_24_700(color: ColorManager.primary),
              ),
            ),
            SizedBox(width: 16.w),
            
            // Provider Info
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    provider.name,
                    style: FontManager.h2_16_400(
                      fontWeight: FontWeight.w600,
                    ),
                  ),
                  SizedBox(height: 4.h),
                  Row(
                    children: [
                      Icon(Icons.star, color: Colors.amber, size: 16.w),
                      SizedBox(width: 4.w),
                      Text(
                        provider.rating.toString(),
                        style: FontManager.h3_12_400(color: Theme.of(context).textTheme.bodyLarge!.color,),
                      ),
                      SizedBox(width: 8.w),
                      Text(
                        '•',
                        style: FontManager.h3_12_400(color: ColorManager.grayShades[400]),
                      ),
                      SizedBox(width: 8.w),
                      Text(
                        '${provider.distance} كم',
                        style: FontManager.h3_12_400(color: ColorManager.grayShades[500]),
                      ),
                    ],
                  ),
                  SizedBox(height: 4.h),
                  Text(
                    provider.isAvailable ? 'متاح' : 'مشغول',
                    style: FontManager.h3_12_400(
                      color: provider.isAvailable ? Colors.green : Colors.orange,
                    ),
                  ),
                  SizedBox(height: 4.h),
                   Text(
                   'يبدأ من ${provider.price.toInt()} ر.س',
                    style: FontManager.h3_12_400(
                      color: ColorManager.primary,
                      fontWeight: FontWeight.bold
                    ), 
                  ),
                ],
              ),
            ),
            
            // Arrow
            Icon(Icons.arrow_back_ios, color: ColorManager.grayShades[400], size: 18.w),
          ],
        ),
      ),
    );
  }

  void _showFilterSheet(BuildContext context) {
    Get.bottomSheet(
      Container(
        padding: EdgeInsets.symmetric(horizontal: 20.w, vertical: 19.h),
        decoration: BoxDecoration(
          color: Theme.of(context).cardColor,
          borderRadius: BorderRadius.only(
            topLeft: Radius.circular(24.r),
            topRight: Radius.circular(24.r),
          ),
        ),
        child: SingleChildScrollView(
          child: Column(
            mainAxisSize: MainAxisSize.min,
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              // Handle
              Center(
                child: Container(
                  width: 40.w,
                  height: 4.h,
                  decoration: BoxDecoration(
                    border: Border.all(color: ColorManager.primary),
                    color: ColorManager.grayShades[200],
                    borderRadius: BorderRadius.circular(2.r),
                  ),
                ),
              ),
              SizedBox(height: 12.h),

              // Header
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  IconButton(
                    onPressed: () => Get.back(),
                    icon: Icon(Icons.close,color: ColorManager.primary,),
                  ),
                  Text(
                    'الفلترة والترتيب',
                    style: FontManager.h2_18_700(color: Theme.of(context).textTheme.bodyLarge!.color,),
                  ),
                  SizedBox(width: 48.w), // To balance the X icon
                ],
              ),
              Divider(color: ColorManager.primary,),
              SizedBox(height: 16.h),

              // Price Range
              Text(
                'نطاق السعر',
                style: FontManager.h2_16_400(color: Theme.of(context).textTheme.bodyLarge!.color, fontWeight: FontWeight.bold),
              ),
              Obx(() => Column(
                children: [
                   SliderTheme(
                    data: SliderThemeData(
                      rangeThumbShape: RoundRangeSliderThumbShape(enabledThumbRadius: 8.r),
                      activeTrackColor: ColorManager.primary,
                      inactiveTrackColor: ColorManager.grayShades[100],
                      thumbColor: Colors.white,
                      overlayColor: ColorManager.primary.withOpacity(0.1),
                    ),
                    child: RangeSlider(
                      values: controller.priceRange.value,
                      min: 0,
                      max: 1000,
                      onChanged: (values) => controller.updatePriceRange(values),
                    ),
                  ),
                  Padding(
                    padding: EdgeInsets.symmetric(horizontal: 12.w),
                    child: Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        Text('${controller.priceRange.value.start.toInt()} ر.س', style: FontManager.h3_12_400(color: Theme.of(context).textTheme.bodyLarge!.color,)),
                        Text('${controller.priceRange.value.end.toInt()} ر.س', style: FontManager.h3_12_400(color: Theme.of(context).textTheme.bodyLarge!.color,)),
                      ],
                    ),
                  ),
                ],
              )),
              SizedBox(height: 24.h),

              // Rating
              Text(
                'التقييم',
                style: FontManager.h2_16_400(color: Theme.of(context).textTheme.bodyLarge!.color, fontWeight: FontWeight.bold),
              ),
              SizedBox(height: 12.h),
              Obx(() => Row(
                children: List.generate(5, (index) {
                  final starValue = index + 1;
                  return IconButton(
                    onPressed: () => controller.toggleRating(starValue),
                    icon: Icon(
                      starValue <= controller.selectedRating.value ? Icons.star : Icons.star_border,
                      color: starValue <= controller.selectedRating.value ? Colors.amber : ColorManager.grayShades[300],
                      size: 28.w,
                    ),
                    padding: EdgeInsets.zero,
                    constraints: BoxConstraints(),
                  );
                }),
              )),
              SizedBox(height: 24.h),

              // Sub-categories
              Text(
                'القسم الفرعي',
                style: FontManager.h2_16_400(color: Theme.of(context).textTheme.bodyLarge!.color, fontWeight: FontWeight.bold),
              ),
              SizedBox(height: 12.h),
              Wrap(
                spacing: 8.w,
                runSpacing: 8.h,
                children: controller.availableSubCategories.map((cat) => Obx(() {
                  final isSelected = controller.selectedSubCategories.contains(cat);
                  return InkWell(
                    onTap: () => controller.toggleSubCategory(cat),
                    child: Container(
                      padding: EdgeInsets.symmetric(horizontal: 16.w, vertical: 8.h),
                      decoration: BoxDecoration(

                        color: isSelected ? ColorManager.primary.withOpacity(0.1) :  Theme.of(context).cardColor,
                        borderRadius: BorderRadius.circular(20.r),
                        border: Border.all(color: isSelected ? ColorManager.primary.withOpacity(0.1) : ColorManager.primary),
                      ),
                      child: Text(
                        cat,
                        style: FontManager.h3_12_400(
                          color: isSelected ? ColorManager.primary : Theme.of(context).textTheme.bodyLarge!.color,
                        ),
                      ),
                    ),
                  );
                })).toList(),
              ),
              SizedBox(height: 24.h),

              // Sort By
              Text(
                'الترتيب حسب',
                style: FontManager.h2_16_400(color: Theme.of(context).textTheme.bodyLarge!.color, fontWeight: FontWeight.bold),
              ),
              SizedBox(height: 12.h),
              Obx(() => Column(
                children: [
                  _buildSortOption('الأكثر شعبية', 'popular',context),
                  _buildSortOption('الأعلى تقييماً', 'rating',context),
                  _buildSortOption('الأعلى سعراً', 'price_high',context),
                  _buildSortOption('الأقل سعراً', 'price_low',context),
                ],
              )),
              SizedBox(height: 32.h),

              // Actions
              Row(
                children: [
                  Expanded(
                    child: ElevatedButton(
                      onPressed: () {
                        controller.applyFilters();
                        Get.back();
                      },
                      style: ElevatedButton.styleFrom(
                        backgroundColor: ColorManager.primary,
                        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(32.r)),
                        padding: EdgeInsets.symmetric(vertical: 16.h),
                      ),
                      child: Text('تطبيق الفلترة', style: FontManager.h2_14_400(color: Colors.white, fontWeight: FontWeight.bold)),
                    ),
                  ),
                  SizedBox(width: 12.w),
                  Expanded(
                    child: ElevatedButton(
                      onPressed: () => controller.resetFilters(),
                      style: ElevatedButton.styleFrom(
                        side: BorderSide(color: ColorManager.primary),
                        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(32.r)),
                        padding: EdgeInsets.symmetric(vertical: 16.h),
                        backgroundColor: Theme.of(context).cardColor,
                      ),
                      // style: ElevatedButton.styleFrom(
                      //   backgroundColor: ColorManager.grayShades[100],
                      //   minimumSize: Size(double.infinity, 50.h),
                      //   shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12.r)),
                      //   elevation: 0,
                      // ),
                      child: Text('إعادة تعيين', style: FontManager.h2_14_400(color: ColorManager.primary, fontWeight: FontWeight.bold)),
                    ),
                  ),
                ],
              ),
              SizedBox(height: 32.h),
            ],
          ),
        ),
      ),
      isScrollControlled: true,
    );
  }

  Widget _buildSortOption(String label, String value,BuildContext context) {
    final isSelected = controller.sortBy.value == value;
    return InkWell(
      onTap: () => controller.setSortBy(value),
      child: Container(
        margin: EdgeInsets.only(bottom: 8.h),
        padding: EdgeInsets.symmetric(horizontal: 16.w, vertical: 12.h),
        decoration: BoxDecoration(
          color: isSelected ? ColorManager.primary.withOpacity(0.05) : Colors.transparent,
          borderRadius: BorderRadius.circular(12.r),
        ),
        child: Row(
          children: [
            Container(
              width: 20.w,
              height: 20.w,
              decoration: BoxDecoration(
                shape: BoxShape.circle,
                border: Border.all(
                  color: isSelected ? ColorManager.primary : ColorManager.grayShades[300]!,
                  width: 2,
                ),
              ),
              child: isSelected
                  ? Center(
                      child: Container(
                        width: 10.w,
                        height: 10.w,
                        decoration: BoxDecoration(
                          shape: BoxShape.circle,
                          color: ColorManager.primary,
                        ),
                      ),
                    )
                  : null,
            ),
            SizedBox(width: 12.w),
            Expanded(
              child: Text(
                label,
                style: FontManager.h2_14_400(
                  color: isSelected ? ColorManager.primary : Theme.of(context).textTheme.bodyLarge!.color,
                  fontWeight: isSelected ? FontWeight.bold : FontWeight.normal,
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}




