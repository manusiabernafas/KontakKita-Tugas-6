import 'package:get/get.dart';

import '../modules/detail_item/detail_item_view.dart';
import '../modules/home/home_view.dart';
import '../modules/list_item/list_item_binding.dart';
import '../modules/list_item/list_item_view.dart';
import '../modules/settings/settings_controller.dart';
import '../modules/settings/settings_view.dart';
import 'app_routes.dart';

/// Konfigurasi GetPage untuk seluruh route, transisi halaman, dan bindings GetX.
class AppPages {
  AppPages._();

  static const String initial = Routes.HOME;

  static final List<GetPage<dynamic>> routes = [
    GetPage(
      name: Routes.HOME,
      page: () => const HomeView(),
    ),
    GetPage(
      name: Routes.LIST_ITEM,
      page: () => const ListItemView(),
      binding: ListItemBinding(),
      transition: Transition.rightToLeft,
      transitionDuration: const Duration(milliseconds: 300),
    ),
    GetPage(
      name: Routes.DETAIL_ITEM,
      page: () => const DetailItemView(),
      transition: Transition.zoom,
      transitionDuration: const Duration(milliseconds: 300),
    ),
    GetPage(
      name: Routes.SETTINGS,
      page: () => const SettingsView(),
      binding: BindingsBuilder(() {
        Get.lazyPut<SettingsController>(() => SettingsController());
      }),
      transition: Transition.fadeIn,
      transitionDuration: const Duration(milliseconds: 300),
    ),
  ];
}
