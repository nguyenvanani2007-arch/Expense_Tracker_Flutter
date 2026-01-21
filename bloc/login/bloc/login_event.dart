part of 'login_bloc.dart';


class LoginEvent {}

class LoginEmail extends LoginEvent {
  final String email;
  LoginEmail(this.email);
}

class LoginPassword extends LoginEvent {
  final String password;
  LoginPassword(this.password);
}

class LoginSubmitted extends LoginEvent {}

