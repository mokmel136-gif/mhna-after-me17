import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';
import 'package:project_profession/app/core/resources/color_manager.dart';
import 'package:project_profession/app/core/resources/font_manager.dart';
import 'package:project_profession/app/core/widgets/TextField.dart';
import 'package:project_profession/app/routes/app_pages.dart';

import '../../../core/resources/icon_manager.dart';
import '../../pieces/models/category_item.dart';
import '../../pieces/views/details.dart';
import '../../service_providers/views/provider_details_view.dart';
import '../../services/controllers/services_controller.dart';
import '../../main/controllers/main_controller.dart';
import '../controllers/home_controller.dart';

class HomeView extends StatelessWidget {
  const HomeView({super.key});

  HomeController get controller {
    try {
      return Get.find<HomeController>();
    } catch (e) {
      return Get.put(HomeController());
    }
  }

  @override
  Widget build(BuildContext context) {
    return WillPopScope(
      onWillPop: () async {
        SystemNavigator.pop(); // إغلاق التطبيق
        return false; // منع الرجوع
      },
      child: Scaffold(
          body: SafeArea(
              child: SingleChildScrollView(
        child: Column(
          children: [
            Padding(
              padding: EdgeInsets.symmetric(horizontal: 20.w, vertical: 10.h),
              child: Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Obx(() => Flexible(
                        child: Row(
                          children: [
                            Icon(
                              Icons.location_on_outlined,
                              color: ColorManager.primary,
                              size: 28,
                            ),
                            SizedBox(width: 4.w),
                            Flexible(
                              child: Text(
                                controller.userLocation.value,
                                style: FontManager.h2_18_700(
                                    color: Theme.of(context)
                                        .textTheme
                                        .bodyMedium!
                                        .color),
                                overflow: TextOverflow.ellipsis,
                              ),
                            ),
                          ],
                        ),
                      )),
                  Obx(() => Row(
                        mainAxisSize: MainAxisSize.min,
                        children: [
                          if (controller.isLoggedIn.value)
                            TextButton(
                              onPressed: () {
                                if (controller.isLoggedIn.value) {
                                  Get.toNamed(Routes.PROFILE);
                                } else {
                                  Get.toNamed(Routes.LOGIN)?.then(
                                      (_) => controller.refreshUserData());
                                }
                              },
                              style: TextButton.styleFrom(
                                padding: EdgeInsets.symmetric(horizontal: 8.w),
                              ),
                              child: Text(
                                controller.isLoggedIn.value
                                    ? "أهلاً، ${controller.userName.value}"
                                    : "تسجيل دخول",
                                style: FontManager.h1_24_700(),
                              ),
                            ),
                          Padding(
                            padding: EdgeInsets.symmetric(horizontal: 4.w),
                            child: InkWell(
                              onTap: () {
                                if (!controller.isLoggedIn.value) {
                                  Get.toNamed(Routes.LOGIN)?.then(
                                      (_) => controller.refreshUserData());
                                } else if (controller.hasStore.value) {
                                  Get.toNamed(Routes.VENDOR_DASHBOARD);
                                } else if (controller.isProvider.value) {
                                  Get.toNamed(Routes.PROVIDER_DASHBOARD);
                                } else {
                                  Get.find<MainController>()
                                      .tabController
                                      .index = 5;
                                }
                              },
                              child: Stack(
                                alignment: Alignment.topRight,
                                children: [
                                  Icon(
                                    controller.hasStore.value
                                        ? Icons.storefront
                                        : (controller.isProvider.value
                                            ? Icons.engineering
                                            : Icons.person_outline),
                                    color: ColorManager.primary,
                                    size: 34,
                                  ),
                                  if (controller.hasStore.value ||
                                      controller.isProvider.value)
                                    Container(
                                      padding: const EdgeInsets.all(2),
                                      decoration: BoxDecoration(
                                        color: ColorManager.error,
                                        shape: BoxShape.circle,
                                        border: Border.all(
                                            color: Colors.white, width: 1),
                                      ),
                                      constraints: const BoxConstraints(
                                        minWidth: 12,
                                        minHeight: 12,
                                      ),
                                      child: const Text(
                                        '1',
                                        style: TextStyle(
                                          color: Colors.white,
                                          fontSize: 8,
                                          fontWeight: FontWeight.bold,
                                        ),
                                        textAlign: TextAlign.center,
                                      ),
                                    ),
                                ],
                              ),
                            ),
                          ),
                          Padding(
                            padding: EdgeInsets.only(right: 8.w),
                            child: InkWell(
                              onTap: () => Get.toNamed(Routes.NOTIFICATIONS),
                              child: Icon(
                                Icons.add_alert_outlined,
                                color: ColorManager.primary,
                                size: 28,
                              ),
                            ),
                          ),
                        ],
                      )),
                ],
              ),
            ),
            Padding(
                padding: EdgeInsets.all(20.w),
                child: Container(
                    decoration: BoxDecoration(
                      color: Theme.of(context).cardColor,
                      borderRadius: BorderRadius.circular(22),
                      border: Border.all(color: ColorManager.primary),
                      boxShadow: [
                        BoxShadow(
                          color: Colors.black.withOpacity(0.03),
                          blurRadius: 6,
                          offset: const Offset(0, 2),
                        )
                      ],
                    ),
                    child: Textfield(
                      color: Theme.of(context).cardColor,
                      textAlign: TextAlign.right,
                      readOnly: true,
                      onTap: () => Get.toNamed(Routes.SEARCH),
                      titl: 'أبحث',
                      styletitl: FontManager.h3_12_400(
                          color: Theme.of(context).textTheme.bodyMedium!.color),
                      prefixIcon: Icon(
                        Icons.search_rounded,
                        color: ColorManager.primary[300],
                      ),
                      enabled_Border: OutlineInputBorder(
                        borderRadius: BorderRadius.circular(22.r),
                        borderSide: BorderSide(
                            color: Theme.of(context)
                                .dividerColor
                                .withOpacity(0.1)),
                      ),
                      disabled_Border: OutlineInputBorder(
                        borderRadius: BorderRadius.circular(22),
                        borderSide: BorderSide(
                            color: Theme.of(context)
                                .dividerColor
                                .withOpacity(0.1)),
                      ),
                      focused_Border: OutlineInputBorder(
                        borderRadius: BorderRadius.circular(22),
                        borderSide:
                            BorderSide(color: Theme.of(context).primaryColor),
                      ),
                      focused_ErrorBorder: OutlineInputBorder(
                        borderRadius: BorderRadius.circular(22),
                        borderSide: BorderSide(
                            color: Theme.of(context).colorScheme.error),
                      ),
                    )
                    // TextFormField(
                    //   textAlign: TextAlign.right,
                    //   decoration: InputDecoration(
                    //     hintText: 'أبحث',
                    //     hintStyle: FontManager.h3_12_400(
                    //       color: ColorManager.bunker
                    //     ),
                    //     prefixIcon: Icon(
                    //         Icons.search_rounded,
                    //       color:ColorManager.primary[300],
                    //     ),
                    //     enabledBorder: OutlineInputBorder(
                    //       borderRadius: BorderRadius.circular(22),
                    //       borderSide: BorderSide(
                    //         color: ColorManager.background
                    //       ),
                    //     ),
                    //     disabledBorder: OutlineInputBorder(
                    //       borderRadius: BorderRadius.circular(22),
                    //       borderSide: BorderSide(
                    //         color: ColorManager.background
                    //       ),
                    //     ),
                    //     focusedBorder: OutlineInputBorder(
                    //       borderRadius: BorderRadius.circular(22),
                    //       borderSide: BorderSide(
                    //           color: ColorManager.background
                    //       ),
                    //     ),
                    //     focusedErrorBorder: OutlineInputBorder(
                    //       borderRadius: BorderRadius.circular(22),
                    //       borderSide: BorderSide(
                    //           color: ColorManager.background
                    //       ),
                    //     ),
                    //   ),
                    // ),
                    )), // البحث
            Padding(
              padding: EdgeInsets.all(20.w),
              child: Container(
                width: double.infinity,
                height: 200.h,
                decoration: BoxDecoration(
                  border: Border.all(color: ColorManager.primary),
                  gradient: LinearGradient(
                    begin: Alignment.topLeft,
                    end: Alignment.bottomRight,
                    colors: [
                      ColorManager.primary,
                      ColorManager.primary.shade300,
                    ],
                  ),
                  borderRadius: BorderRadius.circular(24.r),
                  boxShadow: [
                    BoxShadow(
                      color: ColorManager.primary.withOpacity(0.3),
                      blurRadius: 12,
                      offset: const Offset(0, 6),
                    )
                  ],
                ),
                child: PageView.builder(
                  controller: controller.pageController,
                  itemCount: controller.homePage.length,
                  onPageChanged: controller.updateIndex,
                  itemBuilder: (context, index) {
                    final item = controller.homePage[index];
                    return AnimatedBuilder(
                      animation: controller.pageController,
                      builder: (context, child) {
                        double value = 0;
                        if (controller.pageController.hasClients) {
                          try {
                            // Only attempt to calculate if there's exactly one client
                            // to avoid the "multiple clients" error
                            if (controller.pageController.positions.length ==
                                    1 &&
                                controller
                                    .pageController.position.haveDimensions) {
                              value = controller.pageController.page! - index;
                              value = (value * 50).clamp(-50, 50);
                            }
                          } catch (e) {
                            // Fallback to 0 if something goes wrong
                            value = 0;
                          }
                        }
                        return Transform.translate(
                          offset: Offset(value, 0),
                          child: child,
                        );
                      },
                      child: Stack(
                        children: [
                          Positioned(
                            bottom: 20,
                            left: 70,
                            child: Image.asset(
                              item.image,
                              width: 180.w,
                              height: 180.w,
                              fit: BoxFit.cover,
                            ),
                          ),
                          Positioned(
                            bottom: 60.w,
                            right: 0.w,
                            child: Text(item.title),
                          ),
                          Positioned(
                            bottom: 30.w,
                            right: 0.w,
                            child: Text(item.description),
                          ),
                          Positioned(
                            bottom: 10,
                            left: 130,
                            child: Obx(
                              () => Row(
                                mainAxisAlignment: MainAxisAlignment.center,
                                children: List.generate(
                                    controller.homePage.length, (i) {
                                  return AnimatedContainer(
                                    duration: const Duration(milliseconds: 300),
                                    margin:
                                        EdgeInsets.symmetric(horizontal: 4.w),
                                    height: 10.h,
                                    width: controller.homeIndex.value == i
                                        ? 10.w
                                        : 10.w,
                                    decoration: BoxDecoration(
                                      color: controller.homeIndex.value == i
                                          ? controller.homePage[i].dotsColor
                                          : Theme.of(context)
                                              .dividerColor
                                              .withOpacity(0.2),
                                      borderRadius: BorderRadius.circular(20.r),
                                    ),
                                  );
                                }),
                              ),
                            ),
                          )
                        ],
                      ),
                    );
                  },
                ),
              ),
            ),
            Padding(
              padding: EdgeInsets.symmetric(horizontal: 20.w),
              child: Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Text(
                    "أقسام الخدمات",
                    style: FontManager.h1_24_700(
                        color: Theme.of(context).textTheme.bodyMedium!.color),
                  ),
                  TextButton(
                    onPressed: () => Get.toNamed(Routes.SERVICES, arguments: {
                      'title': 'أقسام الخدمات',
                      'icon': 'Icons.home'
                    }),
                    child: Text(
                      "عرض الكل",
                      style: FontManager.h2_16_400(
                        color: ColorManager.primary[300],
                      ),
                    ),
                  )
                ],
              ),
            ), //أقسام الخدمات
            SizedBox(
              height: 10.h,
            ),
            Padding(
              padding: EdgeInsets.symmetric(horizontal: 10.w),
              child: SizedBox(child: Obx(() {
                // Safe retrieve of ServicesController
                late ServicesController servicesController;
                try {
                  servicesController = Get.find<ServicesController>();
                } catch (e) {
                  servicesController = Get.put(ServicesController());
                }
                return GridView.builder(
                    shrinkWrap: true,
                    physics: const NeverScrollableScrollPhysics(),
                    gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
                      crossAxisCount: 2,
                      mainAxisExtent: 60,
                      crossAxisSpacing: 10,
                      mainAxisSpacing: 10,
                    ),
                    itemCount: servicesController.servicecategoryL.length,
                    itemBuilder: (context, index) {
                      final it = servicesController.servicecategoryL[index];
                      return InkWell(
                          onTap: () {
                            Get.toNamed(Routes.SERVICE_PROVIDERS,
                                arguments: {'categoryId': it.id});
                          },
                          child: Container(
                            padding: EdgeInsets.symmetric(horizontal: 18.w),
                            decoration: BoxDecoration(
                              color: Theme.of(context).cardColor,
                              borderRadius: BorderRadius.circular(24.r),
                              border: Border.all(
                                  color: ColorManager.primary, width: 1),
                              boxShadow: [
                                BoxShadow(
                                  color: Colors.black.withOpacity(0.04),
                                  blurRadius: 10,
                                  offset: const Offset(0, 4),
                                )
                              ],
                            ),
                            child: Row(
                              mainAxisAlignment: MainAxisAlignment.start,
                              children: [
                                Icon(
                                  IconManager.getIcon(it.c_icon),
                                  color: ColorManager.primary,
                                  size: 28.w,
                                ),
                                SizedBox(
                                  width: 10.w,
                                ),
                                Center(
                                  child: Text(
                                    it.c_title,
                                    style: FontManager.h2_18_700(
                                      color: Theme.of(context)
                                          .textTheme
                                          .bodyMedium!
                                          .color,
                                    ),
                                  ),
                                ),
                              ],
                            ),
                          ));
                    });
              })),
            ), //GridView.builder أقسام الخدمات
            SizedBox(
              height: 20.h,
            ),
            Padding(
              padding: EdgeInsets.symmetric(horizontal: 20.w),
              child: Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Text(
                    "القطع الأكثر طلبًا",
                    style: FontManager.h1_24_700(
                        color: Theme.of(context).textTheme.bodyMedium!.color),
                  ),
                  TextButton(
                    onPressed: () => Get.toNamed(Routes.PIECES, arguments: {
                      'title': 'قطع الغيار',
                      'icon': 'Icons.construction'
                    }),
                    child: Text(
                      "عرض الكل",
                      style: FontManager.h2_16_400(
                        color: ColorManager.primary[300],
                      ),
                    ),
                  ),
                ],
              ),
            ), //الأكثر طلبًا
            SizedBox(
              height: 10.h,
            ),
            Padding(
              padding: EdgeInsets.symmetric(horizontal: 10.w),
              child: Obx(() {
                final allServices =
                    controller.services; // جميع الخدمات من كل الفئات
                return SizedBox(
                  height: 250.h,
                  child: ListView.builder(
                    scrollDirection: Axis.horizontal,
                    itemCount: allServices.length,
                    itemBuilder: (context, index) {
                      final it = allServices[index];
                      final categoryName = controller.categories
                          .firstWhere((c) => c.id == it.categoryId,
                              orElse: () => CategoryItem(
                                  id: 0, title: 'غير محدد', icon: ''))
                          .title;
                      return InkWell(
                        onTap: () => Get.to(() => Details(item: it)),
                        child: Padding(
                          padding: EdgeInsets.only(right: 15.w),
                          child: Container(
                            width: 220.w,
                            // padding: EdgeInsets.all(12.w),
                            decoration: BoxDecoration(
                              color: Theme.of(context).cardColor,
                              borderRadius: BorderRadius.circular(24.r),
                              border: Border.all(color: ColorManager.primary),
                              boxShadow: [
                                BoxShadow(
                                  color: Colors.black.withOpacity(0.04),
                                  blurRadius: 12,
                                  offset: const Offset(0, 4),
                                )
                              ],
                            ),
                            child: Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                Container(
                                  height: 160.h,
                                  decoration: BoxDecoration(
                                    borderRadius: BorderRadius.only(
                                        topLeft: Radius.circular(20),
                                        topRight: Radius.circular(20)),
                                    image: DecorationImage(
                                      image: AssetImage(it.image),
                                      fit: BoxFit.cover,
                                    ),
                                  ),
                                ),
                                SizedBox(height: 10.h),
                                Text(
                                  it.title,
                                  textAlign: TextAlign.center,
                                  style: FontManager.h2_18_700(
                                    color: Theme.of(context)
                                        .textTheme
                                        .bodyMedium!
                                        .color,
                                  ),
                                ),
                                Text(
                                  categoryName,
                                  style: TextStyle(
                                    fontSize: 14,
                                    color: Theme.of(context)
                                        .textTheme
                                        .bodySmall!
                                        .color,
                                  ),
                                ),
                              ],
                            ),
                          ),
                        ),
                      );
                    },
                  ),
                );
              }),
            ),

            SizedBox(
              height: 20.h,
            ),
            Padding(
              padding: EdgeInsets.symmetric(horizontal: 20.w),
              child: Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Text(
                    "فنيون مميزون",
                    style: FontManager.h1_24_700(
                        color: Theme.of(context).textTheme.bodyMedium!.color),
                  ),
                  TextButton(
                    onPressed: () => Get.toNamed(Routes.SERVICE_PROVIDERS,
                        arguments: {
                          'title': 'طلب صيانة',
                          'icon': 'Icons.construction'
                        }),
                    child: Text(
                      "عرض الكل",
                      style: FontManager.h2_16_400(
                        color: ColorManager.primary[300],
                      ),
                    ),
                  ),
                ],
              ),
            ), // فنيون مميزون
            SizedBox(
              height: 10.h,
            ),
            Padding(
              padding: EdgeInsets.symmetric(horizontal: 10.w),
              child: SizedBox(
                height: 220.h,
                child: Obx(() {
                  // Safe retrieve of ServicesController
                  late ServicesController servicesController;
                  try {
                    servicesController = Get.find<ServicesController>();
                  } catch (e) {
                    servicesController = Get.put(ServicesController());
                  }
                  return ListView.builder(
                    shrinkWrap: true,
                    scrollDirection: Axis.horizontal,
                    itemCount: servicesController.serviceproviderL.length,
                    itemExtent: 210,
                    itemBuilder: (context, index) {
                      final provider =
                          servicesController.serviceproviderL[index];
                      return Column(
                        children: [
                          InkWell(
                            onTap: () => Get.to(() => ProviderDetailsView(
                                  item: provider,
                                  serviceTitle: 'فني مميز',
                                  serviceIcon: 'Icons.person',
                                )),
                            child: Container(
                              width: 200,
                              height: 200,
                              padding: EdgeInsets.symmetric(
                                  horizontal: 18.w, vertical: 10.h),
                              decoration: BoxDecoration(
                                color: Theme.of(context).cardColor,
                                borderRadius: BorderRadius.circular(24.r),
                                border: Border.all(color: ColorManager.primary),
                                boxShadow: [
                                  BoxShadow(
                                    color: Colors.black.withOpacity(0.04),
                                    blurRadius: 10,
                                    offset: const Offset(0, 4),
                                  )
                                ],
                              ),
                              child: Column(
                                children: [
                                  SizedBox(
                                    height: 20,
                                  ),
                                  CircleAvatar(
                                    radius: 35.r,
                                    backgroundColor:
                                        ColorManager.primary.withOpacity(0.1),
                                    child: Text(
                                      provider.name.isNotEmpty
                                          ? provider.name.substring(0, 1)
                                          : '',
                                      style: FontManager.h1_24_700(
                                          color: ColorManager.primary),
                                    ),
                                  ),
                                  SizedBox(height: 12.h),
                                  // Provider Info
                                  Column(
                                    crossAxisAlignment:
                                        CrossAxisAlignment.center,
                                    mainAxisAlignment: MainAxisAlignment.center,
                                    children: [
                                      Text(
                                        provider.name,
                                        style: FontManager.h2_16_400(
                                          color: Theme.of(context)
                                              .textTheme
                                              .bodyMedium!
                                              .color,
                                          fontWeight: FontWeight.bold,
                                        ),
                                        maxLines: 1,
                                        overflow: TextOverflow.ellipsis,
                                      ),
                                      SizedBox(height: 4.h),
                                      Row(
                                        mainAxisAlignment:
                                            MainAxisAlignment.center,
                                        children: [
                                          Icon(Icons.star,
                                              color: Colors.amber, size: 16.w),
                                          SizedBox(width: 4.w),
                                          Text(
                                            provider.rating.toString(),
                                            style: FontManager.h3_12_400(
                                                color: Theme.of(context)
                                                    .textTheme
                                                    .bodySmall!
                                                    .color),
                                          ),
                                          SizedBox(width: 8.w),
                                          Text(
                                            '•',
                                            style: FontManager.h3_12_400(
                                                color: ColorManager
                                                    .grayShades[400]),
                                          ),
                                          SizedBox(width: 8.w),
                                          Text(
                                            '${provider.distance} كم',
                                            style: FontManager.h3_12_400(
                                                color: ColorManager
                                                    .grayShades[500]),
                                          ),
                                        ],
                                      ),
                                      SizedBox(height: 4.h),
                                      Text(
                                        provider.isAvailable
                                            ? 'متاح الآن'
                                            : 'مشغول',
                                        style: FontManager.h3_12_400(
                                          color: provider.isAvailable
                                              ? Colors.green
                                              : Colors.orange,
                                        ),
                                      ),
                                    ],
                                  ),
                                ],
                              ),
                            ),
                          ),
                          SizedBox(width: 15.w),
                        ],
                      );
                    },
                  );
                }),
              ),
            ), //ListView.builder فنيون مميزون
          ],
        ),
      ))),
    );
  }
}
