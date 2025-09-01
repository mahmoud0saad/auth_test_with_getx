import 'package:get/get.dart';
import 'package:user_get_it/app/data/api_provider.dart';
import 'package:user_get_it/app/data/models/user_model.dart';

class UserDetailProvider extends ApiProvider {

 Future<UserModel> getUserDetail(String id) async {
   final response = await get('/users/$id');
   if (response.status.hasError) {
     throw Exception('Failed to load user details');
   }
   return UserModel.fromJson(response.body);
 }
}
