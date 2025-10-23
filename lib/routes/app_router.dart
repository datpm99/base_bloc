import 'package:auto_route/auto_route.dart';
import 'package:base_bloc/presentation/home/home_page.dart';
import 'package:base_bloc/presentation/login/login_page.dart';
part 'app_router.gr.dart';

@AutoRouterConfig()
class AppRouter extends RootStackRouter {
  @override
  List<AutoRoute> get routes => [
    AutoRoute(page: LoginRoute.page, path: '/login', initial: true),
    AutoRoute(page: HomeRoute.page, path: '/home'),
  ];
}
