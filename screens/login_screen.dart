import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:monee/bloc/Auth/bloc/auth_bloc.dart';
import 'package:monee/bloc/login/bloc/login_bloc.dart';

class LoginScreen extends StatelessWidget {
  const LoginScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: BlocListener<LoginBloc, LoginState>(
        listener: (context, state) {
          if (state is LoginSuccess) {
            print("Login success! Triggering AuthBloc..."); // Debug
            // Khi login thành công, trigger AuthBloc
            context.read<AuthBloc>().add(LoggedIn());
          }
        },
        child: Padding(
          padding: EdgeInsets.all(15),
          child: Column(
            children: [
              Padding(
                padding: EdgeInsets.only(
                  top: 15,
                  bottom: 15,
                  right: 15,
                  left: 15,
                ),
                child: Text(
                  "Welcome back! Glad to see you again",
                  style: TextStyle(
                    fontSize: 35,
                    fontWeight: FontWeight.bold,
                    color: Color.fromARGB(200, 0, 121, 111),
                  ),
                ),
              ),
              SizedBox(height: 10),
              Container(
                padding: EdgeInsets.only(right: 15, left: 15),
                child: Column(
                  children: [
                    SizedBox(
                      width: 365,
                      height: 61,
                      child: TextField(
                        onChanged: (value) {
                          context.read<LoginBloc>().add(LoginEmail(value));
                        },
                        decoration: InputDecoration(
                          labelText: "Enter your email",
                          floatingLabelBehavior: FloatingLabelBehavior.never,
                          border: OutlineInputBorder(
                            borderRadius: BorderRadius.circular(10),
                          ),
                        ),
                      ),
                    ),
                    SizedBox(height: 15),
                    SizedBox(
                      width: 365,
                      height: 61,
                      child: TextField(
                        onChanged: (value) {
                          context.read<LoginBloc>().add(LoginPassword(value));
                        },
                        obscureText: false,
                        decoration: InputDecoration(
                          labelText: "Enter your password",
                          floatingLabelBehavior: FloatingLabelBehavior.never,
                          border: OutlineInputBorder(
                            borderRadius: BorderRadius.circular(10),
                          ),
                        ),
                      ),
                    ),
                    SizedBox(height: 20),
                    ElevatedButton(
                      onPressed: () {
                        context.read<LoginBloc>().add(LoginSubmitted());
                      },
                      style: ElevatedButton.styleFrom(
                        backgroundColor: Color.fromARGB(200, 0, 121, 111),
                        minimumSize: Size(365, 61),
                        shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(10),
                        ),
                      ),
                      child: Text(
                        "Login",
                        style: TextStyle(fontSize: 20, color: Colors.white),
                      ),
                    ),
                  ],
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}