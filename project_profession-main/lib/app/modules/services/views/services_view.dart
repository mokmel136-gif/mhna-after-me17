import 'package:flutter/material.dart';
import 'package:get/get.dart';
import '../../../core/resources/color_manager.dart';
import '../../../core/resources/font_manager.dart';
import '../../../core/resources/icon_manager.dart';
import '../../../routes/app_pages.dart';
import '../../favorites/controllers/favorites_service.dart';
import '../controllers/services_controller.dart';
import '../models/service.dart';

class ServicesView extends StatelessWidget {
  ServicesController get controller {
    try {
      return Get.find<ServicesController>();
    } catch (e) {
      return Get.put(ServicesController());
    }
  }
  
  FavoritesService get favoritesController {
    try {
      return Get.find<FavoritesService>();
    } catch (e) {
      return Get.put(FavoritesService());
    }
  }

  const ServicesView({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text('خدمات', style: FontManager.h2_18_700(color: Theme.of(context).colorScheme.onSurface)),
        centerTitle: true,
        backgroundColor: Theme.of(context).scaffoldBackgroundColor,

      ),
      body: SafeArea(
        child: Obx(
              () => GridView.builder(
            gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
              crossAxisCount: 2,
            ),
            itemCount: controller.servicecategoryL.length,
            itemBuilder: (context, index) {
              final it = controller.servicecategoryL[index];

              return InkWell(
                onTap: () {
                  Get.toNamed(
                    Routes.SERVICE_PROVIDERS,
                    arguments: {
                      'categoryId': it.id,
                      'title': it.c_title,
                      'icon': it.c_icon,
                    },
                  );
                },
                child: Padding(
                  padding: const EdgeInsets.all(7),
                  child: Container(
                    decoration: BoxDecoration(
                      color: Theme.of(context).cardColor,
                      borderRadius: BorderRadius.circular(40),
                      border: Border.all(
                        color: ColorManager.primary,
                        width: 1,
                      ),
                      boxShadow: [
                        BoxShadow(
                          color: Colors.black.withOpacity(0.03),
                          blurRadius: 6,
                          offset: const Offset(0, 2),
                        ),
                      ],
                    ),
                    child: Column(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        Icon(
                          IconManager.getIcon(it.c_icon),
                          color: ColorManager.primary[300],
                          size: 44,
                        ),
                        const SizedBox(height: 10),
                        Center(
                          child: Text(
                            it.c_title,
                            style: FontManager.h2_18_700(
                              color: Theme.of(context).textTheme.bodyMedium!.color,
                            ),
                          ),
                        ),
                      ],
                    ),
                  ),
                ),
              );
            },
          ),
        ),
      ),
    );
  }
}

