import 'package:flutter/material.dart';
import 'package:get/get.dart' hide FormData, MultipartFile;
import 'package:get_storage/get_storage.dart';
import 'package:dio/dio.dart';
import 'package:http_parser/http_parser.dart';
import '../../config/api.dart';
import '../../config/string_endpoint.dart';

// ─── Data Models ───
class Product {
  final String id;
  final String name;
  final List<String> images;
  final String price;
  final String status;
  final bool isLowStock;
  final bool isPublished;
  final String? category;
  final String? quantity;
  final String? description;
  final String? additionalSpecs;

  Product({
    required this.id,
    required this.name,
    List<String>? images,
    required this.price,
    required this.status,
    this.isLowStock = false,
    this.isPublished = true,
    this.category,
    this.quantity,
    this.description,
    this.additionalSpecs,
  }) : images = images ?? [];

  String get imageUrl => images.isNotEmpty ? images.first : '';

  int get quantityInt => int.tryParse(quantity ?? '0') ?? 0;

  String get effectiveStatus {
    if (quantityInt == 0) return 'نفذت الكمية';
    if (quantityInt <= 5) return 'قريب من النفاذ';
    return 'متوفر';
  }

  Color get statusColor {
    if (quantityInt == 0) return Colors.red;
    if (quantityInt <= 5) return Colors.orange;
    return Colors.green;
  }

  factory Product.fromJson(Map<String, dynamic> json) {
    // Parse images: Backend returns array of objects {id, url, is_primary}
    List<String> imgUrls = [];
    if (json['images'] != null) {
      for (var img in json['images']) {
        if (img is Map && img['url'] != null) {
          imgUrls.add(img['url'].toString());
        } else if (img is String) {
          imgUrls.add(img);
        }
      }
    }

    return Product(
      id: json['id'].toString(),
      name: json['product_name'] ?? '',
      images: imgUrls,
      price: '${json['price'] ?? 0} ر.ي',
      status: (json['stock_quantity'] ?? 0) > 0 ? 'متوفر' : 'نفذت الكمية',
      quantity: json['stock_quantity']?.toString() ?? '0',
      description: json['description'],
      // additionalSpecs: json['additional_specs'], // Add to backend later if needed
      category: json['category'], // Add to backend response if needed
      isPublished: true, // Default from backend
    );
  }

  Product copyWith({
    String? id,
    String? name,
    List<String>? images,
    String? price,
    String? status,
    bool? isLowStock,
    bool? isPublished,
    String? category,
    String? quantity,
    String? description,
    String? additionalSpecs,
  }) {
    return Product(
      id: id ?? this.id,
      name: name ?? this.name,
      images: images ?? this.images,
      price: price ?? this.price,
      status: status ?? this.status,
      isLowStock: isLowStock ?? this.isLowStock,
      isPublished: isPublished ?? this.isPublished,
      category: category ?? this.category,
      quantity: quantity ?? this.quantity,
      description: description ?? this.description,
      additionalSpecs: additionalSpecs ?? this.additionalSpecs,
    );
  }
}

class VendorService extends GetxService {
  final Api _api = Api();

  final products = <Product>[].obs;
  final isLoadingProducts = false.obs;

  // Store Data (Centralized)
  final storeName = ''.obs;
  final storeLogo = ''.obs;
  final storeDescription = ''.obs;
  final storeEmail = ''.obs;
  final storePhone = ''.obs;
  final storeLocation = ''.obs;
  final storeBanner = ''.obs;
  final storeCommercialRegister = ''.obs;

  // Dashboard Stats
  final stats = <String, dynamic>{}.obs;

  @override
  void onInit() {
    super.onInit();
    refreshStoreData(); // Fetch from API
    fetchProducts();
    fetchStats();
  }

  // ─── Store Data Methods ───

  Future<void> refreshStoreData() async {
    try {
      // Debug: print token being used
      final box = GetStorage();
      final token = box.read('jwtToken');
      print(
          '🔑 Token for store request: ${token != null ? "${token.toString().substring(0, 20)}..." : "NULL!"}');

      final response = await _api.dio.get(EndPoint.VENDOR_STORE);

      if (response.statusCode == 200 && response.data['status'] == true) {
        final data = response.data['data'];
        storeName.value = data['shop_name'] ?? '';
        storeDescription.value = data['shop_description'] ?? '';
        storeLogo.value = data['shop_image'] ?? ''; // URL from backend
        storeCommercialRegister.value = data['commercial_register'] ?? '';

        // New fields
        final String email = data['email'] ?? '';
        final String phone = data['phone'] ?? '';
        final String location = data['location'] ?? '';

        storeEmail.value = email;
        storePhone.value = phone;
        storeLocation.value = location;

        // Update local storage cache
        box.write('storeName', storeName.value);
        box.write('storeDescription', storeDescription.value);
        box.write('storeEmail', email);
        box.write('storePhone', phone);
        box.write('storeLocation', location);
        box.write('storeImage', storeLogo.value);

        print('✅ Store data loaded: name="${storeName.value}"');
      }
    } catch (e) {
      print('❌ Error fetching store data: $e');
      // Don't show snackbar for 404 - store might not exist yet
    }
  }

  Future<bool> updateStoreData({
    required String name,
    required String email,
    required String phone,
    required String location,
    required String description,
    String? imagePath, // Local file path
  }) async {
    try {
      print(
          '📤 Sending store update: name="$name", email="$email", phone="$phone"');

      final formData = FormData.fromMap({
        'shop_name': name,
        'email': email,
        'phone': phone,
        'location': location,
        'shop_description': description,
      });

      if (imagePath != null && imagePath.isNotEmpty) {
        // Only add if it's a local file (doesn't start with http)
        if (!imagePath.startsWith('http')) {
          final fileName = imagePath.split('/').last;
          final extension = fileName.split('.').last.toLowerCase();

          formData.files.add(MapEntry(
            'shop_image',
            await MultipartFile.fromFile(
              imagePath,
              filename: fileName,
              contentType: MediaType(
                'image',
                extension == 'ico'
                    ? 'x-icon'
                    : (['png', 'webp', 'gif', 'jpeg', 'jpg'].contains(extension)
                        ? extension
                        : 'jpeg'),
              ),
            ),
          ));
        }
      }

      final response = await _api.dio.post(
        EndPoint.VENDOR_STORE,
        data: formData,
        options: Options(
          headers: {
            'Content-Type':
                null, // إلغاء الإعداد العام للسماح بتوليد Boundary تلقائي
          },
        ),
      );

      print('📥 Response: ${response.statusCode} - ${response.data}');

      if (response.statusCode == 200 && response.data['status'] == true) {
        await refreshStoreData();
        print('✅ Store data saved successfully');
        return true;
      } else {
        final msg = response.data['message'] ?? 'فشل تحديث البيانات';
        if (response.data['errors'] != null) {
          print('❌ Validation errors: ${response.data['errors']}');
          Get.snackbar('خطأ في البيانات', response.data['errors'].toString());
        } else {
          Get.snackbar('خطأ', msg);
        }
        return false;
      }
    } catch (e) {
      print('❌ Exception in updateStoreData: $e');
      if (e is DioException) {
        print(
            '❌ Dio Response: ${e.response?.statusCode} - ${e.response?.data}');
        final responseData = e.response?.data;
        String errorMsg = 'فشل الاتصال بالخادم';
        if (responseData is Map<String, dynamic>) {
          errorMsg = responseData['message'] ?? errorMsg;
          // Show validation errors if present
          if (responseData['errors'] != null) {
            final errors = responseData['errors'];
            if (errors is Map && errors.isNotEmpty) {
              final firstErrorValues = errors.values.first;
              if (firstErrorValues is List && firstErrorValues.isNotEmpty) {
                errorMsg += '\n${firstErrorValues.first}';
              } else {
                errorMsg += '\n$firstErrorValues';
              }
            }
          }
        }
        Get.snackbar('خطأ', errorMsg);
      } else {
        Get.snackbar('خطأ', 'فشل تحديث بيانات المتجر');
      }
      return false;
    }
  }

  // ─── Product Methods ───

  Future<void> fetchProducts() async {
    try {
      isLoadingProducts.value = true;
      final response = await _api.dio.get(EndPoint.VENDOR_PRODUCTS);

      if (response.statusCode == 200 && response.data['status'] == true) {
        final List list = response.data['data'];
        products.value = list.map((e) => Product.fromJson(e)).toList();
      }
    } catch (e) {
      print('Error fetching products: $e');
      Get.snackbar('تنبيه', 'فشل تحميل المنتجات');
    } finally {
      isLoadingProducts.value = false;
    }
  }

  Future<bool> addProduct(Product product, {List<String>? localImages}) async {
    try {
      // Prepare FormData
      final formData = FormData.fromMap({
        'product_name': product.name,
        'price':
            product.price.replaceAll(RegExp(r'[^0-9.]'), ''), // Remove currency
        'stock_quantity': product.quantity,
        'description': product.description,
        // 'category': product.category,
      });

      if (localImages != null) {
        for (var path in localImages) {
          formData.files.add(MapEntry(
            'images[]',
            await MultipartFile.fromFile(path),
          ));
        }
      }

      final response =
          await _api.dio.post(EndPoint.VENDOR_PRODUCTS, data: formData);

      if (response.statusCode == 201 && response.data['status'] == true) {
        await fetchProducts(); // Refresh list
        return true;
      }
      return false;
    } catch (e) {
      Get.snackbar('خطأ', 'فشل إضافة المنتج: $e');
      return false;
    }
  }

  Future<bool> updateProduct(Product product, {List<String>? newImages}) async {
    try {
      final formData = FormData.fromMap({
        'product_name': product.name,
        'price': product.price.replaceAll(RegExp(r'[^0-9.]'), ''),
        'stock_quantity': product.quantity,
        'description': product.description,
      });

      if (newImages != null && newImages.isNotEmpty) {
        for (var path in newImages) {
          // ensure it's a local file path not a URL
          if (!path.startsWith('http')) {
            formData.files.add(MapEntry(
              'images[]',
              await MultipartFile.fromFile(path),
            ));
          }
        }
      }

      // Note: Update usually uses POST with _method=PUT or separate PUT endpoint if valid json data
      // Since we use FormData for images, POST is standard, endpoint handles update
      final response = await _api.dio
          .post('${EndPoint.VENDOR_PRODUCTS}/${product.id}', data: formData);

      if (response.statusCode == 200 && response.data['status'] == true) {
        await fetchProducts();
        return true;
      }
      return false;
    } catch (e) {
      Get.snackbar('خطأ', 'فشل تحديث المنتج: $e');
      return false;
    }
  }

  Future<void> deleteProduct(String id) async {
    try {
      final response = await _api.dio.delete('${EndPoint.VENDOR_PRODUCTS}/$id');
      if (response.statusCode == 200 && response.data['status'] == true) {
        products.removeWhere((p) => p.id == id);
        Get.snackbar('نجاح', 'تم حذف المنتج');
      }
    } catch (e) {
      Get.snackbar('خطأ', 'فشل حذف المنتج');
    }
  }

  void togglePublishStatus(String id) {
    // Implement API call for toggle if supported
    // For now, toggle locally
    final index = products.indexWhere((p) => p.id == id);
    if (index != -1) {
      final product = products[index];
      products[index] = product.copyWith(isPublished: !product.isPublished);
    }
  }

  void updateProductQuantity(String id, String newQuantity) {
    // Implement API call
    // Currently just local update or refresh
    fetchProducts();
  }

  // ─── Stats Methods ───

  Future<void> fetchStats() async {
    try {
      final response = await _api.dio.get(EndPoint.VENDOR_STATS);
      if (response.statusCode == 200 && response.data['status'] == true) {
        stats.value = response.data['data'];
      }
    } catch (e) {
      print('Stats error: $e');
    }
  }
}
