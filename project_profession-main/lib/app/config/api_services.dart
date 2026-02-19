import 'dart:convert';

import 'package:flutter/services.dart';

import '../modules/services/models/ServiceCategory.dart';
import '../modules/services/models/serviceprovider.dart';

class ApiServices {
  Future<void> getApiServices(
      {required Function(
              List<ServiceCategory> sercat, List<ServiceProvider> seroro)
          seccec}) async {
    final String resservices =
        await rootBundle.loadString("assets/json/services.json");
    final Map<String, dynamic> servicejsonData = jsonDecode(resservices);

    final List serviceCategoryJson = servicejsonData['services_categories'];
    final List<ServiceCategory> ServiceCategoryList =
        serviceCategoryJson.map((e) => ServiceCategory.fromJson(e)).toList();

    final List serviceProviderJson = servicejsonData['Service_provider'];
    final List<ServiceProvider> ServiceProviderList =
        serviceProviderJson.map((e) => ServiceProvider.fromJson(e)).toList();

    seccec(ServiceCategoryList, ServiceProviderList);
  }
}
