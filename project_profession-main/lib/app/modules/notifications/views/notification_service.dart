import 'package:firebase_messaging/firebase_messaging.dart';
import 'package:flutter_local_notifications/flutter_local_notifications.dart';
import 'package:google_api_availability/google_api_availability.dart';

class NotificationService {
  static final FirebaseMessaging _messaging = FirebaseMessaging.instance;
  static final FlutterLocalNotificationsPlugin _localNotifications =
  FlutterLocalNotificationsPlugin();

  static Future<void> init() async {
    // طلب إذن الإشعارات
    NotificationSettings settings = await _messaging.requestPermission(
      alert: true,
      badge: true,
      sound: true,
    );
    print("User granted permission: ${settings.authorizationStatus}");

    // تهيئة flutter_local_notifications
    const androidSettings = AndroidInitializationSettings('@mipmap/ic_launcher');
    const initSettings = InitializationSettings(android: androidSettings);
    await _localNotifications.initialize(initSettings);

    // تحقق من توفر Google Play Services قبل طلب التوكن
    final playServicesAvailability = await GoogleApiAvailability.instance
        .checkGooglePlayServicesAvailability();

    if (playServicesAvailability == GooglePlayServicesAvailability.success) {
      if (settings.authorizationStatus == AuthorizationStatus.authorized ||
          settings.authorizationStatus == AuthorizationStatus.provisional) {
        try {
          String? token = await _messaging.getToken();
          print("✅ FCM Token: $token");

          // الاستماع لتحديث التوكن
          _messaging.onTokenRefresh.listen((newToken) {
            print("🔄 Token refreshed: $newToken");
          });
        } catch (e) {
          print("⚠️ فشل الحصول على FCM token: $e");
        }
      }
    } else {
      print("⚠️ Google Play Services غير متوفرة على هذا الجهاز. التوكن لن يعمل.");
    }

    // استقبال الإشعارات أثناء foreground
    FirebaseMessaging.onMessage.listen((RemoteMessage message) {
      print('📥 رسالة FCM أثناء foreground');
      if (message.notification != null) {
        showLocalNotification(
          title: message.notification!.title ?? 'بدون عنوان',
          body: message.notification!.body ?? 'بدون محتوى',
        );
      }
    });

    // عند الضغط على الإشعار
    FirebaseMessaging.onMessageOpenedApp.listen((RemoteMessage message) {
      print('👆 المستخدم ضغط على الإشعار');
    });
  }

  static Future<void> showLocalNotification({
    required String title,
    required String body,
  }) async {
    const androidDetails = AndroidNotificationDetails(
      'channelId',
      'channelName',
      channelDescription: 'وصف القناة',
      importance: Importance.max,
      priority: Priority.high,
      icon: '@mipmap/ic_launcher',
    );
    const notificationDetails = NotificationDetails(android: androidDetails);
    await _localNotifications.show(0, title, body, notificationDetails);
  }
}
