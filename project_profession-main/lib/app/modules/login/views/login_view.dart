import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';
import 'package:project_profession/app/core/resources/color_manager.dart';
import 'package:project_profession/app/core/resources/font_manager.dart';
import '../../../core/widgets/TextField.dart';
import '../../sign_up/controllers/sign_up_controller.dart';
import '../../sign_up/views/sign_up_view.dart';
import '../controllers/login_controller.dart';

class LoginView extends GetView<LoginController> {
   LoginView({super.key});
  @override
  Widget build(BuildContext context) {
    Get.put(SignUpController());
    return Scaffold(
      body: SafeArea(
          child:Stack(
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
                          "أهلأ بعودتك",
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
                                  const SizedBox(height: 12),
                                  Textfield(
                                    TextController: controller.emailController,
                                    validator: (value){
                                      if(value == null || value.isEmpty){
                                        return 'الرجاء إدخال البريد الإلكتروني';
                                      }
                                      final rgEx = RegExp(r'^[\w\.]+@([\w-]+\.)+[\w-]{2,3}$');
                                      if(!rgEx.hasMatch(value)){
                                        return 'الرجاء إدخال بريد إلكتروني بشكل صحيح';
                                      }
                                      return null;
                                    },
                                    textAlign: TextAlign.right,
                                    suffixIcon: Icon(
                                      Icons.phone_android_outlined,
                                      color: ColorManager.primary,
                                    ),
                                    titl: "بريد إلكتروني",
                                    color: Theme.of(context).inputDecorationTheme.fillColor,
                                    disabled_Border: OutlineInputBorder(
                                        borderRadius: BorderRadius.circular(40),
                                        borderSide: BorderSide(
                                            color: ColorManager.primary
                                        )
                                    ),
                                    enabled_Border: OutlineInputBorder(
                                        borderRadius: BorderRadius.circular(40),
                                        borderSide: BorderSide(
                                            color: ColorManager.primary
                                        )
                                    ),
                                    focused_Border: OutlineInputBorder(
                                        borderRadius: BorderRadius.circular(40),
                                        borderSide: BorderSide(
                                            color: ColorManager.primary
                                        )
                                    ),
                                    focused_ErrorBorder: OutlineInputBorder(
                                        borderRadius: BorderRadius.circular(40),
                                        borderSide: BorderSide(color: Colors.red)
                                    ),
                                    error_Border: OutlineInputBorder(
                                        borderRadius: BorderRadius.circular(40),
                                        borderSide: BorderSide(color: Colors.red)
                                    ),
                                  ),

                                  const SizedBox(height: 22),

                                  Textfield(
                                    TextController: controller.passwordController,
                                    validator: (value){
                                      if(value == null || value.isEmpty){
                                        return  'الرجاء إدخال كلمة المرور';
                                      }if(value.length < 8){
                                        return 'يجب أن تكون كلمة المرور اكثر من 8';
                                      }
                                      return null;
                                    },
                                    textAlign: TextAlign.right,
                                    suffixIcon: Icon(
                                      Icons.lock_outline,
                                      color: ColorManager.primary,
                                    ),
                                    titl: "كلمة المرور",
                                    color: Theme.of(context).inputDecorationTheme.fillColor,
                                    disabled_Border: OutlineInputBorder(
                                        borderRadius: BorderRadius.circular(40),
                                        borderSide: BorderSide(
                                            color: ColorManager.primary
                                        )
                                    ),
                                    enabled_Border: OutlineInputBorder(
                                        borderRadius: BorderRadius.circular(40),
                                        borderSide: BorderSide(
                                            color: ColorManager.primary
                                        )
                                    ),
                                    focused_Border: OutlineInputBorder(
                                        borderRadius: BorderRadius.circular(40),
                                        borderSide: BorderSide(
                                            color: ColorManager.primary
                                        )
                                    ),
                                    focused_ErrorBorder: OutlineInputBorder(
                                        borderRadius: BorderRadius.circular(40),
                                        borderSide: BorderSide(color: Colors.red)
                                    ),
                                    error_Border: OutlineInputBorder(
                                        borderRadius: BorderRadius.circular(40),
                                        borderSide: BorderSide(color: Colors.red)
                                    ),
                                  ),

                                  Row(
                                    children: [
                                      TextButton(
                                        onPressed: () {},
                                        child: Text(
                                          "نسيت كلمة المرور؟",
                                          style: FontManager.h2_16_400(
                                            color: ColorManager.primary,
                                          ),
                                        ),
                                      ),
                                    ],
                                  ),
                                 const SizedBox(height: 20,),
                                  ElevatedButton(
                                    style: ElevatedButton.styleFrom(
                                      side: BorderSide(color: ColorManager.primary),
                                      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16.r)),
                                      padding: EdgeInsets.symmetric(vertical: 16.h),
                                      backgroundColor: Theme.of(context).cardColor,
                                    ),
                                    // style: ElevatedButton.styleFrom(
                                    //   backgroundColor: ColorManager.blue,
                                    //   fixedSize: const Size(250, 50),
                                    // ),
                                    onPressed: () {
                                      controller.login();
                                    },
                                    child: Text(
                                      "تسجيل دخول",
                                      style: FontManager.h2_16_400(
                                        color: Theme.of(context).textTheme.bodyLarge!.color,
                                      ),
                                    ),
                                  ),
                                ],
                              ),
                          )
                        ),
                      ),
                      const SizedBox(height: 22),
                      // Bottom Card
                      Padding(
                        padding: const EdgeInsets.symmetric(horizontal: 33),
                        child: Container(
                          height: 53,
                          decoration: BoxDecoration(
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
                          child:Row(
                            mainAxisAlignment: MainAxisAlignment.center,
                              children: [
                                TextButton(onPressed: (){
                                  Get.to(()=> SignUpView());
                                },
                                  child: Text(
                                    "إنشاء حساب",
                                    style: FontManager.h2_16_400(
                                      color: ColorManager.primary,
                                    ),
                                  ),
                                ),
                                Text(
                                    "ليس لديك حساب؟"
                                ),
                              ],
                            )

                        ),
                      ),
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

