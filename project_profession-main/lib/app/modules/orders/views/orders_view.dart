import 'dart:io';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';
import 'package:project_profession/app/core/resources/color_manager.dart';
import 'package:project_profession/app/core/resources/font_manager.dart';

import '../controllers/orders_controller.dart';
import '../../../routes/app_pages.dart';
import 'order_details.dart';

class OrdersView extends StatelessWidget {
  const OrdersView({super.key});

  OrdersController get controller {
    try {
      return Get.find<OrdersController>();
    } catch (e) {
      return Get.put(OrdersController());
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Theme.of(context).scaffoldBackgroundColor,
      appBar: AppBar(
        backgroundColor: Theme.of(context).scaffoldBackgroundColor,
        elevation: 0,
        centerTitle: true,
        title: Text(
          'طلباتي',
          style: FontManager.h2_18_700(color: Theme.of(context).colorScheme.onSurface),
        ),
      ),
      body: Column(
        children: [
          // Status Tabs
          _buildStatusTabs(context),
          SizedBox(height: 16.h),
          
          // Orders List
          Expanded(
            child: Obx(() {
              final filteredOrders = controller.getFilteredOrders();
              if (filteredOrders.isEmpty) {
                return Center(
                  child: Column(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      Icon(
                        Icons.receipt_long_outlined,
                        size: 80.w,
                        color: ColorManager.grayShades[300],
                      ),
                      SizedBox(height: 16.h),
                      Text(
                        'لا توجد طلبات',
                        style: FontManager.h2_16_400(color: ColorManager.grayShades[400]),
                      ),
                    ],
                  ),
                );
              }
              
              return ListView.builder(
                padding: EdgeInsets.symmetric(horizontal: 20.w),
                itemCount: filteredOrders.length,
                itemBuilder: (context, index) {
                  return _buildOrderCard(context, filteredOrders[index]);
                },
              );
            }),
          ),
        ],
      ),
    );
  }

  Widget _buildStatusTabs(BuildContext context) {
    final tabs = ['جديد', 'قيد التحضير', 'مشحون', 'مكتمل', 'ملغي'];
    
    return Container(
      height: 50.h,
      child: ListView.builder(
        scrollDirection: Axis.horizontal,
        padding: EdgeInsets.symmetric(horizontal: 20.w),
        itemCount: tabs.length,
        itemBuilder: (context, index) {
          return Obx(() {
            final isSelected = controller.selectedTabIndex.value == index;
            return Padding(
              padding: EdgeInsets.only(left: 10.w),
              child: InkWell(
                onTap: () => controller.selectTab(index),
                borderRadius: BorderRadius.circular(25.r),
                child: AnimatedContainer(
                  duration: const Duration(milliseconds: 300),
                  padding: EdgeInsets.symmetric(horizontal: 20.w, vertical: 10.h),
                  decoration: BoxDecoration(
                    gradient: isSelected 
                      ? LinearGradient(
                          colors: [ColorManager.primary, ColorManager.primary.withOpacity(0.8)],
                          begin: Alignment.topLeft,
                          end: Alignment.bottomRight,
                        )
                      : null,
                    color: isSelected ? null : Theme.of(context).cardColor,
                    borderRadius: BorderRadius.circular(25.r),
                    border: Border.all(color: ColorManager.primary),
                    boxShadow: [
                      if (isSelected)
                        BoxShadow(
                          color: ColorManager.primary.withOpacity(0.3),
                          blurRadius: 10,
                          offset: Offset(0, 4),
                        )
                      else
                        BoxShadow(
                          color: Colors.black.withOpacity(0.02),
                          blurRadius: 4,
                          offset: Offset(0, 2),
                        ),
                    ],
                  ),
                  child: Center(
                    child: Text(
                      tabs[index],
                      style: FontManager.h3_10_400(
                        color: isSelected ? Colors.white : ColorManager.grayShades[600],
                        fontWeight: isSelected ? FontWeight.bold : FontWeight.normal,
                      ),
                    ),
                  ),
                ),
              ),
            );
          });
        },
      ),
    );
  }

  Widget _buildOrderCard(BuildContext context, OrderItem order) {
    final bool isService = order.products.isNotEmpty && (order.products[0]['title']?.toString().contains('خدمة') ?? false);

    return InkWell(
      onTap: () => Get.to(() => OrderDetailsView(order: order)),
      borderRadius: BorderRadius.circular(24.r),
      child: Container(
        margin: EdgeInsets.only(bottom: 20.h),
        padding: EdgeInsets.all(18.w),
        decoration: BoxDecoration(
          // color: ColorManager.surface,
          color: Theme.of(context).cardColor,
          border: Border.all(color: ColorManager.primary),
          borderRadius: BorderRadius.circular(24.r),
          // border: Border.all(color: ColorManager.primary),
          boxShadow: [
            BoxShadow(
              color: Colors.black.withOpacity(0.04),
              blurRadius: 15,
              offset: const Offset(0, 6),
            ),
          ],
        ),
        child: Column(
          children: [
            Row(
              children: [
                Container(
                  padding: EdgeInsets.all(12.w),
                  decoration: BoxDecoration(
                    color: (isService ? Colors.orange : ColorManager.primary).withOpacity(0.1),
                    borderRadius: BorderRadius.circular(16.r),
                  ),
                  child: Icon(
                    isService ? Icons.build_circle_outlined : Icons.shopping_bag_outlined,
                    color: isService ? Colors.orange : ColorManager.primary,
                    size: 24.w,
                  ),
                ),
                SizedBox(width: 14.w),
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        '#${order.id}',
                        style: FontManager.h2_14_400(
                          color: Theme.of(context).colorScheme.onSurface,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                      Text(
                        order.date,
                        style: FontManager.h3_10_400(color: ColorManager.grayShades[400]),
                      ),
                    ],
                  ),
                ),
                _buildStatusBadge(order.status),
              ],
            ),
            SizedBox(height: 16.h),
            Container(
              padding: EdgeInsets.all(14.w),
              decoration: BoxDecoration(
                color: Theme.of(context).colorScheme.onSurface.withOpacity(0.05),
                borderRadius: BorderRadius.circular(16.r),
              ),
              child: Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        isService ? 'نوع الخدمة' : 'عدد المنتجات',
                        style: FontManager.h3_10_400(color: ColorManager.grayShades[400]),
                      ),
                      Text(
                        isService ? (order.products[0]['title']?.toString().replaceAll('خدمة ', '') ?? 'طلب خدمة') : '${order.itemCount} منتجات',
                        style: FontManager.h2_14_400(
                          color: Theme.of(context).colorScheme.onSurface,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                    ],
                  ),
                  Column(
                    crossAxisAlignment: CrossAxisAlignment.end,
                    children: [
                      Text(
                        'الإجمالي',
                        style: FontManager.h3_10_400(color: ColorManager.grayShades[400]),
                      ),
                      Text(
                        order.total > 0 ? '${order.total} ريال' : 'قيد التحديد',
                        style: FontManager.h2_16_400(
                          color: ColorManager.primary,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                    ],
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildStatusBadge(String status) {
    Color badgeColor;
    IconData icon;
    
    switch (status) {
      case 'جديد':
        badgeColor = ColorManager.primary;
        icon = Icons.fiber_new_outlined;
        break;
      case 'قيد التحضير':
        badgeColor = Colors.orange;
        icon = Icons.pending_actions_outlined;
        break;
      case 'مشحون':
        badgeColor = Colors.blue;
        icon = Icons.local_shipping_outlined;
        break;
      case 'مكتمل':
        badgeColor = Colors.green;
        icon = Icons.check_circle_outline;
        break;
      case 'ملغي':
        badgeColor = Colors.red;
        icon = Icons.cancel_outlined;
        break;
      default:
        badgeColor = ColorManager.grayShades[400]!;
        icon = Icons.help_outline;
    }
    
    return Container(
      padding: EdgeInsets.symmetric(horizontal: 10.w, vertical: 6.h),
      decoration: BoxDecoration(
        color: badgeColor.withOpacity(0.12),
        borderRadius: BorderRadius.circular(30.r),
        border: Border.all(color: badgeColor.withOpacity(0.2), width: 1),
      ),
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          Icon(icon, size: 14.w, color: badgeColor),
          SizedBox(width: 4.w),
          Text(
            status,
            style: FontManager.h3_10_400(color: badgeColor, fontWeight: FontWeight.bold),
          ),
        ],
      ),
    );
  }
}

// Order Details View

