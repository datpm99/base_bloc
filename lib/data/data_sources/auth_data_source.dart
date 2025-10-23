import 'package:base_bloc/data/models/user_model.dart';

class AuthDataSource {
  Future<UserModel> login(String email, String password) async {
    await Future.delayed(Duration(seconds: 1)); // giả lập API
    return UserModel(id: "1", name: "John Doe");
  }
}
