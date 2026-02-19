import 'dart:convert';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:get/get.dart';
import '../../services/models/serviceprovider.dart';

class ServiceProvidersController extends GetxController {
  final searchController = TextEditingController();
  
  final providers = <ServiceProvider>[].obs;
  final filteredProviders = <ServiceProvider>[].obs;
  final serviceTitle = 'مزودي الخدمة'.obs;
  final serviceIcon = ''.obs;
  final sortBy = 'popular'.obs;
  final isLoading = true.obs;
  
  // Filter states
  final priceRange = const RangeValues(50, 800).obs;
  final selectedRating = 0.obs;
  final selectedSubCategories = <String>[].obs;
  
  final List<String> availableSubCategories = [
    'تنظيف سجاد',
    'صيانة مكيفات',
    'تنظيف واجهات',
    'مكافحة حشرات',
  ];

  @override
  void onInit() {
    super.onInit();
    
    // Check if service title was passed
    if (Get.arguments != null && Get.arguments is Map) {
      if (Get.arguments['title'] != null) {
        serviceTitle.value = Get.arguments['title'];
      }
      if (Get.arguments['icon'] != null) {
        serviceIcon.value = Get.arguments['icon'];
      }
    }
    
    loadProviders();
  }

  Future<void> loadProviders() async {
    try {
      isLoading.value = true;
      final String jsonString = await rootBundle.loadString('assets/json/services.json');
      final Map<String, dynamic> jsonData = json.decode(jsonString);
      
      final List<dynamic> items = jsonData['Service_provider'] ?? [];
      
      // Filter by service category if provided
      final categoryId = Get.arguments?['categoryId'];
      
      List<ServiceProvider> loadedProviders = items.map((item) => ServiceProvider.fromJson(item)).toList();
      
      if (categoryId != null) {
        loadedProviders = loadedProviders.where((p) => p.categoryId == categoryId).toList();
      }
      
      providers.assignAll(loadedProviders);
      filteredProviders.assignAll(providers);
    } catch (e) {
      print('Error loading providers: $e');
      _loadSampleData();
    } finally {
      isLoading.value = false;
    }
  }

  void _loadSampleData() {
    providers.addAll([
      ServiceProvider(
        id: 1,
        name: 'عبدالله الأحمد',
        rating: 4.8,
        distance: 3,
        isAvailable: true,
        bio: 'فني صيانة معتمد بخبرة تزيد عن 10 سنوات',
        services: ['تنظيف مكيفات', 'صيانة مكيفات'],
        categoryId: 1, image: '',
        price: 150.0,
      ),
    ]);
    filteredProviders.assignAll(providers);
  }

  void filterProviders(String query) {
    if (query.isEmpty) {
      filteredProviders.assignAll(providers);
    } else {
      filteredProviders.assignAll(
        providers.where((p) => p.name.contains(query)).toList(),
      );
    }
  }

  void setSortBy(String value) {
    sortBy.value = value;
    applyFilters();
  }

  void updatePriceRange(RangeValues values) {
    priceRange.value = values;
  }

  void toggleRating(int rating) {
    if (selectedRating.value == rating) {
      selectedRating.value = 0;
    } else {
      selectedRating.value = rating;
    }
  }

  void toggleSubCategory(String category) {
    if (selectedSubCategories.contains(category)) {
      selectedSubCategories.remove(category);
    } else {
      selectedSubCategories.add(category);
    }
  }

  void resetFilters() {
    priceRange.value = const RangeValues(50, 800);
    selectedRating.value = 0;
    selectedSubCategories.clear();
    sortBy.value = 'popular';
    applyFilters();
  }

  void applyFilters() {
    List<ServiceProvider> results = List.from(providers);
    
    // Sort logic
    switch (sortBy.value) {
      case 'rating':
        results.sort((a, b) => b.rating.compareTo(a.rating));
        break;
      case 'distance':
        results.sort((a, b) => a.distance.compareTo(b.distance));
        break;
      case 'price_high':
        results.sort((a, b) => b.price.compareTo(a.price));
        break;
      case 'price_low':
        results.sort((a, b) => a.price.compareTo(b.price));
        break;
    }
    
    // Rating filter
    if (selectedRating.value > 0) {
      results = results.where((p) => p.rating >= selectedRating.value).toList();
    }
    
    // Category filter
    if (selectedSubCategories.isNotEmpty) {
      results = results.where((p) => p.services.any((s) => selectedSubCategories.contains(s))).toList();
    }

    // Price Range Filter
    results = results.where((p) => p.price >= priceRange.value.start && p.price <= priceRange.value.end).toList();
    
    filteredProviders.assignAll(results);
  }

  @override
  void onClose() {
    searchController.dispose();
    super.onClose();
  }
}
