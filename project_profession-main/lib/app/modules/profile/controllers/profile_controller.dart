import 'package:get/get.dart';
import 'package:get_storage/get_storage.dart';

import '../../../routes/app_pages.dart';

class ProfileController extends GetxController {
  final box = GetStorage();

  RxBool hasStore = false.obs;
  RxBool isProvider = false.obs;
  RxBool isLoggedIn = false.obs;
  RxBool isAccount = false.obs;
  RxString userName = ''.obs;
  RxString userEmail = ''.obs;
  RxString userImage = ''.obs;

  @override
  void onInit() {
    super.onInit();
    refreshUserData();
    // Listen for changes in storage to update UI immediately
    box.listenKey('isLoggedIn', (value) => refreshUserData());
    box.listenKey('userName', (value) => refreshUserData());
    box.listenKey('userEmail', (value) => refreshUserData());
    box.listenKey('hasStore', (value) => refreshUserData());
    box.listenKey('isProvider', (value) => refreshUserData());
    box.listenKey('userImage', (value) => refreshUserData());
  }

  void refreshUserData() {
    hasStore.value = box.read('hasStore') ?? false;
    isProvider.value = box.read('isProvider') ?? false;
    isLoggedIn.value = box.read('isLoggedIn') ?? false;
    userName.value = box.read('userName') ?? 'زائر';
    userEmail.value = box.read('userEmail') ?? '';
    userImage.value = box.read('userImage') ?? '';
    
    // Check if user has account data (name is not default 'زائر' and not empty)
    isAccount.value = userName.value != 'زائر' && userName.value.isNotEmpty;
  }

  void createStore() {
    hasStore.value = true;
    isProvider.value = false;

    box.write('hasStore', true);
    box.write('isProvider', false);
    box.write('userType', 'vendor');
  }

  void registerProvider() {
    isProvider.value = true;
    hasStore.value = false;

    box.write('isProvider', true);
    box.write('hasStore', false);
    box.write('userType', 'provider');
  }

  /// Clears user type data on logout
  void clearUserType() {
    hasStore.value = false;
    isProvider.value = false;
    isLoggedIn.value = false;
    userName.value = 'زائر';
    userEmail.value = 'guest@example.com';
    
    box.remove('hasStore');
    box.remove('isProvider');
    box.remove('userType');
    box.remove('isLoggedIn');
    box.remove('userEmail');
    box.remove('userName');
    box.remove('userPhone');
    box.remove('userLocation');
    box.remove('userImage');
    userImage.value = '';
  }

  void exitStore() {
    hasStore.value = false;
    box.remove('hasStore');
    box.write('userType', 'customer');
    Get.offAllNamed(Routes.MAIN);
  }

  void exitProvider() {
    isProvider.value = false;
    box.remove('isProvider');
    box.write('userType', 'customer');
    Get.offAllNamed(Routes.MAIN);
  }

  void logout() {
    clearUserType();
    Get.offAllNamed(Routes.MAIN);
  }
}
