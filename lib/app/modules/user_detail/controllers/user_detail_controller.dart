import 'package:get/get.dart';
import 'package:user_get_it/app/data/models/user_model.dart';
import 'package:user_get_it/app/modules/user_detail/providers/user_detail_provider.dart';

class UserDetailController extends GetxController {
  UserDetailProvider userDetailProvider;
  UserDetailController(this.userId, this.userDetailProvider);
  String userId;
  UserModel? userModel;
  @override
  void onInit() {
    super.onInit();
    userDetailProvider.getUserDetail(userId).then((value) {
      userModel = value;
      update();
    });
  }

  @override
  void onReady() {
    super.onReady();
  }

  @override
  void onClose() {
    super.onClose();
  }
}
