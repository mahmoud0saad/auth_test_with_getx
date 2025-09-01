import 'package:get/get.dart';
import 'package:user_get_it/app/data/api_provider.dart';
import 'package:user_get_it/app/modules/home/providers/user_provider.dart';

import '../controllers/home_controller.dart';

class HomeBinding extends Bindings {
  @override
  void dependencies() {
    Get.lazyPut<HomeController>(
      () => HomeController(userProvider: Get.put<UserProvider>(UserProvider())),
    );
  }
}
