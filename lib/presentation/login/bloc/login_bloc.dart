import 'package:base_bloc/core/enums/view_status.dart';
import 'package:base_bloc/core/injections.dart';
import 'package:base_bloc/domain/repositories/auth_repository.dart';
import 'package:equatable/equatable.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

part 'login_event.dart';
part 'login_state.dart';

class LoginBloc extends Bloc<LoginEvent, LoginState> {
  LoginBloc() : super(const LoginState()) {
    on<SubmitLoginEvent>(_submitLogin);
    on<ChangeLanguageEvent>(_changeLanguage);
  }

  void _submitLogin(SubmitLoginEvent event, Emitter<LoginState> emit) async {
    emit(state.copyWith(viewStatus: ViewStatus.loading));
    final result = await getIt<AuthRepository>().login(
      event.username,
      event.password,
    );

    emit(state.copyWith(viewStatus: ViewStatus.done));
  }

  void _changeLanguage(ChangeLanguageEvent event, Emitter<LoginState> emit) {
    emit(state.copyWith(language: event.language));
  }
}
