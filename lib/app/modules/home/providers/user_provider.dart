import 'package:get/get.dart';
import 'package:user_get_it/app/data/api_provider.dart';

class UserProvider extends ApiProvider {

 

  Future<Response> getUser() {
    return get('users',);
  }

  }
