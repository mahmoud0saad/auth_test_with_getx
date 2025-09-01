import 'package:get/get.dart';
import 'package:user_get_it/app/modules/list/providers/user_list_provider.dart';

import '../controllers/list_controller.dart';

class ListBinding extends Bindings {
  @override
  void dependencies() {
    Get.lazyPut<ListController>(
      () => ListController(Get.put<UserListProvider>(UserListProvider())),
    );
  }
}
