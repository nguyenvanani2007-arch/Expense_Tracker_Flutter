import 'package:hive/hive.dart';
import 'package:monee/models/expense.dart';

class ExpenseDataLocalStorage {
  final Box<Expense> box = Hive.box<Expense>('expense');

  Future<List<Expense>> getExpense() async {
    return box.values.toList();
  }

  Future<void> addExpense(Expense expense) async {
    await box.add(expense);
  }
}
