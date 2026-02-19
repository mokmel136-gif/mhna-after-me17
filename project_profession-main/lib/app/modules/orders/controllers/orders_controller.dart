import 'dart:convert';

import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:get/get.dart';
import 'package:get_storage/get_storage.dart';

class OrdersController extends GetxController {
  final orders = <OrderItem>[].obs;
  final selectedTabIndex = 0.obs;
  final isLoading = true.obs;

  final _storage = GetStorage();
  final String _storageKey = 'orders_list';

  @override
  void onInit() {
    super.onInit();
    Future.microtask(() {
      loadOrders();
    });
    ever(orders, (_) => _saveOrdersToStorage());
  }

  Future<void> loadOrders() async {
    try {
      isLoading.value = true;
      
      final storedOrders = _storage.read<List>(_storageKey);
      if (storedOrders != null) {
        orders.assignAll(storedOrders.map((item) => OrderItem.fromJson(item)).toList());
      } else {
        final String jsonString = await rootBundle.loadString('assets/json/app_data.json');
        final Map<String, dynamic> jsonData = json.decode(jsonString);
        final List<dynamic> items = jsonData['orders'] ?? [];
        orders.assignAll(items.map((item) => OrderItem.fromJson(item)).toList());
      }
    } catch (e) {
      print('Error loading orders: $e');
      _loadSampleData();
    } finally {
      isLoading.value = false;
    }
  }

  void _saveOrdersToStorage() {
    final itemsToSave = orders.map((item) => item.toJson()).toList();
    _storage.write(_storageKey, itemsToSave);
  }

  void _loadSampleData() {
    if (orders.isEmpty) {
      orders.addAll([
        OrderItem(
          id: '12345',
          date: '٢٠ أكتوبر ٢٠٢٣',
          status: 'جديد',
          total: 350.00,
          subtotal: 325.00,
          deliveryFee: 25.00,
          itemCount: 3,
          deliveryAddress: 'شارع الملك فهد, جدة',
          products: [
            {'title': 'مصباح مكتبي ذكي', 'price': 150.00},
          ],
        ),
      ]);
    }
  }

  void selectTab(int index) {
    selectedTabIndex.value = index;
  }

  void addOrder(OrderItem order) {
    orders.insert(0, order);
  }

  List<OrderItem> getFilteredOrders() {
    final statuses = ['جديد', 'قيد التحضير', 'مشحون', 'مكتمل', 'ملغي'];
    final selectedStatus = statuses[selectedTabIndex.value];
    
    return orders.where((order) => order.status == selectedStatus).toList();
  }

  void cancelOrder(OrderItem order) {
    Get.dialog(
      AlertDialog(
        title: const Text('إلغاء الطلب', textAlign: TextAlign.right),
        content: const Text('هل أنت متأكد من رغبتك في إلغاء هذا الطلب؟', textAlign: TextAlign.right),
        actions: [
          TextButton(
            onPressed: () => Get.back(),
            child: const Text('تراجع'),
          ),
          TextButton(
            onPressed: () {
              final index = orders.indexWhere((o) => o.id == order.id);
              if (index != -1) {
                final updatedOrder = OrderItem(
                  id: order.id,
                  date: order.date,
                  status: 'ملغي',
                  total: order.total,
                  subtotal: order.subtotal,
                  deliveryFee: order.deliveryFee,
                  itemCount: order.itemCount,
                  deliveryAddress: order.deliveryAddress,
                  products: order.products,
                );
                orders[index] = updatedOrder;
                Get.back(); // Close dialog
                Get.back(); // Close details view
                Get.snackbar('تم الإلغاء', 'تم إلغاء الطلب بنجاح', snackPosition: SnackPosition.BOTTOM);
              }
            },
            child: const Text('تأكيد الإلغاء', style: TextStyle(color: Colors.red)),
          ),
        ],
      ),
    );
  }

  void editOrder(OrderItem order) {
    Get.snackbar(
      'تعديل الطلب',
      'ميزة تعديل الطلب ستتوفر قريباً',
      snackPosition: SnackPosition.BOTTOM,
      backgroundColor: Colors.blue,
      colorText: Colors.white,
    );
  }
}

class OrderItem {
  final String id;
  final String date;
  final String status;
  final double total;
  final double subtotal;
  final double deliveryFee;
  final int itemCount;
  final String deliveryAddress;
  final List<Map<String, dynamic>> products;

  OrderItem({
    required this.id,
    required this.date,
    required this.status,
    required this.total,
    required this.subtotal,
    required this.deliveryFee,
    required this.itemCount,
    required this.deliveryAddress,
    required this.products,
  });

  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'date': date,
      'status': status,
      'total': total,
      'subtotal': subtotal,
      'deliveryFee': deliveryFee,
      'itemCount': itemCount,
      'deliveryAddress': deliveryAddress,
      'products': products,
    };
  }

  factory OrderItem.fromJson(Map<String, dynamic> json) {
    return OrderItem(
      id: json['id'] ?? '',
      date: json['date'] ?? '',
      status: json['status'] ?? 'جديد',
      total: (json['total'] ?? 0).toDouble(),
      subtotal: (json['subtotal'] ?? 0).toDouble(),
      deliveryFee: (json['deliveryFee'] ?? 0).toDouble(),
      itemCount: json['itemCount'] ?? 0,
      deliveryAddress: json['deliveryAddress'] ?? '',
      products: List<Map<String, dynamic>>.from(json['products'] ?? []),
    );
  }
}
