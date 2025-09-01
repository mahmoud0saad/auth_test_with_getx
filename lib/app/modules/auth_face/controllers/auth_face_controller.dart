import 'package:face_recognition_auth/face_recognition_auth.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:get_storage/get_storage.dart';

class AuthFaceController extends GetxController {
  //TODO: Implement AuthFaceController
  final FaceAuthController faceAuthController = Get.put<FaceAuthController>(
    FaceAuthController(),
  );
  final GetStorage box = Get.put<GetStorage>(GetStorage());
  var isAuth = false.obs;
  @override
  Future<void> onInit() async {
    await faceAuthController.initialize();

    super.onInit();
  }

  @override
  void onReady() {
    super.onReady();
  }

  @override
  void onClose() {
    super.onClose();
    faceAuthController.dispose();
  }

  void reset() {
    isAuth.value = false;
  }

  Future<void> startRegistration() async {
    isAuth.value = true;
    faceAuthController.register(
      samples: 4,
      userId: "user_123",
      onProgress: (state) {
        print("User state: ${state}");
      },
      onDone: (user) {
        Get.snackbar(
          "Success", // العنوان
          "User registered!", // الرسالة
          snackPosition: SnackPosition.BOTTOM, // مكان التوست (فوق / تحت)
          backgroundColor: Colors.black87,
          colorText: Colors.white,
          borderRadius: 12,
          margin: const EdgeInsets.all(10),
          duration: const Duration(seconds: 2),
        );
        print("User onDone:user  ${user}");
      },
    );
  }

  Future<void> startLogin() async {
    isAuth.value = true;

    faceAuthController.login(
      onProgress: (state) {
        print("User state: ${state}");
      },
      onDone: (user) {
        Get.snackbar(
          "Success", // العنوان
          "User registered!", // الرسالة
          snackPosition: SnackPosition.BOTTOM, // مكان التوست (فوق / تحت)
          backgroundColor: Colors.black87,
          colorText: Colors.white,
          borderRadius: 12,
          margin: const EdgeInsets.all(10),
          duration: const Duration(seconds: 2),
        );
        print("User onDone:user  ${user}");
      },
    );
  }
}
