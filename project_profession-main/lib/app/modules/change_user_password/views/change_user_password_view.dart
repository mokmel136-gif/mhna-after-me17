import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';
import '../../../core/resources/color_manager.dart';
import '../../../core/resources/font_manager.dart';
import '../../../core/widgets/button_custom.dart';
import '../../../core/widgets/TextField.dart';
import '../controllers/change_user_password_controller.dart';

class ChangeUserPasswordView extends GetView<ChangeUserPasswordController> {
  const ChangeUserPasswordView({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Theme.of(context).scaffoldBackgroundColor,
      appBar: AppBar(
        title: Text(
          'تغيير كلمة المرور',
          style: FontManager.h1_24_700(color: Theme.of(context).textTheme.bodyLarge!.color),
        ),
        centerTitle: true,
        backgroundColor: Colors.transparent,
        elevation: 0,
        leading: IconButton(
          icon: Icon(Icons.arrow_back_ios, color: ColorManager.primary),
          onPressed: () => Get.back(),
        ),
      ),
      body: Form(
        key: controller.formKey,
        child: SingleChildScrollView(
          physics: const BouncingScrollPhysics(),
          child: Padding(
            padding: EdgeInsets.symmetric(horizontal: 20.w),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                const SizedBox(height: 32),
                Center(
                  child: Container(
                    padding: EdgeInsets.all(20.r),
                    decoration: BoxDecoration(
                      border: Border.all(color: ColorManager.primary),
                      color: ColorManager.primary.withOpacity(0.1),
                      shape: BoxShape.circle,
                    ),
                    child: Icon(
                      Icons.lock_reset_rounded,
                      size: 80.sp,
                      color: ColorManager.primary,
                    ),
                  ),
                ),
                const SizedBox(height: 40),
                
                Text(
                  'أدخل كلمة المرور الجديدة',
                  style: FontManager.h2_16_400(
                    color: Theme.of(context).textTheme.bodyLarge!.color,
                    fontWeight: FontWeight.w600,
                  ),
                ),
                const SizedBox(height: 24),

                _buildPasswordField(
                  context,
                  controller.oldPasswordController,
                  "كلمة المرور الحالية",
                  controller.isOldPasswordVisible,
                  controller.toggleOldPasswordVisibility,
                  (value) {
                    if (value == null || value.isEmpty) {
                      return 'الرجاء إدخال كلمة المرور الحالية';
                    }
                    return null;
                  },
                ),
                
                const SizedBox(height: 16),
                
                _buildPasswordField(
                  context,
                  controller.newPasswordController,
                  "كلمة المرور الجديدة",
                  controller.isNewPasswordVisible,
                  controller.toggleNewPasswordVisibility,
                  (value) {
                    if (value == null || value.isEmpty) {
                      return 'الرجاء إدخال كلمة المرور الجديدة';
                    }
                    if (value.length < 6) {
                      return 'كلمة المرور يجب أن تكون 6 أحرف على الأقل';
                    }
                    return null;
                  },
                ),
                
                const SizedBox(height: 16),

                _buildPasswordField(
                  context,
                  controller.confirmPasswordController,
                  "تأكيد كلمة المرور",
                  controller.isConfirmPasswordVisible,
                  controller.toggleConfirmPasswordVisibility,
                  (value) {
                    if (value == null || value.isEmpty) {
                      return 'الرجاء تأكيد كلمة المرور الجديدة';
                    }
                    if (value != controller.newPasswordController.text) {
                      return 'كلمة المرور غير متطابقة';
                    }
                    return null;
                  },
                ),

                const SizedBox(height: 48),
                
                ButtonCustom(
                  text: 'تحديث كلمة المرور',
                  textColor: Theme.of(context).textTheme.bodyLarge!.color,
                  onTap: controller.changePassword,
                  height: 55.h,
                  width: double.infinity,
                  backgroundColor: ColorManager.primary,
                ),
                const SizedBox(height: 40),
              ],
            ),
          ),
        ),
      ),
    );
  }

  Widget _buildPasswordField(
    BuildContext context, 
    TextEditingController textController, 
    String label, 
    RxBool isVisible, 
    VoidCallback onToggle,
    String? Function(String?)? validator,
  ) {
    return Container(
      width: double.infinity,
      padding: EdgeInsets.symmetric(horizontal: 16.w, vertical: 8.h),
      decoration: BoxDecoration(
        color: Theme.of(context).cardColor,
        borderRadius: BorderRadius.circular(20.r),
        border: Border.all(color: ColorManager.primary),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withOpacity(0.04),
            blurRadius: 10,
            offset: const Offset(0, 2),
          ),
        ],
      ),
      child: Obx(() => Textfield(
        validator: validator,
        TextController: textController,
        obscureText: !isVisible.value,
        textAlign: TextAlign.right,
        ico: IconButton(
          icon: Icon(
            isVisible.value ? Icons.visibility_off_outlined : Icons.visibility_outlined,
            size: 24.sp,
            color: ColorManager.primary,
          ),
          onPressed: onToggle,
        ),
        titl: label,
        color: Theme.of(context).cardColor,
      )),
    );
  }
}
