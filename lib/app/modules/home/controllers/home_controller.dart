import 'package:get/get.dart';
import 'package:user_get_it/app/data/api_provider.dart';
import 'package:user_get_it/app/modules/home/providers/user_provider.dart';

class HomeController extends GetxController {

  final UserProvider userProvider;
  HomeController({required this.userProvider});
  final count = 0.obs;
  @override
  void onInit() {
    super.onInit();
  }
  Future<void> getUsers() async {
   final response= await userProvider.getUser();

  }

  @override
  void onReady() {
    super.onReady();

    // getsController.httpClient.getUrl(Uri.parse('https://jsonplaceholder.typicode.com/posts/1'));
  }

  @override
  void onClose() {
    super.onClose();
  }

  void increment() => count.value++;
}
