import 'package:get/get.dart';
import 'package:project_profession/app/config/api_pieces.dart';
import 'package:project_profession/app/modules/pieces/models/category_item.dart';
import 'package:project_profession/app/modules/pieces/models/pieces_item.dart';

class PiecesController extends GetxController {
  RxList<CategoryItem> categories = <CategoryItem>[].obs;
  RxList<PiecesItem> services = <PiecesItem>[].obs;


  /// قائمة ديناميكية بعد الفرز أو البحث
  RxList<PiecesItem> filteredServices = <PiecesItem>[].obs;

  final serviceTitle = 'الأصناف'.obs;
  final serviceIcon = ''.obs;

  /// التحكم بفتح المواصفات
  RxBool isDescriptionOpen = true.obs;
  RxBool isSpecsOpen = false.obs;

  /// حالة الفرز
  RxBool isPriceAscending = true.obs;
  RxBool isRatingAscending = true.obs;

  ApiPieces api = ApiPieces();

  @override
  void onInit() {
    super.onInit();

    if (Get.arguments != null && Get.arguments is Map) {
      if (Get.arguments['title'] != null) {
        serviceTitle.value = Get.arguments['title'];
      }
      if (Get.arguments['icon'] != null) {
        serviceIcon.value = Get.arguments['icon'];
      }
    }

    loadData();
  }

  /// تحميل البيانات من الـ API
  void loadData() async {
    await api.getApi(sc: (cats, servs) {
      categories.value = cats;
      services.value = servs;

      /// عند التحميل، نملأ القائمة المفلترة بالأصلية
      filteredServices.assignAll(servs);
    });
  }

  /// تبديل فتح/غلق المواصفات
  void toggleDescription() => isDescriptionOpen.value = !isDescriptionOpen.value;
  void toggleSpecs() => isSpecsOpen.value = !isSpecsOpen.value;

  /// الحصول على الخدمات حسب التصنيف
  List<PiecesItem> getServicesByCategory(int categoryId) {
    return services.where((s) => s.categoryId == categoryId).toList();
  }

  /// تعيين القائمة الأولية عند فتح الصفحة
  void setInitialServices(List<PiecesItem> servs) {
    filteredServices.assignAll(servs);
  }

  /// فرز حسب السعر
  void sortByPrice() {
    isPriceAscending.value = !isPriceAscending.value;
    filteredServices.sort((a, b) {
      final priceA = double.tryParse(a.price) ?? 0;
      final priceB = double.tryParse(b.price) ?? 0;
      return isPriceAscending.value ? priceA.compareTo(priceB) : priceB.compareTo(priceA);
    });
  }

  /// فرز حسب التقييم
  void sortByRating() {
    isRatingAscending.value = !isRatingAscending.value;
    filteredServices.sort((a, b) {
      return isRatingAscending.value 
        ? a.storeRating.compareTo(b.storeRating) 
        : b.storeRating.compareTo(a.storeRating);
    });
  }

  /// البحث داخل العناوين
  void search(String query) {
    if (query.isEmpty) {
      filteredServices.assignAll(services);
    } else {
      filteredServices.assignAll(
        services.where((s) => s.title.toLowerCase().contains(query.toLowerCase())).toList(),
      );
    }
  }

  /// فرز حسب التصنيف (يمكن التوسع لاحقًا)
  void filterByCategory(int categoryId) {
    filteredServices.assignAll(
      services.where((s) => s.categoryId == categoryId).toList(),
    );
  }

  /// الحصول على المتاجر الفريدة
  List<Map<String, dynamic>> getUniqueStores() {
    final Map<String, Map<String, dynamic>> storesMap = {};
    for (var service in services) {
      if (!storesMap.containsKey(service.storeName)) {
        storesMap[service.storeName] = {
          'name': service.storeName,
          'icon': service.storeIcon,
          'rating': service.storeRating,
        };
      }
    }
    return storesMap.values.toList();
  }

  /// فرز حسب المتجر
  void filterByStore(String storeName) {
    filteredServices.assignAll(
      services.where((s) => s.storeName == storeName).toList(),
    );
  }
}
