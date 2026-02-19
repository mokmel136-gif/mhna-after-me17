import 'dart:convert';
import 'package:flutter/services.dart';
import 'package:get/get.dart';

class NotificationsController extends GetxController {
  final notifications = <NotificationItem>[].obs;
  final groupedNotifications = <Map<String, dynamic>>[].obs;
  final isLoading = true.obs;

  @override
  void onInit() {
    super.onInit();
    loadNotifications();
  }

  Future<void> loadNotifications() async {
    try {
      isLoading.value = true;
      final String jsonString = await rootBundle.loadString('assets/json/app_data.json');
      final Map<String, dynamic> jsonData = json.decode(jsonString);
      
      final List<dynamic> items = jsonData['notifications'] ?? [];
      notifications.assignAll(items.map((item) => NotificationItem.fromJson(item)).toList());
      
      _groupNotifications();
    } catch (e) {
      print('Error loading notifications: $e');
      _loadSampleData();
    } finally {
      isLoading.value = false;
    }
  }

  void _loadSampleData() {
    notifications.addAll([
      NotificationItem(
        id: '1',
        title: 'تم تحديث حالة طلبك #12345',
        message: 'طلبك الآن في مرحلة التوصيل',
        type: 'order',
        time: 'منذ 5 دقائق',
        date: 'اليوم',
        isRead: false,
      ),
      NotificationItem(
        id: 'test_eval',
        title: 'تم اكتمال خدمتكم بنجاح',
        message: 'تم الانتهاء من خدمة تركيب التكييف. يرجى تقييم تجربتكم مع الفني.',
        type: 'evaluation_test',
        time: 'الآن',
        date: 'اليوم',
        isRead: false,
      ),
    ]);
    _groupNotifications();
  }

  void _groupNotifications() {
    final Map<String, List<NotificationItem>> grouped = {};
    
    for (var notification in notifications) {
      if (!grouped.containsKey(notification.date)) {
        grouped[notification.date] = [];
      }
      grouped[notification.date]!.add(notification);
    }
    
    groupedNotifications.assignAll(
      grouped.entries.map((e) => {
        'date': e.key,
        'items': e.value,
      }).toList(),
    );
  }

  void markAllAsRead() {
    for (var notification in notifications) {
      notification.isRead = true;
    }
    notifications.refresh();
    Get.snackbar(
      'تم',
      'تم تحديد جميع الإشعارات كمقروءة',
      snackPosition: SnackPosition.BOTTOM,
    );
  }

  void onNotificationTap(NotificationItem notification) {
    final index = notifications.indexWhere((n) => n.id == notification.id);
    if (index != -1) {
      notifications[index].isRead = true;
      notifications.refresh();
    }
    
    switch (notification.type) {
      case 'order':
        Get.toNamed('/orders');
        break;
      case 'evaluation_test':
        Get.toNamed(
          '/service-evaluation',
          arguments: {
            'id': '12345',
            'products': [
              {
                'title': 'خدمة تركيب تكييف',
                'provider': 'التقنية الحديثة للتبريد',
              }
            ],
          },
        );
        break;
      case 'promo':
        break;
      default:
        break;
    }
  }
}

class NotificationItem {
  final String id;
  final String title;
  final String message;
  final String type;
  final String time;
  final String date;
  bool isRead;

  NotificationItem({
    required this.id,
    required this.title,
    required this.message,
    required this.type,
    required this.time,
    required this.date,
    required this.isRead,
  });

  factory NotificationItem.fromJson(Map<String, dynamic> json) {
    return NotificationItem(
      id: json['id'] ?? '',
      title: json['title'] ?? '',
      message: json['message'] ?? '',
      type: json['type'] ?? 'general',
      time: json['time'] ?? '',
      date: json['date'] ?? '',
      isRead: json['isRead'] ?? false,
    );
  }
}
