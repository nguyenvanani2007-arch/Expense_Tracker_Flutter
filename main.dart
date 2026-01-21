import 'package:flutter/material.dart';
import 'package:monee/bloc/Auth/bloc/auth_bloc.dart';
import 'package:monee/bloc/expense/expense_bloc.dart';
import 'package:monee/bloc/login/bloc/login_bloc.dart';
import 'package:monee/core/storages/local_storage.dart';
import 'package:monee/models/expense.dart';
import 'package:monee/screens/chart_screen.dart';
import 'package:monee/screens/home_page_screen.dart';
import 'package:monee/screens/login_screen.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:hive_flutter/hive_flutter.dart';
import 'package:path_provider/path_provider.dart';

void main() async {
  WidgetsFlutterBinding.ensureInitialized();

  await Hive.initFlutter();
  Hive.registerAdapter(ExpenseAdapter());
  await Hive.openBox<Expense>('expense');

  runApp(MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MultiBlocProvider(
      providers: [
        BlocProvider(create: (context) => LoginBloc()),
        BlocProvider(create: (context) => ExpenseBloc(ExpenseDataLocalStorage())..add(LoadExpense())),
        BlocProvider(create: (context) => AuthBloc()..add(AppStarted())),
      ],
      child: MaterialApp(
        home: BlocBuilder<AuthBloc, AuthState>(
          builder: (context, state) {
            if (state is AuthAuthenticated) return HomePageScreen();
            return LoginScreen();
          },
        ),
      ),
    );
    // return MaterialApp(home: ChartScreen(),);
  }
}
