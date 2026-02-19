import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';
import '../../../core/resources/color_manager.dart';
import '../../../core/resources/font_manager.dart';
import '../../../core/widgets/button_custom.dart';
import '../controllers/complaints_controller.dart';

class ComplaintsView extends GetView<ComplaintsController> {
  const ComplaintsView({super.key});
  
  @override
  Widget build(BuildContext context) {
    return Directionality(
      textDirection: TextDirection.rtl,
      child: Scaffold(
        backgroundColor: Theme.of(context).scaffoldBackgroundColor,
        appBar: AppBar(
          title: const Text('تقديم شكوى'),
          centerTitle: true,
          backgroundColor: Theme.of(context).cardColor,
          elevation: 0,
        ),
        body: SingleChildScrollView(
          physics: const BouncingScrollPhysics(),
          child: Padding(
            padding: EdgeInsets.all(20.r),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  'أخبرنا عن المشكلة التي تواجهها',
                  style: FontManager.h2_18_700(color: ColorManager.primary),
                ),
                SizedBox(height: 10.h),
                Text(
                  'فريق الدعم الفني مستعد لمساعدتك في أي وقت.',
                  style: FontManager.h3_12_400(color: Colors.grey),
                ),
                SizedBox(height: 30.h),
                
                _buildLabel('نوع الشكوى'),
                Obx(() => Container(
                  padding: EdgeInsets.symmetric(horizontal: 16.w),
                  decoration: BoxDecoration(
                    color: Theme.of(context).cardColor,
                    borderRadius: BorderRadius.circular(15.r),
                    border: Border.all(color: ColorManager.primary),
                  ),
                  child: DropdownButtonHideUnderline(
                    child: DropdownButton<String>(
                      value: controller.selectedCategory.value,
                      isExpanded: true,
                      borderRadius: BorderRadius.circular(15.r),
                      items: controller.categories.map((String category) {
                        return DropdownMenuItem<String>(
                          value: category,
                          child: Text(category),
                        );
                      }).toList(),
                      onChanged: (String? newValue) {
                        if (newValue != null) {
                          controller.selectedCategory.value = newValue;
                        }
                      },
                    ),
                  ),
                )),
                
                SizedBox(height: 20.h),
                _buildLabel('عنوان الشكوى'),
                TextField(
                  controller: controller.titleController,
                  decoration: _buildInputDecoration('مثلاً: مشكلة في الدفع، اقتراح لميزة جديدة...'),
                ),
                
                SizedBox(height: 20.h),
                _buildLabel('التفاصيل'),
                TextField(
                  controller: controller.descriptionController,
                  maxLines: 6,
                  decoration: _buildInputDecoration('يرجى شرح المشكلة بالتفصيل لمساعدتنا في حلها بشكل أسرع...'),
                ),
                
                SizedBox(height: 40.h),
                Obx(() => controller.isLoading.value 
                  ? const Center(child: CircularProgressIndicator())
                  : ButtonCustom(
                      text: 'إرسال الشكوى',
                      onTap: controller.submitComplaint,
                      backgroundColor: ColorManager.primary,
                      textColor: Colors.white,
                      height: 55.h,
                    ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }

  Widget _buildLabel(String label) {
    return Padding(
      padding: EdgeInsets.only(bottom: 8.h, right: 4.w),
      child: Text(
        label,
        style: FontManager.h2_16_400(fontWeight: FontWeight.bold),
      ),
    );
  }

  InputDecoration _buildInputDecoration(String hint) {
    return InputDecoration(
      hintText: hint,
      hintStyle: FontManager.h3_12_400(color: Colors.grey),
      filled: true,
      fillColor: Get.theme.cardColor,
      border: OutlineInputBorder(
        borderRadius: BorderRadius.circular(15.r),
        borderSide: BorderSide(color: ColorManager.primary),
      ),
      enabledBorder: OutlineInputBorder(
        borderRadius: BorderRadius.circular(15.r),
        borderSide: BorderSide(color: ColorManager.primary),
      ),
      focusedBorder: OutlineInputBorder(
        borderRadius: BorderRadius.circular(15.r),
        borderSide: BorderSide(color: ColorManager.primary, width: 2),
      ),
    );
  }
}
