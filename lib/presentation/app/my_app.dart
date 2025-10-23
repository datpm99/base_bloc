import 'package:base_bloc/core/constants/app_constant.dart';
import 'package:base_bloc/presentation/app/root_widget.dart';
import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import '/core/injections.dart';
import '/presentation/login/bloc/login_bloc.dart';
import '/routes/app_router.dart';

class MyApp extends StatefulWidget {
  const MyApp({super.key});

  @override
  State<MyApp> createState() => _MyAppState();
}

class _MyAppState extends State<MyApp> {
  @override
  Widget build(BuildContext context) {
    return MultiBlocProvider(
      providers: [BlocProvider(create: (_) => getIt<LoginBloc>())],
      child: MaterialApp.router(
        title: AppConstant.appName,
        debugShowCheckedModeBanner: false,
        localizationsDelegates: context.localizationDelegates,
        supportedLocales: context.supportedLocales,
        locale: context.locale,
        routerConfig: AppRouter().config(),
        builder: MyRootWidget.builder,
        theme: lightTheme,
        darkTheme: darkTheme,
      ),
    );
  }
}
