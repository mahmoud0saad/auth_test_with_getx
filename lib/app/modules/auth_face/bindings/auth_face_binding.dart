import 'package:get/get.dart';

import '../controllers/auth_face_controller.dart';

class AuthFaceBinding extends Bindings {
  @override
  void dependencies() {
    Get.lazyPut<AuthFaceController>(
      () => AuthFaceController(),
    );
  }
}
