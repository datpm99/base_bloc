import 'package:auto_route/auto_route.dart';
import 'package:base_bloc/core/constants/app_constant.dart';
import 'package:base_bloc/core/injections.dart';
import 'package:base_bloc/presentation/login/widgets/language_dialog.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import '/core/enums/view_status.dart';
import '/core/utils/validators.dart';
import '/widgets/form/text_form_field_widget.dart';
import 'bloc/login_bloc.dart';

@RoutePage()
class LoginPage extends StatefulWidget {
  const LoginPage({super.key});

  @override
  State<LoginPage> createState() => _LoginPageState();
}

class _LoginPageState extends State<LoginPage> {
  final usernameController = TextEditingController();
  final passwordController = TextEditingController();

  @override
  void initState() {
    super.initState();
    WidgetsBinding.instance.addPostFrameCallback((timeStamp) {
      getIt<LoginBloc>().add(
        ChangeLanguageEvent(language: context.locale.toString()),
      );
    });
  }

  @override
  void dispose() {
    usernameController.dispose();
    passwordController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return BlocListener<LoginBloc, LoginState>(
      listener: (context, state) {
        if (state.viewStatus.isDone) {
          context.router.pushPath('/home');
        }
      },
      child: Scaffold(
        appBar: AppBar(
          title: Text(context.tr('login.login_txt')),
          elevation: 0,
        ),
        body: Form(
          child: Builder(
            builder: (context) {
              return Column(
                children: [
                  const SizedBox(height: 10),
                  BlocSelector<LoginBloc, LoginState, String>(
                    selector: (state) => state.language,
                    builder: (context, language) {
                      return Row(
                        mainAxisAlignment: MainAxisAlignment.end,
                        children: [
                          GestureDetector(
                            onTap: () {
                              showDialog(
                                context: context,
                                builder: (context) => LanguageDialog(),
                              );
                            },
                            child: Image.asset(
                              (language == 'vi_VN')
                                  ? 'assets/icons/ic_flag_vn.png'
                                  : 'assets/icons/ic_flag_us.png',
                              width: 28,
                              height: 28,
                            ),
                          ),
                        ],
                      );
                    },
                  ),
                  FlutterLogo(size: 100).pSymmetric(v: 30),
                  TextFormFieldWidget(
                    ctrl: usernameController,
                    hintText: context.tr('login.username'),
                    validator: (val) => Validators.empty(val, 'login.username'),
                  ),
                  const SizedBox(height: 20),
                  TextFormFieldWidget(
                    ctrl: passwordController,
                    hintText: context.tr('login.password'),
                    validator: (val) => Validators.empty(val, 'login.password'),
                    isPassWord: true,
                  ),
                  const SizedBox(height: 20),
                  ElevatedButton(
                    onPressed: () {
                      bool isValid = Form.of(context).validate();
                      if (isValid) {
                        context.read<LoginBloc>().add(
                          SubmitLoginEvent(
                            username: usernameController.text.trim(),
                            password: passwordController.text.trim(),
                          ),
                        );
                      }
                    },
                    child: Text(context.tr('login.login_txt')),
                  ),
                ],
              ).pSymmetric(h: 20);
            },
          ),
        ),
      ),
    );
  }
}
