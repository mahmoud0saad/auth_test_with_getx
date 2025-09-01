import 'package:get/get.dart';
import 'package:user_get_it/app/data/api_provider.dart';
import 'package:user_get_it/app/data/models/user_model.dart';

class UserListProvider extends ApiProvider {

  Future<List<UserModel>> getUsers() async {
    final response = await get('/users');
    if (response.status.hasError) {
      throw Exception('Failed to load users');
    }
    return (response.body as List).map((user) => UserModel.fromJson(user)).toList();
  }

}
