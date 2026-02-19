import 'dart:async';
import 'package:flutter/widgets.dart';
import 'package:get/get.dart';
import 'package:get_storage/get_storage.dart';
import 'package:project_profession/app/modules/home/models/home_item.dart';

import '../../../config/api_pieces.dart';
import '../../../core/resources/assets_manager.dart';
import '../../../core/resources/color_manager.dart';
import '../../pieces/models/category_item.dart';
import '../../pieces/models/pieces_item.dart';

class HomeController extends GetxController {
  final box = GetStorage();
  final isLoggedIn = false.obs;
  final userName = ''.obs;
  final userLocation = ''.obs;
  final userType = ''.obs;
  final hasStore = false.obs;
  final isProvider = false.obs;
  
  final homeIndex = 0.obs;
  RxList<CategoryItem> categories = <CategoryItem>[].obs;
  RxList<PiecesItem> services = <PiecesItem>[].obs;

  RxList<PiecesItem> filteredServices = <PiecesItem>[].obs;

  ApiPieces api = ApiPieces();

  late PageController pageController;
  Timer? _timer;

  @override
  void onInit() {
    super.onInit();
    pageController = PageController();
    refreshUserData();
    // Listen for changes in storage to update UI immediately (e.g. after login/logout)
    box.listenKey('isLoggedIn', (value) => refreshUserData());
    box.listenKey('userName', (value) => refreshUserData());
    box.listenKey('userLocation', (value) => refreshUserData());
    box.listenKey('userType', (value) => refreshUserData());
    box.listenKey('hasStore', (value) => refreshUserData());
    box.listenKey('isProvider', (value) => refreshUserData());
    loadData();
    _startAutoScroll();
  }

  void _startAutoScroll() {
    _timer?.cancel();
    _timer = Timer.periodic(const Duration(seconds: 3), (timer) {
      if (homePage.isNotEmpty && pageController.hasClients) {
        int nextIndex = (homeIndex.value + 1) % homePage.length;
        pageController.animateToPage(
          nextIndex,
          duration: const Duration(milliseconds: 500),
          curve: Curves.easeInOut,
        );
      }
    });
  }

  void refreshUserData() {
    isLoggedIn.value = box.read('isLoggedIn') ?? false;
    userName.value = box.read('userName') ?? '';
    userLocation.value = box.read('userLocation') ?? 'حدد موقعك';
    userType.value = box.read('userType') ?? 'customer';
    hasStore.value = box.read('hasStore') ?? false;
    isProvider.value = box.read('isProvider') ?? false;
  }

  void loadData() async {
    await api.getApi(sc: (cats, servs) {
      categories.value = cats;
      services.value = servs;

      filteredServices.assignAll(servs);
    });
  }

  void setInitialServices(List<PiecesItem> servs) {
    filteredServices.assignAll(servs);
  }

  final List<HomeItem> homePage = [
    HomeItem(
      image: IconsAssets.logoIcon1,
      title: "سباكة",
      description:
      "كل ما تحتاجه لصيانة منزلك، من أصغر مسمار الى أكبر قطعة، متاح بسهولة وبجودة عالية، تسوق واستمتع بمنزل متكامل",
      color: ColorManager.blue,
      dotsColor: ColorManager.blue,
      backgroundColor: ColorManager.blue,
      icon: 'Icons.construction',
    ),
    HomeItem(
      image: IconsAssets.logoIcon2,
      title: "كهربائة",
      description:
      "كل ما تحتاجه لصيانة منزلك، من أصغر مسمار الى أكبر قطعة، متاح بسهولة وبجودة عالية، تسوق واستمتع بمنزل متكامل",
      color: ColorManager.blue,
      dotsColor: ColorManager.blue,
      backgroundColor: ColorManager.blue,
      icon: 'Icons.electrical_services_outlined',
    ),
    HomeItem(
      image: IconsAssets.logoIcon3,
      title: "أجهزة",
      description:
      "كل ما تحتاجه لصيانة منزلك، من أصغر مسمار الى أكبر قطعة، متاح بسهولة وبجودة عالية، تسوق واستمتع بمنزل متكامل",
      color: ColorManager.blue,
      dotsColor: ColorManager.blue,
      backgroundColor: ColorManager.blue,
      icon: 'Icons.devices_other',
    ),
    HomeItem(
      image: IconsAssets.logoIcon3,
      title: "تكييف",
      description:
      "كل ما تحتاجه لصيانة منزلك، من أصغر مسمار الى أكبر قطعة، متاح بسهولة وبجودة عالية، تسوق واستمتع بمنزل متكامل",
      color: ColorManager.blue,
      dotsColor: ColorManager.blue,
      backgroundColor: ColorManager.blue,
      icon: 'Icons.ac_unit_outlined',
    ),
  ];


  void updateIndex(int index) {
    homeIndex.value = index;
    // Restart timer on manual interaction
    _startAutoScroll();
  }

  List<PiecesItem> getServicesByCategory(int categoryId) {
    return services.where((s) => s.categoryId == categoryId).toList();
  }

  @override
  void onClose() {
    _timer?.cancel();
    pageController.dispose();
    super.onClose();
  }
}
