import 'package:get/get.dart';
import 'package:project_profession/app/config/api.dart';
import 'package:project_profession/app/config/string_endpoint.dart';

class Order {
  final String id;
  final String date;
  final String customerName;
  final String itemCount;
  final String price;
  final String status; // 'pending', 'processing', 'completed', 'cancelled'

  Order({
    required this.id,
    required this.date,
    required this.customerName,
    required this.itemCount,
    required this.price,
    required this.status,
  });

  factory Order.fromJson(Map<String, dynamic> json) {
    return Order(
      id: json['id'].toString(),
      date: json['date'] ?? '',
      customerName: json['customer_name'] ?? 'عميل',
      itemCount: '1 منتج', // Backend doesn't return count yet, need enhancement
      price: '0 ر.ي', // Backend needs to return price
      status: json['status'],
    );
  }

  String get statusText {
    switch (status) {
      case 'pending':
        return 'جديد';
      case 'processing':
        return 'قيد التجهيز';
      case 'completed':
        return 'مكتمل';
      case 'cancelled':
        return 'ملغي';
      default:
        return status;
    }
  }
}

class VendorOrdersController extends GetxController {
  final Api _api = Api();
  final orders = <Order>[].obs;
  final filteredOrders = <Order>[].obs;
  final selectedFilter = 'الكل'.obs;
  final isLoading = false.obs;

  @override
  void onInit() {
    super.onInit();
    fetchOrders();
  }

  Future<void> fetchOrders() async {
    try {
      isLoading.value = true;
      final response = await _api.dio.get(EndPoint.VENDOR_ORDERS);

      if (response.statusCode == 200 && response.data['status'] == true) {
        final List list = response.data['data'];
        orders.value = list.map((e) => Order.fromJson(e)).toList();
        _applyFilters();
      }
    } catch (e) {
      print('Error fetching orders: $e');
    } finally {
      isLoading.value = false;
    }
  }

  Future<void> updateOrderStatus(String orderId, String newStatus) async {
    try {
      final response = await _api.dio.put(
          '${EndPoint.VENDOR_ORDERS}/$orderId/status',
          data: {'status': newStatus});

      if (response.statusCode == 200) {
        fetchOrders(); // Refresh list
        Get.snackbar('نجاح', 'تم تحديث حالة الطلب');
      }
    } catch (e) {
      Get.snackbar('خطأ', 'فشل تحديث الحالة');
    }
  }

  final isSearching = false.obs;
  final searchQuery = ''.obs;

  void toggleSearch() {
    isSearching.value = !isSearching.value;
    if (!isSearching.value) {
      searchQuery.value = '';
      _applyFilters();
    }
  }

  void updateSearch(String query) {
    searchQuery.value = query;
    _applyFilters();
  }

  void filterOrders(String filter) {
    selectedFilter.value = filter;
    _applyFilters();
  }

  void _applyFilters() {
    List<Order> tempOrders = orders;

    // Apply Status Filter
    if (selectedFilter.value != 'الكل') {
      // Convert UI filter to backend status
      String backendStatus = '';
      if (selectedFilter.value == 'جديد')
        backendStatus = 'pending';
      else if (selectedFilter.value == 'قيد التجهيز')
        backendStatus = 'processing';
      else if (selectedFilter.value == 'مكتمل')
        backendStatus = 'completed';
      else if (selectedFilter.value == 'ملغي') backendStatus = 'cancelled';

      if (backendStatus.isNotEmpty) {
        tempOrders =
            tempOrders.where((o) => o.status == backendStatus).toList();
      }
    }

    // Apply Search Filter
    if (searchQuery.value.isNotEmpty) {
      tempOrders = tempOrders
          .where((o) =>
              o.id.contains(searchQuery.value) ||
              o.customerName.contains(searchQuery.value))
          .toList();
    }

    filteredOrders.value = tempOrders;
  }

  void rejectOrder(String orderId, String reason) {
    updateOrderStatus(orderId, 'cancelled');
  }
}
