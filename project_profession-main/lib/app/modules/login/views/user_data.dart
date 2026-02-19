import 'package:flutter/material.dart';
import 'package:project_profession/app/core/widgets/button_custom.dart';

import '../../../core/resources/color_manager.dart';
import '../../../core/resources/font_manager.dart';
import '../../../core/widgets/TextField.dart';

class UserData extends StatelessWidget {
  const UserData({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: ColorManager.primary[50]!,
      body: Stack(
          children: [
            Positioned(
              top: -50,
              right: -50,
              child: Container(
                width: 300,
                height: 300,
                decoration: BoxDecoration(
                  shape: BoxShape.circle,
                  color: ColorManager.secondary[100]!,
                ),
              ),
            ),
            Positioned.fill(
              child: SingleChildScrollView(
                physics: const BouncingScrollPhysics(),
                child: Column(
                  children: [
                    const SizedBox(height: 90),
                    Center(
                      child: Text(
                        "سجل بياناتك",
                        style: FontManager.h1_40_500(
                          color: ColorManager.bunker,
                        ),
                      ),
                    ),
                    const SizedBox(height: 33),
                    Padding(
                  padding: const EdgeInsets.symmetric(horizontal: 33),
                  child: Container(
                    width: double.infinity,
                    height: 100,
                    padding: const EdgeInsets.all(22),
                    decoration: BoxDecoration(
                      color: Theme.of(context).cardColor,
                      borderRadius: BorderRadius.circular(20),
                      border: Border.all(
                        color: Theme.of(context).cardColor,
                        width: 1,
                      ),
                      boxShadow: [
                        BoxShadow(
                          color: Colors.black.withOpacity(0.1),
                          blurRadius: 12,
                          offset: const Offset(0, 6),
                        ),
                      ],
                    ),
                    child: Textfield(
                      textAlign: TextAlign.right,
                      ico: Icon(
                        Icons.person_outline,
                        size: 43,
                        color:ColorManager.bunker[300]!,
                      ),
                      titl: "الاسم",
                      color: Theme.of(context).cardColor,
                    ),
                  )
                ),
                    const SizedBox(height: 22),
                    Padding(
                        padding: const EdgeInsets.symmetric(horizontal: 33),
                        child: Container(
                          width: double.infinity,
                          height: 100,
                          padding: const EdgeInsets.all(22),
                          decoration: BoxDecoration(
                            color: Theme.of(context).cardColor,
                            borderRadius: BorderRadius.circular(20),
                            border: Border.all(
                              color: Theme.of(context).cardColor,
                              width: 1,
                            ),
                            boxShadow: [
                              BoxShadow(
                                color: Colors.black.withOpacity(0.1),
                                blurRadius: 12,
                                offset: const Offset(0, 6),
                              ),
                            ],
                          ),
                          child: Textfield(
                            keyboardType: TextInputType.number,
                            textAlign: TextAlign.right,
                            ico: Icon(
                              Icons.phone,
                              size: 37,
                              color:ColorManager.bunker[300]!,
                            ),
                            titl: "رقم الجوال",
                            color: Theme.of(context).cardColor,
                          ),
                        )
                    ),
                    const SizedBox(height: 22),
                    Padding(
                        padding: const EdgeInsets.symmetric(horizontal: 33),
                        child: Container(
                          width: double.infinity,
                          height: 100,
                          padding: const EdgeInsets.all(22),
                          decoration: BoxDecoration(
                            color: Theme.of(context).cardColor,
                            borderRadius: BorderRadius.circular(20),
                            border: Border.all(
                              color: Theme.of(context).cardColor,
                              width: 1,
                            ),
                            boxShadow: [
                              BoxShadow(
                                color: Colors.black.withOpacity(0.1),
                                blurRadius: 12,
                                offset: const Offset(0, 6),
                              ),
                            ],
                          ),
                          child: Textfield(
                            textAlign: TextAlign.right,
                            ico: Icon(
                              Icons.location_on_outlined,
                              size: 37,
                              color:ColorManager.bunker[300]!,
                            ),
                            titl: "الموقع",
                            color: Theme.of(context).cardColor,
                          ),
                        )
                    ),
                    const SizedBox(height: 22),
                    const SizedBox(height: 20,),
                    ButtonCustom(
                        text: 'حفظ',
                        onTap: (){},
                      height: 60,
                      width: 300,
                      backgroundColor: ColorManager.splashGradientEnd,
                    ),
                    const SizedBox(height: 40,),
                  ],
                ),
              ),
            ),
          ],
        ),

    );
  }
}
