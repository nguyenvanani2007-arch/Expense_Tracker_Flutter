import 'package:bloc/bloc.dart';
import 'package:monee/core/storages/local_storage.dart';
import 'package:monee/models/expense.dart';

part 'expense_event.dart';
part 'expense_state.dart';

class ExpenseBloc extends Bloc<ExpenseEvent, ExpenseState> {

  final ExpenseDataLocalStorage storage;

  ExpenseBloc(this.storage) : super(ExpenseLoading()) {

    on<AddExpense>((event, emit) async {
      await storage.addExpense(event.expense);
      emit(ExpenseLoaded(await storage.getExpense()));
    });

    on<LoadExpense>((event, emit) async {
      emit(ExpenseLoaded(await storage.getExpense()));
    });

  }
}
