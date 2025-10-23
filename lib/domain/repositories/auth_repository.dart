import 'package:base_bloc/data/models/user_model.dart';

abstract class AuthRepository {
  Future<UserModel> login(String email, String password);
}
