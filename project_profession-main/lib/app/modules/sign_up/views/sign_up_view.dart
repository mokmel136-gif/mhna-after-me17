import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

import 'package:get/get.dart';

import '../../../core/resources/color_manager.dart';
import '../../../core/resources/font_manager.dart';
import '../../../core/widgets/TextField.dart';
import '../controllers/sign_up_controller.dart';

class SignUpView extends GetView<SignUpController> {
  const SignUpView({super.key});
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Theme.of(context).scaffoldBackgroundColor,
      body: SafeArea(
        child: Stack(
          children: [
            Positioned(
              top: -50,
              right: -50,
              child: Container(
                width: 150,
                height: 150,
                decoration: BoxDecoration(
                  shape: BoxShape.circle,
                  gradient: LinearGradient(
                    colors: [
                      ColorManager.blue[300]!,
                      ColorManager.blue[100]!,
                    ],
                    begin: Alignment.topLeft,
                    end: Alignment.bottomRight,
                  ),
                ),
              ),
            ),
            // Top Left Blob (Blueish)
            Positioned(
              top: -30,
              left: -30,
              child: Container(
                width: 120,
                height: 120,
                decoration: BoxDecoration(
                  shape: BoxShape.circle,
                  gradient: LinearGradient(
                    colors: [
                      ColorManager.blue[300]!,
                      ColorManager.blue[100]!,
                    ],
                  ),
                ),
              ),
            ),
            // Bottom Left Blob (Large Cyan)
            Positioned(
              bottom: -100,
              left: -150,
              child: Container(
                width: 400,
                height: 400,
                decoration: BoxDecoration(
                  shape: BoxShape.circle,
                  gradient: LinearGradient(
                    colors: [
                      const Color(0xFF4DD0E1).withOpacity(0.5),
                      ColorManager.blue[700]!,
                    ],
                    begin: Alignment.topRight,
                    end: Alignment.bottomLeft,
                  ),
                ),
              ),
            ),
            Positioned.fill(
              child: SingleChildScrollView(
                physics: const BouncingScrollPhysics(),
                child: Column(
                  children: [
                    const SizedBox(height: 110),
                    Center(
                      child: Text(
                        "انشاء حساب",
                        style: FontManager.h1_40_500(
                          color: Theme.of(context).colorScheme.onSurface,
                        ),
                      ),
                    ),
                    const SizedBox(height: 33),
                    // Login Card
                    Padding(
                      padding: const EdgeInsets.symmetric(horizontal: 33),
                      child: Container(
                          width: double.infinity,
                          padding: const EdgeInsets.all(22),
                          decoration: BoxDecoration(
                            color: Theme.of(context).cardColor,
                            borderRadius: BorderRadius.circular(40),
                            border: Border.all(
                              color: ColorManager.primary,
                              width: 1,
                            ),
                            boxShadow: [
                              BoxShadow(
                                color: Colors.black.withOpacity(0.03),
                                blurRadius: 6,
                                offset: const Offset(0, 2),
                              ),
                            ],
                          ),
                          child: Form(
                            key: controller.formKey,
                            child: Column(
                              children: [
                                const SizedBox(height: 22),
                                Textfield(
                                  textAlign: TextAlign.right,
                                  TextController: controller.emailController,
                                  validator: controller.validateEmail,
                                  suffixIcon: Icon(
                                    Icons.phone_android_outlined,
                                    color: ColorManager.primary,
                                  ),
                                  titl: "بريد إلكتروني",
                                  color: Theme.of(context)
                                      .inputDecorationTheme
                                      .fillColor,
                                  disabled_Border: OutlineInputBorder(
                                      borderRadius: BorderRadius.circular(40),
                                      borderSide: BorderSide(
                                          color: ColorManager.primary)),
                                  enabled_Border: OutlineInputBorder(
                                      borderRadius: BorderRadius.circular(40),
                                      borderSide: BorderSide(
                                          color: ColorManager.primary)),
                                  focused_Border: OutlineInputBorder(
                                      borderRadius: BorderRadius.circular(40),
                                      borderSide: BorderSide(
                                          color: ColorManager.primary)),
                                  focused_ErrorBorder: OutlineInputBorder(
                                      borderRadius: BorderRadius.circular(40),
                                      borderSide:
                                          const BorderSide(color: Colors.red)),
                                  error_Border: OutlineInputBorder(
                                      borderRadius: BorderRadius.circular(40),
                                      borderSide:
                                          const BorderSide(color: Colors.red)),
                                ),
                                const SizedBox(height: 22),
                                Textfield(
                                  TextController: controller.passwordController,
                                  textAlign: TextAlign.right,
                                  validator: controller.validatePassword,
                                  suffixIcon: Icon(
                                    Icons.lock_outline,
                                    color: ColorManager.primary,
                                  ),
                                  titl: "كلمة المرور",
                                  color: Theme.of(context)
                                      .inputDecorationTheme
                                      .fillColor,
                                  disabled_Border: OutlineInputBorder(
                                      borderRadius: BorderRadius.circular(40),
                                      borderSide: BorderSide(
                                          color: ColorManager.primary)),
                                  enabled_Border: OutlineInputBorder(
                                      borderRadius: BorderRadius.circular(40),
                                      borderSide: BorderSide(
                                          color: ColorManager.primary)),
                                  focused_Border: OutlineInputBorder(
                                      borderRadius: BorderRadius.circular(40),
                                      borderSide: BorderSide(
                                          color: ColorManager.primary)),
                                  focused_ErrorBorder: OutlineInputBorder(
                                      borderRadius: BorderRadius.circular(40),
                                      borderSide:
                                          const BorderSide(color: Colors.red)),
                                  error_Border: OutlineInputBorder(
                                      borderRadius: BorderRadius.circular(40),
                                      borderSide:
                                          const BorderSide(color: Colors.red)),
                                ),
                                const SizedBox(height: 22),
                                Textfield(
                                  TextController:
                                      controller.confirmPasswordController,
                                  textAlign: TextAlign.right,
                                  validator: controller.validateConfirmPassword,
                                  suffixIcon: Icon(
                                    Icons.lock_outline,
                                    color: ColorManager.primary,
                                  ),
                                  titl: "تأكيد كلمة المرور",
                                  color: Theme.of(context)
                                      .inputDecorationTheme
                                      .fillColor,
                                  disabled_Border: OutlineInputBorder(
                                      borderRadius: BorderRadius.circular(40),
                                      borderSide: BorderSide(
                                          color: ColorManager.primary)),
                                  enabled_Border: OutlineInputBorder(
                                      borderRadius: BorderRadius.circular(40),
                                      borderSide: BorderSide(
                                          color: ColorManager.primary)),
                                  focused_Border: OutlineInputBorder(
                                      borderRadius: BorderRadius.circular(40),
                                      borderSide: BorderSide(
                                          color: ColorManager.primary)),
                                  focused_ErrorBorder: OutlineInputBorder(
                                      borderRadius: BorderRadius.circular(40),
                                      borderSide:
                                          const BorderSide(color: Colors.red)),
                                  error_Border: OutlineInputBorder(
                                      borderRadius: BorderRadius.circular(40),
                                      borderSide:
                                          const BorderSide(color: Colors.red)),
                                ),
                                SizedBox(
                                  height: 22,
                                ),
                                ElevatedButton(
                                  style: ElevatedButton.styleFrom(
                                    side:
                                        BorderSide(color: ColorManager.primary),
                                    shape: RoundedRectangleBorder(
                                        borderRadius:
                                            BorderRadius.circular(16.r)),
                                    padding:
                                        EdgeInsets.symmetric(vertical: 16.h),
                                    backgroundColor:
                                        Theme.of(context).cardColor,
                                  ),
                                  // style: ElevatedButton.styleFrom(
                                  //   backgroundColor: ColorManager.blue,
                                  //   fixedSize: const Size(250, 50),
                                  // ),
                                  onPressed: () {
                                    controller.signUp();
                                  },
                                  child: Text(
                                    "انشاء حساب",
                                    style: FontManager.h2_16_400(
                                      color: Theme.of(context)
                                          .textTheme
                                          .bodyLarge!
                                          .color,
                                    ),
                                  ),
                                ),
                              ],
                            ),
                          )),
                    ),
                    const SizedBox(height: 22),
                  ],
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
