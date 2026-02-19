import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';
import 'package:project_profession/app/core/resources/color_manager.dart';
import 'package:project_profession/app/core/resources/font_manager.dart';
import 'package:project_profession/app/modules/pieces/models/pieces_item.dart';
import 'package:project_profession/app/modules/service_providers/views/provider_details_view.dart';
import 'package:project_profession/app/modules/services/models/service.dart';
import 'package:project_profession/app/modules/services/models/serviceprovider.dart';

// View Imports for direct navigation
import '../../../core/resources/icon_manager.dart';
import '../../../routes/app_pages.dart';
import '../../pieces/views/details.dart' as pieces_details;
import '../../service_providers/views/provider_details_view.dart';
import '../../service_providers/views/service_providers_view.dart' as provider_details;

import '../../services/models/ServiceCategory.dart';
import '../../services/views/services_view.dart' as services;
import '../controllers/sear_ch_controller.dart';

class SearChView extends GetView<SearChController> {
  const SearChView({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SafeArea(
        child: Column(
          children: [
            _buildSearchBar(),
            _buildTabs(),
            Expanded(
              child: Obx(() {
                if (controller.isLoading.value) {
                  return const Center(child: CircularProgressIndicator());
                }
                
                switch (controller.selectedTabIndex.value) {
                  case 0:
                    return _buildProductsList();
                  case 1:
                    return _buildServicesList();
                  case 2:
                    return _buildProvidersList();
                  default:
                    return const SizedBox();
                }
              }),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildSearchBar() {
    return Container(
      padding: EdgeInsets.symmetric(horizontal: 16.w, vertical: 12.h),
      child: Row(
        children: [
          IconButton(
            icon: Icon(Icons.arrow_back, ),
            onPressed: () => Get.back(),
          ),
          Expanded(
            child: Container(
              height: 48.h,
              decoration: BoxDecoration(
                border: Border.all(color: ColorManager.primary),
                borderRadius: BorderRadius.circular(12.r),
              ),
              child: TextField(
                controller: controller.searchController,
                onChanged: controller.onSearchChanged,
                textAlign: TextAlign.right, // Added for Arabic support
                decoration: InputDecoration(
                  hintText: 'البحث...',
                  hintStyle: FontManager.h2_14_400(color: ColorManager.grayShades[400]),
                  prefixIcon: Icon(Icons.search, color: ColorManager.primary),
                  suffixIcon: Obx(() => controller.searchText.value.isNotEmpty
                      ? IconButton(
                          icon: const Icon(Icons.close, size: 20),
                          onPressed: controller.clearSearch,
                        )
                      : const SizedBox()),
                  border: InputBorder.none,
                  contentPadding: EdgeInsets.symmetric(vertical: 10.h),
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildTabs() {
    final tabs = ['منتجات', 'خدمات', 'مزودون'];
    return Container(
      height: 50.h,
      child: Obx(() => Row(
            mainAxisAlignment: MainAxisAlignment.spaceAround,
            children: List.generate(tabs.length, (index) {
              final isSelected = controller.selectedTabIndex.value == index;
              return GestureDetector(
                onTap: () => controller.changeTab(index),
                child: Container(
                  padding: EdgeInsets.symmetric(horizontal: 16.w),
                  decoration: BoxDecoration(
                    border: Border(
                      bottom: BorderSide(
                        color: isSelected ? ColorManager.primary : Colors.transparent,
                        width: 2,
                      ),
                    ),
                  ),
                  child: Center(
                    child: Text(
                      tabs[index],
                      style: FontManager.h2_16_400(
                        color: isSelected ? ColorManager.primary : ColorManager.grayShades[400],
                        fontWeight: isSelected ? FontWeight.w700 : FontWeight.w400,
                      ),
                    ),
                  ),
                ),
              );
            }),
          )),
    );
  }
// البحث عن قطعة
  Widget _buildProductsList() {
    final items = controller.filteredProducts;
    if (items.isEmpty) return _buildEmptyState();

    return ListView.builder(
      padding: EdgeInsets.all(16.w),
      itemCount: items.length,
      itemBuilder: (context, index) => _buildProductItem(items[index],context),
    );
  }
// البحث عن فئة الخدمة
  Widget _buildServicesList() {
    final items = controller.filteredServices;
    if (items.isEmpty) return _buildEmptyState();

    return ListView.builder(
      padding: EdgeInsets.all(16.w),
      itemCount: items.length,
      itemBuilder: (context, index) => _buildServiceItem(items[index],context),
    );
  }
// البحث عن مقدمو الخدمات
  Widget _buildProvidersList() {
    final items = controller.filteredProviders;
    if (items.isEmpty) return _buildEmptyState();

    return ListView.builder(
      padding: EdgeInsets.all(16.w),
      itemCount: items.length,
      itemBuilder: (context, index) => _buildProviderItem(items[index],context),
    );
  }

  Widget _buildProductItem(PiecesItem item, BuildContext context) {
    return _buildResultCard(
      context,
      id: item.categoryId,
      title: item.title,
      subtitle: 'منتج في المتجر',
      price: '${item.price} ر.س',
      image: item.image,
      onTap: () {
        if (Get.isSnackbarOpen) {
          Get.closeAllSnackbars();
        }
        Get.to(() => pieces_details.Details(item: item));
      },
    );
  }

  Widget _buildServiceItem(ServiceCategory item,BuildContext context) {
    return _buildResultCard(
      context,
      id: item.id,
      title: item.c_title,
      subtitle: item.c_title,
      price: 'ر.س',
      image: item.c_icon,
      onTap: () {
        if (Get.isSnackbarOpen) {
          Get.closeAllSnackbars();
        }
        Get.toNamed(
          Routes.SERVICE_PROVIDERS,
          arguments: {
            'categoryId': item.id,
            'title': item.c_title,
            'icon': item.c_icon,
          },
        );
      },
    );
  }
 // البحث عن مزودن
  Widget _buildProviderItem(ServiceProvider provider,BuildContext context) {
    return InkWell(
      onTap: () {
        if (Get.isSnackbarOpen) {
          Get.closeAllSnackbars();
        }
        Get.to(() => ProviderDetailsView(item: provider, serviceTitle: '', serviceIcon: '',));
      },
      child: Container(
        margin: EdgeInsets.only(bottom: 12.h),
        padding: EdgeInsets.all(12.w),
        decoration: BoxDecoration(
          color: Theme.of(context).cardColor,
          border: Border.all(color: ColorManager.primary),
          borderRadius: BorderRadius.circular(16.r),
          boxShadow: [
            BoxShadow(
              color: Colors.black.withOpacity(0.05),
              blurRadius: 10,
              offset: const Offset(0, 2),
            ),
          ],
        ),
        child: Row(
          children: [
            CircleAvatar(
              radius: 30.r,
              backgroundColor: ColorManager.primary.withOpacity(0.1),
              child: Text(
                provider.name.isNotEmpty ? provider.name.substring(0, 1) : '?',
                style: FontManager.h1_24_700(color: ColorManager.primary),
              ),
            ),
            SizedBox(width: 12.w),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    provider.name,
                    style: FontManager.h2_14_400(
                      fontWeight: FontWeight.w700,
                    ),
                    maxLines: 1,
                    overflow: TextOverflow.ellipsis,
                  ),
                  SizedBox(height: 4.h),
                  Text(
                    'خبير صيانة ومزود خدمة',
                    style: FontManager.h3_12_400(color: ColorManager.grayShades[400]),
                    maxLines: 1,
                    overflow: TextOverflow.ellipsis,
                  ),
                  SizedBox(height: 8.h),
                  Text(
                    'تقييم: ${provider.rating}',
                    style: FontManager.h2_14_400(
                      color: ColorManager.primary,
                      fontWeight: FontWeight.w700,
                    ),
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildResultCard(BuildContext context,{
    required String title,
    required int id,
    required String subtitle,
    required String price,
    required String image,
    required VoidCallback onTap,
  }) {
    return InkWell(
      onTap: onTap,
      child: Container(
        margin: EdgeInsets.only(bottom: 12.h),
        padding: EdgeInsets.all(12.w),
        decoration: BoxDecoration(
          borderRadius: BorderRadius.circular(16.r),
          border: Border.all(color: ColorManager.primary),
          color: Theme.of(context).cardColor,
          boxShadow: [
            BoxShadow(
              color: Colors.black.withOpacity(0.05),
              blurRadius: 10,
              offset: const Offset(0, 2),
            ),
          ],
        ),
        child: Row(
          children: [
            Container(
              width: 70.w,
              height: 70.w,
              decoration: BoxDecoration(
                borderRadius: BorderRadius.circular(12.r),
                color: ColorManager.primary.withOpacity(0.1),
              ),
              child: ClipRRect(
                borderRadius: BorderRadius.circular(12.r),
                child:
                Image.asset(
                  image,
                  fit: BoxFit.cover,
                  errorBuilder: (context, error, stackTrace) => Icon(
                    IconManager.getIcon(image),
                    color: ColorManager.primary[300],
                    size: 44,
                  ),
                ),
              ),
            ),
            SizedBox(width: 12.w),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    title,
                    style: FontManager.h2_14_400(
                      fontWeight: FontWeight.w700,
                    ),
                    maxLines: 1,
                    overflow: TextOverflow.ellipsis,
                  ),
                  SizedBox(height: 4.h),
                  Text(
                    subtitle,
                    style: FontManager.h3_12_400(color: ColorManager.grayShades[400]),
                    maxLines: 1,
                    overflow: TextOverflow.ellipsis,
                  ),
                  SizedBox(height: 8.h),
                  Text(
                    price,
                    style: FontManager.h2_14_400(
                      color: ColorManager.primary,
                      fontWeight: FontWeight.w700,
                    ),
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildEmptyState() {
    return Center(
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Icon(Icons.search_off, size: 80.w, color: ColorManager.grayShades[200]),
          SizedBox(height: 16.h),
          Text(
            'لا توجد نتائج بحث',
            style: FontManager.h2_16_400(color: ColorManager.grayShades[400]),
          ),
        ],
      ),
    );
  }
}
