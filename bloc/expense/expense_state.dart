part of 'expense_bloc.dart';


sealed class ExpenseState {}

final class ExpenseInitial extends ExpenseState {
}

final class ExpenseLoading extends ExpenseState {}

final class ExpenseLoaded extends ExpenseState {
  final List<Expense> expenses;
  ExpenseLoaded(this.expenses);
}


