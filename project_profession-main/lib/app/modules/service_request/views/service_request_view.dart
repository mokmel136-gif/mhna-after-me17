import 'dart:io';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';
import 'package:cached_network_image/cached_network_image.dart';
import 'package:project_profession/app/core/resources/color_manager.dart';
import 'package:project_profession/app/core/resources/font_manager.dart';

import '../../../core/resources/icon_manager.dart';

import '../controllers/service_request_controller.dart';

class ServiceRequestView extends GetView<ServiceRequestController> {
 const ServiceRequestView({super.key});

  @override
  Widget build(BuildContext context) {
    return Directionality(
        textDirection: TextDirection.ltr,
      child: Scaffold(
        appBar: AppBar(
          title: const Text('طلب خدمة جديدة'),
        ),
        body: SingleChildScrollView(
          padding: EdgeInsets.symmetric(horizontal: 24.w, vertical: 12.h),
          child: Stack(
            children: [
              // Vertical Line
              Positioned(
                right: 14.w,
                top: 24.h,
                bottom: 120.h,
                child: Container(
                  width: 1.w,
                  color: Theme.of(context).dividerColor.withOpacity(0.2),
                ),
              ),
              GetBuilder<ServiceRequestController>(
                builder: (controller) => Column(
                  children: [
                    // Step 1: Service Type
                    _buildStepItem(
                      context: context,
                      number: 1,
                      title: 'نوع الخدمة',
                      isCompleted: controller.isStep1Completed,
                      child: Container(
                        padding: EdgeInsets.all(16.w),
                        decoration: BoxDecoration(
                          color: Theme.of(context).cardColor,
                          border: Border.all(color: ColorManager.primary),
                          borderRadius: BorderRadius.circular(24.r),
                          boxShadow: [
                            BoxShadow(color: Colors.black.withOpacity(0.04), blurRadius: 10, offset: Offset(0, 4)),
                          ],
                        ),
                        child: Row(
                          mainAxisAlignment: MainAxisAlignment.end,
                          children: [
                            Icon(Icons.check_circle, color: Colors.teal.shade400, size: 22.w),
                            Expanded(
                              child: Text(
                                controller.selectedServiceType.value,
                                style: FontManager.h2_14_400(color: Theme.of(context).textTheme.bodyMedium!.color, fontWeight: FontWeight.bold),
                                textAlign: TextAlign.right,
                              ),
                            ),
                            SizedBox(width: 12.w),
                            Container(
                              padding: EdgeInsets.all(10.w),
                              decoration: BoxDecoration(
                                color: ColorManager.primary.withOpacity(0.1),
                                borderRadius: BorderRadius.circular(16.r),
                              ),
                              child: Icon(
                                  IconManager.getIcon(controller.serviceIcon),
                                  color: ColorManager.primary,
                                  size: 24.w
                              ),
                            ),
                          ],
                        ),
                      ),
                    ),

                    SizedBox(height: 24.h),

                    // Step 2: Provider Info
                    _buildStepItem(
                      context: context,
                      number: 2,
                      title: 'مزود الخدمة',
                      isCompleted: controller.isStep2Completed,
                      child: Container(
                        padding: EdgeInsets.all(14.w),
                        decoration: BoxDecoration(
                          color: Theme.of(context).cardColor,
                          borderRadius: BorderRadius.circular(24.r),
                          border: Border.all(color: ColorManager.primary),
                          boxShadow: [
                            BoxShadow(color: Colors.black.withOpacity(0.04), blurRadius: 10, offset: Offset(0, 4)),
                          ],
                        ),
                        child: Row(
                          mainAxisAlignment: MainAxisAlignment.end,
                          children: [
                            Icon(Icons.check_circle, color: Colors.teal.shade400, size: 22.w),
                            Expanded(
                              child: Column(
                                crossAxisAlignment: CrossAxisAlignment.end,
                                children: [
                                  Text(
                                    controller.provider.name,
                                    style: FontManager.h2_14_400(color: Theme.of(context).textTheme.bodyMedium!.color, fontWeight: FontWeight.bold),
                                  ),
                                  SizedBox(height: 2.h),
                                  Text(
                                    'تقييم ${controller.provider.rating} (125+)',
                                    style: FontManager.h3_10_400(color: ColorManager.grayShades[400]),
                                  ),
                                ],
                              ),
                            ),
                            SizedBox(width: 12.w),
                            Container(
                              width: 54.w,
                              height: 54.w,
                              decoration: BoxDecoration(
                                color: ColorManager.backgroundDark,
                                borderRadius: BorderRadius.circular(16.r),
                              ),
                              child: Center(
                                child: Text(
                                  controller.provider.name.isNotEmpty ? controller.provider.name.substring(0, 1) : '',
                                  style: FontManager.h1_24_700(color: ColorManager.primary),
                                ),
                              ),
                            ),
                          ],
                        ),
                      ),
                    ),

                    SizedBox(height: 24.h),

                    // Step 3: Photos
                    _buildStepItem(
                      context: context,
                      number: 3,
                      title: 'صور توضيحية للمشكلة',
                      isActive: !controller.isStep3Completed,
                      isCompleted: controller.isStep3Completed,
                      child: SingleChildScrollView(
                        scrollDirection: Axis.horizontal,
                        reverse: true, // RTL feel
                        child: Row(
                          mainAxisAlignment: MainAxisAlignment.end,
                          children: [
                            ...controller.photos.asMap().entries.map((entry) => Padding(
                              padding: EdgeInsets.only(left: 10.w),
                              child: _buildPhotoThumbnail(File(entry.value), () => controller.removePhoto(entry.key)),
                            )),
                            if (controller.photos.length < 5)
                              _buildAddPhotoButton(context),
                          ],
                        ),
                      ),
                    ),

                    SizedBox(height: 24.h),

                    // Step 4: Location
                    _buildStepItem(
                      context: context,
                      number: 4,
                      title: 'تحديد الموقع',
                      isActive: controller.isStep3Completed,
                      isCompleted: controller.isStep4Completed,
                      child: Column(
                        children: [
                          InkWell(
                            onTap: () => controller.fetchCurrentLocation(),
                            child: Container(
                              height: 150.h,
                              width: double.infinity,
                              decoration: BoxDecoration(
                                border: Border.all(color: ColorManager.primary),
                                borderRadius: BorderRadius.circular(20.r),
                                boxShadow: [
                                  BoxShadow(color: Colors.black.withOpacity(0.05), blurRadius: 10, offset: Offset(0, 4)),
                                ],
                              ),
                              child: ClipRRect(
                                borderRadius: BorderRadius.circular(20.r),
                                child: Stack(
                                  children: [
                                    // Real Map Image
                                    Obx(() => CachedNetworkImage(
                                      imageUrl: 'https://static-maps.yandex.ru/1.x/?ll=${controller.longitude.value},${controller.latitude.value}&z=17&l=map&size=650,450',
                                      placeholder: (context, url) => Container(
                                        color: ColorManager.grayShades[100],
                                        child: Center(child: CircularProgressIndicator(color: ColorManager.primary)),
                                      ),
                                      errorWidget: (context, url, error) => Container(
                                        color: ColorManager.grayShades[100],
                                        child: const Icon(Icons.map_outlined),
                                      ),
                                      fit: BoxFit.cover,
                                      width: double.infinity,
                                      height: double.infinity,
                                    )),
                                    // Shadow/Gradient Overlay
                                    Container(
                                      decoration: BoxDecoration(
                                        border: Border.all(color: ColorManager.primary),
                                        gradient: LinearGradient(
                                          begin: Alignment.topCenter,
                                          end: Alignment.bottomCenter,
                                          colors: [Colors.transparent, Colors.black.withOpacity(0.3)],
                                        ),
                                      ),
                                    ),
                                    Obx(() => Center(
                                      child: controller.isLocationLoading.value
                                          ? Container(
                                              padding: EdgeInsets.all(12.r),
                                              decoration: BoxDecoration(color: Colors.black45, shape: BoxShape.circle),
                                              child: CircularProgressIndicator(color: Colors.white, strokeWidth: 3),
                                            )
                                          : Column(
                                              mainAxisAlignment: MainAxisAlignment.center,
                                              children: [
                                                Icon(Icons.location_on, color: const Color(0xFFE91E63), size: 42.w),
                                                SizedBox(height: 8.h),
                                                if (controller.selectedLocation.value != 'الموقع غير محدد')
                                                  Container(
                                                    padding: EdgeInsets.symmetric(horizontal: 12.w, vertical: 6.h),
                                                    margin: EdgeInsets.symmetric(horizontal: 16.w),
                                                    decoration: BoxDecoration(
                                                      border: Border.all(color: ColorManager.primary),
                                                      color: Colors.white,
                                                      borderRadius: BorderRadius.circular(12.r),
                                                      boxShadow: [
                                                        BoxShadow(color: Colors.black.withOpacity(0.1), blurRadius: 4, offset: Offset(0, 2)),
                                                      ],
                                                    ),
                                                    child: Text(
                                                      controller.selectedLocation.value,
                                                      style: FontManager.h3_10_400(color: ColorManager.bunker, fontWeight: FontWeight.bold),
                                                      textAlign: TextAlign.center,
                                                    ),
                                                  ),
                                                if (controller.selectedLocation.value == 'الموقع غير محدد')
                                                  Container(
                                                    padding: EdgeInsets.symmetric(horizontal: 12.w, vertical: 6.h),
                                                    decoration: BoxDecoration(
                                                      color: Colors.white,
                                                      borderRadius: BorderRadius.circular(12.r),
                                                      border: Border.all(color: ColorManager.primary),
                                                    ),
                                                    child: Text('اضغط لتحديد موقعك بدقة', style: FontManager.h3_10_400(color: ColorManager.primary)),
                                                  ),
                                              ],
                                            ),
                                    )),
                                  ],
                                ),
                              ),
                            ),
                          ),
                          SizedBox(height: 16.h),
                          // Manual Address Form
                          Row(
                            children: [
                              Expanded(
                                child: _buildAddressField(
                                  context: context,
                                  controller: controller.cityController,
                                  label: 'المدينة',
                                  hint: 'اسم المدينة...',
                                  onChanged: (_) => controller.updateAddressFromFields(),
                                ),
                              ),
                              SizedBox(width: 12.w),
                              Expanded(
                                child: _buildAddressField(
                                  context: context,
                                  controller: controller.regionController,
                                  label: 'المنطقة',
                                  hint: 'المنطقة...',
                                  onChanged: (_) => controller.updateAddressFromFields(),
                                ),
                              ),
                            ],
                          ),
                          SizedBox(height: 12.h),
                          Row(
                            children: [
                              Expanded(
                                child: _buildAddressField(
                                  context: context,
                                  controller: controller.streetController,
                                  label: 'الشارع',
                                  hint: 'الشارع...',
                                  onChanged: (_) => controller.updateAddressFromFields(),
                                ),
                              ),
                              SizedBox(width: 12.w),
                              Expanded(
                                child: _buildAddressField(
                                  context: context,
                                  controller: controller.districtController,
                                  label: 'الحي',
                                  hint: 'الحي...',
                                  onChanged: (_) => controller.updateAddressFromFields(),
                                ),
                              ),
                            ],
                          ),
                        ],
                      ),
                    ),

                    SizedBox(height: 24.h),

                    // Step 5: Date & Time
                    _buildStepItem(
                      context: context,
                      number: 5,
                      title: 'التاريخ والوقت',
                      isActive: controller.isStep4Completed && !controller.isStep5Completed,
                      isCompleted: controller.isStep5Completed,
                      child: _buildActionButton(
                        context: context,
                        title: controller.isStep5Completed 
                            ? '${controller.selectedDate.value!.year}/${controller.selectedDate.value!.month}/${controller.selectedDate.value!.day} - ${controller.selectedTime.value!.format(context)}' 
                            : 'اختر الموعد المناسب',
                        icon: Icons.calendar_today,
                        isCompleted: controller.isStep5Completed,
                        onTap: () async {
                          final date = await showDatePicker(
                            context: context,
                            initialDate: DateTime.now(),
                            firstDate: DateTime.now(),
                            lastDate: DateTime.now().add(const Duration(days: 30)),
                          );
                          if (date != null) {
                            controller.setDate(date);
                            final time = await showTimePicker(
                              context: context,
                              initialTime: TimeOfDay.now(),
                            );
                            if (time != null) {
                              controller.setTime(time);
                            }
                          }
                        },
                      ),
                    ),

                    SizedBox(height: 24.h),

                    // Step 6: Description
                    _buildStepItem(
                      context: context,
                      number: 6,
                      title: 'وصف المشكلة',
                      isActive: controller.isStep5Completed,
                      isCompleted: controller.isStep6Completed,
                      child: TextField(
                        controller: controller.descriptionController,
                        maxLines: 3,
                        textAlign: TextAlign.right,
                        decoration: const InputDecoration(
                          hintText: 'اكتب تفاصيل أكثر عن المشكلة هنا...',
                          enabledBorder: OutlineInputBorder(
                            borderSide: BorderSide(color: ColorManager.primary)
                          )
                        ),
                      ),
                    ),

                    SizedBox(height: 48.h),

                    // Submit Button
                    Obx(() => Container(
                      width: double.infinity,
                      height: 58.h,
                      decoration: BoxDecoration(
                        color: (controller.isStep5Completed && controller.isStep6Completed)
                            ? ColorManager.primary
                            : Theme.of(context).dividerColor.withOpacity(0.1),
                        borderRadius: BorderRadius.circular(30.r),
                        boxShadow: [
                          if (controller.isStep5Completed && controller.isStep6Completed)
                            BoxShadow(color: ColorManager.primary.withOpacity(0.3), blurRadius: 15, offset: const Offset(0, 8)),
                        ],
                      ),
                      child: ElevatedButton(
                        onPressed: (controller.isStep5Completed && controller.isStep6Completed)
                            ? () => controller.submitRequest()
                            : null,
                        style: ElevatedButton.styleFrom(
                          side: BorderSide(color: ColorManager.primary),
                          shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(32.r)),
                          padding: EdgeInsets.symmetric(vertical: 16.h),
                          backgroundColor: Theme.of(context).cardColor,
                        ),
                        child: Text(
                          'تأكيد الطلب',
                          style: FontManager.h2_16_400(color: (controller.isStep5Completed && controller.isStep6Completed) ? ColorManager.primary : ColorManager.primary, fontWeight: FontWeight.bold),
                        ),
                      ),
                    )),
                  ],
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildStepItem({
    required BuildContext context,
    required int number,
    required String title,
    required Widget child,
    bool isActive = false,
    bool isCompleted = false,
  }) {
    return Row(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Expanded(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.end,
            children: [
              Text(
                title,
                style: FontManager.h2_16_400(
                  color: isActive || isCompleted ? Theme.of(context).textTheme.bodyMedium!.color : ColorManager.grayShades[400],
                  fontWeight: isActive || isCompleted ? FontWeight.bold : FontWeight.normal,
                ),
              ),
              SizedBox(height: 12.h),
              child,
            ],
          ),
        ),
        SizedBox(width: 16.w),
        Column(
          children: [
            Container(
              width: 30.w,
              height: 30.w,
              decoration: BoxDecoration(
                shape: BoxShape.circle,
                color: isCompleted ? Colors.teal.shade400 : Theme.of(context).cardColor,
                border: Border.all(
                  color: isCompleted ? Colors.teal.shade400 : (isActive ? ColorManager.primary : ColorManager.primary),
                  width: 2,
                ),
              ),
              child: Center(
                child: isCompleted
                    ? Icon(Icons.check, color: Colors.white, size: 16.w)
                    : Text(
                        number.toString(),
                        style: FontManager.h3_12_400(
                          color: isActive ? ColorManager.primary : ColorManager.grayShades[400],
                          fontWeight: FontWeight.bold,
                        ),
                      ),
              ),
            ),
          ],
        ),
      ],
    );
  }

  Widget _buildActionButton({
    required BuildContext context,
    required String title,
    required IconData icon,
    required bool isCompleted,
    required VoidCallback onTap,
  }) {
    return InkWell(
      onTap: onTap,
      child: Container(
        padding: EdgeInsets.symmetric(horizontal: 16.w, vertical: 14.h),
        decoration: BoxDecoration(
          color: Theme.of(context).cardColor,
          borderRadius: BorderRadius.circular(12.r),
          border: Border.all(
            color: isCompleted ? ColorManager.primary : ColorManager.primary,
          ),
        ),
        child: Row(
          mainAxisAlignment: MainAxisAlignment.end,
          children: [
            Expanded(
              child: Text(
                title,
                style: FontManager.h3_12_400(color: Theme.of(context).textTheme.bodyMedium!.color),
                textAlign: TextAlign.right,
                maxLines: 1,
                overflow: TextOverflow.ellipsis,
              ),
            ),
            SizedBox(width: 12.w),
            Icon(icon, color: isCompleted ? ColorManager.primary : ColorManager.grayShades[400], size: 20.w),
          ],
        ),
      ),
    );
  }

  Widget _buildPhotoThumbnail(File photo, VoidCallback onRemove) {
    return Stack(
      children: [
        ClipRRect(
          borderRadius: BorderRadius.circular(12.r),
          child: Image.file(
            photo,
            width: 70.w,
            height: 70.w,
            fit: BoxFit.cover,
          ),
        ),
        Positioned(
          top: 4,
          right: 4,
          child: InkWell(
            onTap: onRemove,
            child: Container(
              padding: EdgeInsets.all(2),
              decoration: BoxDecoration(
                color: Colors.red.withOpacity(0.8),
                shape: BoxShape.circle,
              ),
              child: Icon(Icons.close, color: Colors.white, size: 14.w),
            ),
          ),
        ),
      ],
    );
  }

  Widget _buildAddPhotoButton(BuildContext context) {
    return InkWell(
      onTap: () => controller.pickPhoto(context),
      child: Container(
        width: 70.w,
        height: 70.w,
        decoration: BoxDecoration(
          color: ColorManager.primary.withOpacity(0.05),
          borderRadius: BorderRadius.circular(12.r),
          border: Border.all(color: ColorManager.primary, style: BorderStyle.solid),
        ),
        child: Icon(Icons.add_a_photo, color: ColorManager.primary, size: 24.w),
      ),
    );
  }
  Widget _buildAddressField({
    required BuildContext context,
    required TextEditingController controller,
    required String label,
    required String hint,
    required Function(String) onChanged,
  }) {
    return Container(
      decoration: BoxDecoration(
        color: Theme.of(context).cardColor,
        borderRadius: BorderRadius.circular(12.r),
        border: Border.all(color: ColorManager.primary),
        boxShadow: [
          BoxShadow(color: Colors.black.withOpacity(0.02), blurRadius: 5, offset: Offset(0, 2)),
        ],
      ),
      child: TextField(
        controller: controller,
        onChanged: onChanged,
        textAlign: TextAlign.right,
        decoration: InputDecoration(
          // labelText: label,
          // labelStyle: FontManager.h3_12_400(color: ColorManager.primary),
          hintText: hint,
          hintStyle: FontManager.h3_10_400(color: ColorManager.grayShades[300]),
          contentPadding: EdgeInsets.symmetric(horizontal: 16.w, vertical: 12.h),
          border: OutlineInputBorder(
            borderRadius: BorderRadius.circular(12.r),
            borderSide: BorderSide(color: ColorManager.primary.withOpacity(0.2)),
          ),
          enabledBorder: OutlineInputBorder(
            borderRadius: BorderRadius.circular(12.r),
            borderSide: BorderSide(color: ColorManager.primary.withOpacity(0.2)),
          ),
          focusedBorder: OutlineInputBorder(
            borderRadius: BorderRadius.circular(12.r),
            borderSide: BorderSide(color: ColorManager.primary),
          ),
        ),
      ),
    );
  }
}
