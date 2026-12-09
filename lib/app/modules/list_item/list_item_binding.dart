import 'package:get/get.dart';

import 'list_item_controller.dart';

/// Binding untuk halaman ListItemView yang mendaftarkan ListItemController secara lazy.
class ListItemBinding extends Bindings {
  @override
  void dependencies() {
    Get.lazyPut<ListItemController>(() => ListItemController());
  }
}
