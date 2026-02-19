import 'dart:convert';

import 'package:flutter/services.dart';
import 'package:get/get.dart';
import 'package:get_storage/get_storage.dart';

class AddressController extends GetxController {
  final addresses = <AddressItem>[].obs;
  final selectedIndex = 0.obs;
  final isLoading = true.obs;
  
  final _storage = GetStorage();
  final String _storageKey = 'addresses_list';

  @override
  void onInit() {
    super.onInit();
    loadAddresses();
    ever(addresses, (_) => _saveAddressesToStorage());
  }

  Future<void> loadAddresses() async {
    try {
      isLoading.value = true;
      
      final storedAddresses = _storage.read<List>(_storageKey);
      if (storedAddresses != null) {
        addresses.assignAll(storedAddresses.map((item) => AddressItem.fromJson(item)).toList());
      } else {
        final String jsonString = await rootBundle.loadString('assets/json/app_data.json');
        final Map<String, dynamic> jsonData = json.decode(jsonString);
        final List<dynamic> items = jsonData['addresses'] ?? [];
        addresses.assignAll(items.map((item) => AddressItem.fromJson(item)).toList());
      }
    } catch (e) {
      print('Error loading addresses: $e');
      _loadSampleData();
    } finally {
      isLoading.value = false;
    }
  }

  void _saveAddressesToStorage() {
    final itemsToSave = addresses.map((item) => item.toJson()).toList();
    _storage.write(_storageKey, itemsToSave);
  }

  void _loadSampleData() {
    if (addresses.isEmpty) {
      addresses.addAll([
        AddressItem(
          id: '1',
          title: 'المنزل',
          fullAddress: 'شارع الأمير سلطان, حي المحمدية, جدة',
          type: 'home',
        ),
        AddressItem(
          id: '2',
          title: 'العمل',
          fullAddress: 'طريق الملك عبدالله, حي الواحة, الرياض',
          type: 'work',
        ),
      ]);
    }
  }

  void selectAddress(int index) {
    selectedIndex.value = index;
  }

  void addAddress(AddressItem address) {
    addresses.add(address);
  }

  void editAddress(int index) {
    Get.snackbar(
      'تعديل العنوان',
      'سيتم تنفيذ هذه الميزة قريباً',
      snackPosition: SnackPosition.BOTTOM,
    );
  }

  void deleteAddress(int index) {
    if (addresses.length > 1) {
      addresses.removeAt(index);
      if (selectedIndex.value >= addresses.length) {
        selectedIndex.value = addresses.length - 1;
      }
    } else {
      Get.snackbar(
        'خطأ',
        'يجب أن يكون لديك عنوان واحد على الأقل',
        snackPosition: SnackPosition.BOTTOM,
      );
    }
  }

  void confirmAddress() {
    final selected = addresses[selectedIndex.value];
    Get.back(result: {
      'title': selected.title,
      'address': selected.fullAddress,
    });
  }
}

class AddressItem {
  final String id;
  final String title;
  final String fullAddress;
  final String type;

  AddressItem({
    required this.id,
    required this.title,
    required this.fullAddress,
    required this.type,
  });

  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'title': title,
      'full_address': fullAddress,
      'type': type,
    };
  }

  factory AddressItem.fromJson(Map<String, dynamic> json) {
    return AddressItem(
      id: json['id'] ?? '',
      title: json['title'] ?? '',
      fullAddress: json['full_address'] ?? json['fullAddress'] ?? '',
      type: json['type'] ?? 'home',
    );
  }
}
