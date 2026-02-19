import 'package:firebase_core/firebase_core.dart';
import 'package:flutter/material.dart';
import 'package:project_profession/app/core/services/theme_service.dart';
import 'package:project_profession/app/core/themes/app_theme.dart';
import 'package:intl/date_symbol_data_local.dart';
import 'package:intl/intl.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';
import 'package:get_storage/get_storage.dart';
import 'package:project_profession/app/routes/app_pages.dart';
import 'app/core/bindings/initial_binding.dart';
import 'app/modules/notifications/views/notification_service.dart';
import 'firebase_options.dart';
import 'app/core/messages/messages.dart';

void main() async {
  WidgetsFlutterBinding.ensureInitialized();
  await initializeDateFormatting('ar', null);
  Intl.defaultLocale = 'ar';
  await GetStorage.init();
  await Firebase.initializeApp(
    options: DefaultFirebaseOptions.currentPlatform,
  );
  await NotificationService.init();

  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  // This widget is the root of your application.
  @override
  Widget build(BuildContext context) {
    return ScreenUtilInit(
      designSize: const Size(390, 844),
      minTextAdapt: true,
      builder: (context, child) {
        return GetMaterialApp(
          navigatorKey: navigatorKey,
          debugShowCheckedModeBanner: false,
          theme: AppTheme.light,
          darkTheme: AppTheme.dark,
          themeMode: ThemeService().theme,
          locale: const Locale('ar'),
          fallbackLocale: const Locale('ar'),
          initialRoute: '/splash', // الصفحة الأولى
          initialBinding: InitialBinding(),
          getPages: AppPages.routes,
        );
      },
    );
  }
}
