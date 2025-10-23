import 'package:base_bloc/core/injections.dart';
import 'package:base_bloc/data/data_sources/auth_data_source.dart';
import 'package:base_bloc/data/models/user_model.dart';
import 'package:base_bloc/domain/repositories/auth_repository.dart';

class AuthRepositoryImpl implements AuthRepository {
  @override
  Future<UserModel> login(String email, String password) async {
    final result = await getIt<AuthDataSource>().login(email, password);
    return result;
  }
}
