import 'package:get/get.dart';
import 'package:user_get_it/app/data/api_provider.dart';

class ApiProvider extends GetConnect {
  @override
  void onInit() {
    httpClient.baseUrl = 'https://api.github.com';
  }
}
