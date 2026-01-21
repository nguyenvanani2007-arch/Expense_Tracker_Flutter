part of 'expense_bloc.dart';


class ExpenseEvent {}

class AddExpense extends ExpenseEvent {
  final Expense expense;
  AddExpense(this.expense);
}

class LoadExpense extends ExpenseEvent {}


