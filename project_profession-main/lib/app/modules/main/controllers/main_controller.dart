import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:project_profession/app/core/resources/color_manager.dart';
import 'package:project_profession/app/modules/home/views/home_view.dart';
import 'package:project_profession/app/modules/orders/views/orders_view.dart';
import 'package:project_profession/app/modules/profile/views/profile_view.dart';
import 'package:persistent_bottom_nav_bar/persistent_bottom_nav_bar.dart';

import '../../chat_ai/views/chat_ai_view.dart';
import '../../pieces/views/pieces_view.dart';
import '../../services/views/services_view.dart';

class MainController extends GetxController {
  late PersistentTabController tabController;

  @override
  void onInit() {
    tabController = PersistentTabController(initialIndex: 0);
    super.onInit();
  }

  List<Widget> get pages => [
        HomeView(),
        PiecesView(),
        ServicesView(),
        ChatAiView(),
        // CartView(),
        OrdersView(),
        ProfileView(),
      ];

  List<PersistentBottomNavBarItem> navBarsItems() {
    return [
      PersistentBottomNavBarItem(
        icon: const Icon(Icons.home_rounded),
        title: ("الرئيسية"),
        activeColorPrimary: ColorManager.primary,
        inactiveColorPrimary: ColorManager.grayShades[400]!,
      ),
      PersistentBottomNavBarItem(
        icon: const Icon(Icons.dashboard_rounded),
        title: ("قطع الغيار"),
        activeColorPrimary: ColorManager.primary,
        inactiveColorPrimary: ColorManager.grayShades[400]!,
      ),
      PersistentBottomNavBarItem(
        icon: const Icon(Icons.dashboard_rounded),
        title: ("خدمات"),
        activeColorPrimary: ColorManager.primary,
        inactiveColorPrimary: ColorManager.grayShades[400]!,
      ),
      PersistentBottomNavBarItem(
        icon: const Icon(Icons.auto_awesome),
        title: ("المساعد"),
        activeColorPrimary: ColorManager.primary,
        inactiveColorPrimary: ColorManager.grayShades[400]!,
      ),
      // PersistentBottomNavBarItem(
      //   icon: const Icon(Icons.shopping_cart),
      //   title: ("سلة"),
      //   activeColorPrimary: ColorManager.primary,
      //   inactiveColorPrimary: ColorManager.grayShades[400]!,
      // ),
      PersistentBottomNavBarItem(
        icon: const Icon(Icons.assignment_rounded),
        title: ("طلباتي"),
        activeColorPrimary: ColorManager.primary,
        inactiveColorPrimary: ColorManager.grayShades[400]!,
      ),
      PersistentBottomNavBarItem(
        icon: const Icon(Icons.person_rounded),
        title: ("حسابي"),
        activeColorPrimary: ColorManager.primary,
        inactiveColorPrimary: ColorManager.grayShades[400]!,
      ),
    ];
  }
}
// import 'package:flutter/material.dart';
// import 'package:get/get.dart';
// import 'package:project_profession/app/core/resources/color_manager.dart';
// import 'package:project_profession/app/modules/home/views/home_view.dart';
// import 'package:project_profession/app/modules/orders/views/orders_view.dart';
// import 'package:project_profession/app/modules/profile/views/profile_view.dart';
// import 'package:persistent_bottom_nav_bar/persistent_bottom_nav_bar.dart';
//
// import '../../pieces/views/pieces_view.dart';
// import '../../services/views/services_view.dart';
//
// class MainController extends GetxController {
//   late PersistentTabController tabController;
//   final tabIndex = 0.obs;
//
//   @override
//   void onInit() {
//     tabController = PersistentTabController(initialIndex: 0);
//     super.onInit();
//   }
//
//   void changeTab(int index) {
//     tabIndex.value = index;
//     tabController.index = index;
//   }
//
//   List<Widget> get pages => [
//     const HomeView(),
//     PiecesView(),
//     ServicesView(),
//     const OrdersView(),
//     const ProfileView(),
//   ];
//
//   List<PersistentBottomNavBarItem> navBarsItems() {
//     return [
//       PersistentBottomNavBarItem(
//         icon: const Icon(Icons.home_rounded),
//         title: ("الرئيسية"),
//         activeColorPrimary: ColorManager.primary,
//         inactiveColorPrimary: ColorManager.grayShades[400]!,
//       ),
//       PersistentBottomNavBarItem(
//         icon: const Icon(Icons.dashboard_rounded),
//         title: ("قطع الغيار"),
//         activeColorPrimary: ColorManager.primary,
//         inactiveColorPrimary: ColorManager.grayShades[400]!,
//       ),
//       PersistentBottomNavBarItem(
//         icon: const Icon(Icons.dashboard_rounded),
//         title: ("خدمات"),
//         activeColorPrimary: ColorManager.primary,
//         inactiveColorPrimary: ColorManager.grayShades[400]!,
//       ),
//       PersistentBottomNavBarItem(
//         icon: const Icon(Icons.assignment_rounded),
//         title: ("طلباتي"),
//         activeColorPrimary: ColorManager.primary,
//         inactiveColorPrimary: ColorManager.grayShades[400]!,
//       ),
//       PersistentBottomNavBarItem(
//         icon: const Icon(Icons.person_rounded),
//         title: ("حسابي"),
//         activeColorPrimary: ColorManager.primary,
//         inactiveColorPrimary: ColorManager.grayShades[400]!,
//       ),
//     ];
//   }
// }
