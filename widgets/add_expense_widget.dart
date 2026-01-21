import 'package:flutter/material.dart';
import 'package:font_awesome_flutter/font_awesome_flutter.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:monee/bloc/expense/expense_bloc.dart';
import 'package:monee/models/expense.dart';
import 'package:intl/intl.dart';

class AddExpenseWidget extends StatelessWidget {
  AddExpenseWidget({super.key});

  final TextEditingController titleEditingController = TextEditingController();
  final TextEditingController amountEditingController = TextEditingController();
  int idExpense = 0;

  @override
  Widget build(BuildContext context) {
    return BlocBuilder<ExpenseBloc, ExpenseState>(
      builder: (context, state) {
        return Dialog(
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadiusGeometry.circular(20),
          ),

          child: Padding(
            padding: EdgeInsets.all(20),
            child: Column(
              mainAxisSize: MainAxisSize.min,
              children: [
                Text(
                  "Add Expense",
                  style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
                ),
                TextField(
                  controller: titleEditingController,
                  decoration: InputDecoration(
                    labelText: "Title",
                    floatingLabelBehavior: FloatingLabelBehavior.always,
                    border: OutlineInputBorder(
                      borderRadius: BorderRadius.circular(12),
                    ),
                  ),
                ),
                SizedBox(height: 20),
                TextField(
                  controller: amountEditingController,
                  decoration: InputDecoration(
                    labelText: "Amount",
                    floatingLabelBehavior: FloatingLabelBehavior.always,
                    border: OutlineInputBorder(
                      borderRadius: BorderRadius.circular(12),
                    ),
                  ),
                ),
                SizedBox(height: 20),
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Expanded(
                      child: ElevatedButton(
                        onPressed: () {
                          final title = titleEditingController.text;
                          final amount = double.tryParse(
                            amountEditingController.text,
                          );
                          if (title.isEmpty || amount == null) {
                            return;
                          }
                          final date = DateFormat('dd/MM/yyyy').format(DateTime.now());
                          final isPositive = true;
                          final expense = Expense(
                            title: title,
                            amount: amount,
                            date: date,
                            isPositive: isPositive,
                          );
                          context.read<ExpenseBloc>().add(AddExpense(expense));
                        },
                        style: ElevatedButton.styleFrom(
                          backgroundColor: Colors.green,
                        ),
                        child: Row(
                          children: [
                            Container(
                              decoration: BoxDecoration(
                                borderRadius: BorderRadius.circular(8),
                              ),
                              child: Icon(
                                FontAwesomeIcons.arrowDown,
                                size: 20,
                                color: Colors.black,
                              ),
                            ),
                          ],
                        ),
                      ),
                    ),
                    SizedBox(width: 20),
                    Expanded(
                      child: ElevatedButton(
                        onPressed: () {
                          final title = titleEditingController.text;
                          final amount = double.tryParse(
                            amountEditingController.text,
                          );
                          if (title.isEmpty || amount == null) {
                            return;
                          }
                          final date = DateFormat('dd/MM/yyyy').format(DateTime.now());
                          final isPositive = false;
                          final expense = Expense(
                            title: title,
                            amount: amount,
                            date: date,
                            isPositive: isPositive,
                          );
                          context.read<ExpenseBloc>().add(AddExpense(expense));
                        },
                        style: ElevatedButton.styleFrom(
                          backgroundColor: Colors.red,
                        ),
                        child: Row(
                          children: [
                            Container(
                              decoration: BoxDecoration(
                                borderRadius: BorderRadius.circular(8),
                              ),
                              child: Icon(
                                FontAwesomeIcons.arrowUp,
                                size: 20,
                                color: Colors.black,
                              ),
                            ),
                          ],
                        ),
                      ),
                    ),
                  ],
                ),
              ],
            ),
          ),
        );
      },
    );
  }
}
