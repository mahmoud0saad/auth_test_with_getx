import 'package:get/get.dart';
import 'package:user_get_it/app/data/models/user_model.dart';
import 'package:user_get_it/app/modules/list/providers/user_list_provider.dart';

class ListController extends GetxController {
  UserListProvider userListProvider;
  ListController(this.userListProvider);
  var users = <UserModel>[].obs;
  @override
  void onInit() {
    super.onInit();
    getUsers();
  }

  void getUsers() async {
    try {
      users.value = await userListProvider.getUsers();
    } catch (e) {
      print("mano e$e");
    }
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
