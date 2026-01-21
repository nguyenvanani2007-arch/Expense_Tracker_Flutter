import 'package:bloc/bloc.dart';

part 'login_event.dart';
part 'login_state.dart';

class LoginBloc extends Bloc<LoginEvent, LoginState> {
  String _email = '';
  String _password = '';

  LoginBloc() : super(LoginInitial()) {
    on<LoginEmail>((event, emit) {
      _email = event.email;
    });

    on<LoginPassword>((event, emit) {
      _password = event.password;
    });

    on<LoginSubmitted>((event, emit) {
      if (_email == "1" && _password == "1") {
        emit(LoginSuccess());
      }
    });
  }
}
