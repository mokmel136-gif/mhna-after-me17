import 'package:flutter/material.dart';

import 'package:get/get.dart';
import 'package:persistent_bottom_nav_bar/persistent_bottom_nav_bar.dart';


import '../../chat_ai/controllers/chat_ai_controller.dart';
import '../controllers/main_controller.dart';

class MainView extends GetView<MainController> {
  const MainView({super.key});
  @override
  Widget build(BuildContext context) {
    Get.put(ChatAiController());
    return  Directionality(
      textDirection: TextDirection.rtl,
      child: PersistentTabView(
        context,
        controller: controller.tabController,
        screens: controller.pages,
        items: controller.navBarsItems(),
        backgroundColor: Theme.of(context).cardColor,
        decoration: NavBarDecoration(
          colorBehindNavBar: Theme.of(context).cardColor,
        ),
        // navBarStyle: NavBarStyle.style1,
      ),
    );

  }
}
// import 'package:flutter/material.dart';
//
// import 'package:get/get.dart';
// import 'package:persistent_bottom_nav_bar/persistent_bottom_nav_bar.dart';
//
//
// import '../../../core/resources/color_manager.dart';
// import '../controllers/main_controller.dart';
//
// class MainView extends GetView<MainController> {
//   const MainView({super.key});
//   @override
//   Widget build(BuildContext context) {
//     return Directionality(
//       textDirection: TextDirection.rtl,
//       child: Scaffold(
//         body: Obx(() => AnimatedSwitcher(
//           duration: const Duration(milliseconds: 300),
//           transitionBuilder: (Widget child, Animation<double> animation) {
//             return FadeTransition(opacity: animation, child: child);
//           },
//           child: _getScreen(controller.tabIndex.value),
//         )),
//         bottomNavigationBar: _buildBottomNavigationBar(context),
//       ),
//     );
//   }
//
//   Widget _getScreen(int index) {
//     return KeyedSubtree(
//       key: ValueKey(index),
//       child: controller.pages[index],
//     );
//   }
//
//   Widget _buildBottomNavigationBar(BuildContext context) {
//     return Obx(() => BottomNavigationBar(
//       type: BottomNavigationBarType.fixed,
//       currentIndex: controller.tabIndex.value,
//       onTap: controller.changeTab,
//       selectedItemColor: ColorManager.primary,
//       unselectedItemColor: Colors.grey,
//       showSelectedLabels: true,
//       showUnselectedLabels: true,
//       items: const [
//         BottomNavigationBarItem(
//           icon: Icon(Icons.home_rounded),
//           label: "الرئيسية",
//         ),
//         BottomNavigationBarItem(
//           icon: Icon(Icons.dashboard_rounded),
//           label: "قطع الغيار",
//         ),
//         BottomNavigationBarItem(
//           icon: Icon(Icons.dashboard_rounded),
//           label: "خدمات",
//         ),
//         BottomNavigationBarItem(
//           icon: Icon(Icons.assignment_rounded),
//           label: "طلباتي",
//         ),
//         BottomNavigationBarItem(
//           icon: Icon(Icons.person_rounded),
//           label: "حسابي",
//         ),
//       ],
//     ));
//   }
// }
//     ));
//   }
// }
//   }
// }
