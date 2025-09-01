import 'package:get/get.dart';
import 'package:user_get_it/app/modules/user_detail/providers/user_detail_provider.dart';

import '../controllers/user_detail_controller.dart';

class UserDetailBinding extends Bindings {
  @override
  void dependencies() {
       final userId = Get.arguments as String;
    Get.lazyPut<UserDetailController>(
      () => UserDetailController(userId,Get.put<UserDetailProvider>(UserDetailProvider())),
    );
  }
}
