part of 'login_bloc.dart';

abstract class LoginEvent extends Equatable {
  @override
  List<Object?> get props => [];
}

class SubmitLoginEvent extends LoginEvent {
  final String password;
  final String username;

  SubmitLoginEvent({required this.password, required this.username});

  @override
  List<Object?> get props => [password, username];
}

class ChangeLanguageEvent extends LoginEvent {
  final String language;

  ChangeLanguageEvent({required this.language});

  @override
  List<Object?> get props => [language];
}
