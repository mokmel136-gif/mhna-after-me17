import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:project_profession/app/config/api_pieces.dart';
import 'package:project_profession/app/config/api_services.dart';
import 'package:project_profession/app/modules/pieces/models/pieces_item.dart';
import 'package:project_profession/app/modules/services/models/service.dart';
import 'package:project_profession/app/modules/services/models/serviceprovider.dart';
import '../../services/models/ServiceCategory.dart';

class SearChController extends GetxController {
  final searchText = ''.obs;
  final selectedTabIndex = 0.obs; // 0: Products, 1: Services, 2: Providers

  final allProducts = <PiecesItem>[].obs;
  final allProviders = <ServiceProvider>[].obs;

  final filteredProducts = <PiecesItem>[].obs;
  final filteredServices = <ServiceCategory>[].obs;
  final filteredProviders = <ServiceProvider>[].obs;

  final allServices = <ServiceCategory>[].obs;

  final isLoading = true.obs;

  final ApiPieces apiPieces = ApiPieces();
  final ApiServices apiServices = ApiServices();

  final TextEditingController searchController = TextEditingController();

  @override
  void onInit() {
    super.onInit();
    loadAllData();
  }

  Future<void> loadAllData() async {
    try {
      isLoading.value = true;
      
      // Load Pieces (Products)
      await apiPieces.getApi(sc: (cats, items) {
        allProducts.assignAll(items);
        filteredProducts.assignAll(items);
      });

      // Load Services and Providers
      await apiServices.getApiServices(seccec: (cats, provs) {
        allServices.assignAll(cats);
        filteredServices.assignAll(cats);
        
        allProviders.assignAll(provs);
        filteredProviders.assignAll(provs);
      });

    } catch (e) {
      print('Error loading search data: $e');
    } finally {
      isLoading.value = false;
    }
  }

  void onSearchChanged(String query) {
    searchText.value = query;
    if (query.isEmpty) {
      filteredProducts.assignAll(allProducts);
      filteredServices.assignAll(allServices);
      filteredProviders.assignAll(allProviders);
    } else {
      final q = query.toLowerCase();
      filteredProducts.assignAll(
        allProducts.where((i) => i.title.toLowerCase().contains(q)).toList(),
      );
      filteredServices.assignAll(
        allServices.where((s) => s.c_title.toLowerCase().contains(q)).toList(),
      );
      filteredProviders.assignAll(
        allProviders.where((p) => p.name.toLowerCase().contains(q)).toList(),
      );
    }
  }

  void clearSearch() {
    searchController.clear();
    onSearchChanged('');
  }

  void changeTab(int index) {
    selectedTabIndex.value = index;
  }
}
