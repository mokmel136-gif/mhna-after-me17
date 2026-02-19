  import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';
import 'package:project_profession/app/core/resources/color_manager.dart';
import 'package:project_profession/app/core/resources/font_manager.dart';

import '../controllers/notifications_controller.dart';

class NotificationsView extends GetView<NotificationsController> {
  const NotificationsView({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Theme.of(context).scaffoldBackgroundColor,
      appBar: AppBar(
        backgroundColor: ColorManager.primary,
        elevation: 0,
        centerTitle: true,
        title: Text(
          'الإشعارات',
          style: FontManager.h1_24_700(color: Colors.white),
        ),
        leading: IconButton(
          icon: Icon(Icons.arrow_forward_ios, color: Colors.white),
          onPressed: () => Get.back(),
        ),
        actions: [
          IconButton(
            icon: Icon(Icons.done_all, color: Colors.white),
            onPressed: () => controller.markAllAsRead(),
          ),
          // Test Evaluation Button
          IconButton(
            icon: Icon(Icons.bug_report, color: Colors.white),
            tooltip: 'اختبار التقييم',
            onPressed: () => Get.toNamed(
              '/service-evaluation',
              arguments: {
                'id': 'TEST-123',
                'products': [
                  {
                    'title': 'خدمة تركيب تكييف (تجريبي)',
                    'provider': 'مركز الصيانة السريع',
                  }
                ],
              },
            ),
          ),
        ],
      ),
      body: Obx(() {
        if (controller.notifications.isEmpty) {
          return Center(
            child: Column(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                Icon(
                  Icons.notifications_off_outlined,
                  size: 80.w,
                  color: ColorManager.grayShades[300],
                ),
                SizedBox(height: 16.h),
                Text(
                  'لا توجد إشعارات',
                  style: FontManager.h2_16_400(color: ColorManager.grayShades[400]),
                ),
              ],
            ),
          );
        }

        return ListView.builder(
          padding: EdgeInsets.symmetric(vertical: 10.h),
          itemCount: controller.groupedNotifications.length,
          itemBuilder: (context, groupIndex) {
            final group = controller.groupedNotifications[groupIndex];
            return Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                // Date Header
                Padding(
                  padding: EdgeInsets.symmetric(horizontal: 20.w, vertical: 12.h),
                  child: Text(
                    group['date'] as String,
                    style: FontManager.h2_14_400(color: ColorManager.grayShades[500]),
                  ),
                ),
                
                // Notifications for this date
                ...(group['items'] as List<NotificationItem>).map(
                  (notification) => _buildNotificationCard(context, notification),
                ),
              ],
            );
          },
        );
      }),
    );
  }

  Widget _buildNotificationCard(BuildContext context, NotificationItem notification) {
    return InkWell(
      onTap: () => controller.onNotificationTap(notification),
      child: Container(
        margin: EdgeInsets.symmetric(horizontal: 20.w, vertical: 6.h),
        padding: EdgeInsets.all(16.w),
        decoration: BoxDecoration(
          color: notification.isRead ? Theme.of(context).cardColor : ColorManager.primary.withOpacity(0.05),
          borderRadius: BorderRadius.circular(16.r),
          border: Border.all(
            color: notification.isRead ? ColorManager.grayShades[200]! : ColorManager.primary.withOpacity(0.2),
          ),
          boxShadow: [
            BoxShadow(
              color: Colors.black.withOpacity(0.03),
              blurRadius: 10,
              offset: const Offset(0, 2),
            ),
          ],
        ),
        child: Row(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // Icon
            Container(
              width: 48.w,
              height: 48.w,
              decoration: BoxDecoration(
                color: _getNotificationColor(notification.type).withOpacity(0.1),
                borderRadius: BorderRadius.circular(12.r),
              ),
              child: Icon(
                _getNotificationIcon(notification.type),
                color: _getNotificationColor(notification.type),
                size: 24.w,
              ),
            ),
            SizedBox(width: 12.w),
            
            // Content
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Row(
                    children: [
                      Expanded(
                        child: Text(
                          notification.title,
                          style: FontManager.h2_14_400(
                            color: ColorManager.bunker,
                            fontWeight: notification.isRead ? FontWeight.w400 : FontWeight.w600,
                          ),
                        ),
                      ),
                      if (!notification.isRead)
                        Container(
                          width: 8.w,
                          height: 8.w,
                          decoration: BoxDecoration(
                            shape: BoxShape.circle,
                            color: ColorManager.primary,
                          ),
                        ),
                    ],
                  ),
                  SizedBox(height: 4.h),
                  Text(
                    notification.message,
                    style: FontManager.h3_12_400(color: ColorManager.grayShades[600]),
                    maxLines: 2,
                    overflow: TextOverflow.ellipsis,
                  ),
                  SizedBox(height: 8.h),
                  Text(
                    notification.time,
                    style: FontManager.h3_10_400(color: ColorManager.grayShades[400]),
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }

  IconData _getNotificationIcon(String type) {
    switch (type) {
      case 'order':
        return Icons.local_shipping_outlined;
      case 'promo':
        return Icons.local_offer_outlined;
      case 'welcome':
        return Icons.celebration_outlined;
      case 'payment':
        return Icons.payment_outlined;
      default:
        return Icons.notifications_outlined;
    }
  }

  Color _getNotificationColor(String type) {
    switch (type) {
      case 'order':
        return ColorManager.primary;
      case 'promo':
        return Colors.orange;
      case 'welcome':
        return Colors.green;
      case 'payment':
        return Colors.blue;
      default:
        return ColorManager.grayShades[500]!;
    }
  }
}
