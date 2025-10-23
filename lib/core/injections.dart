import 'package:base_bloc/data/data_sources/auth_data_source.dart';
import 'package:base_bloc/data/repositories/auth_repository_impl.dart';
import 'package:base_bloc/domain/repositories/auth_repository.dart';
import 'package:base_bloc/presentation/login/bloc/login_bloc.dart';
import 'package:base_bloc/services/api/api_service.dart';
import 'package:get_it/get_it.dart';

final getIt = GetIt.instance;

void setupInjections() {
  getIt.registerLazySingleton(() => ApiService());

  /// Data source.
  getIt.registerFactory<AuthDataSource>(() => AuthDataSource());

  /// Repository.
  getIt.registerFactory<AuthRepository>(() => AuthRepositoryImpl());

  /// Bloc.
  getIt.registerSingleton<LoginBloc>(LoginBloc());
}
