part of 'login_bloc.dart';

class LoginState extends Equatable {
  final ViewStatus viewStatus;
  final String language;

  const LoginState({
    this.viewStatus = ViewStatus.initial,
    this.language = 'en_US',
  });

  LoginState copyWith({ViewStatus? viewStatus, String? language}) {
    return LoginState(
      viewStatus: viewStatus ?? this.viewStatus,
      language: language ?? this.language,
    );
  }

  @override
  List<Object?> get props => [viewStatus, language];
}
