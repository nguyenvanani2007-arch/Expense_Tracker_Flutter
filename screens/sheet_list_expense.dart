import 'package:flutter/material.dart';
import 'package:font_awesome_flutter/font_awesome_flutter.dart';
import 'package:monee/bloc/expense/expense_bloc.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

class SheetListExpense extends StatelessWidget {
  const SheetListExpense({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text("Expense List",style: TextStyle(fontSize: 20),),
        leading: IconButton(
          icon: Icon(Icons.arrow_back),
          onPressed: ()=>Navigator.pop(context),
        ),
      ),
      body: BlocBuilder<ExpenseBloc, ExpenseState>(
        builder: (context, state) {
          if (state is ExpenseLoaded) {
            return ListView.builder(
              itemCount: state.expenses.length,
              itemBuilder: (context, index) {
                final expense = state.expenses[index];
                return ExpenseItems(
                  icon: expense.isPositive
                      ? FontAwesomeIcons.arrowDown
                      : FontAwesomeIcons.arrowUp,
                  title: expense.title,
                  date: expense.date,
                  amount: expense.amount,
                  isPositive: expense.isPositive,
                );
              },
              
            );
          }
          return Center(child: CircularProgressIndicator());
        },
      ),
    );
  }
}

class ExpenseItems extends StatelessWidget {
  final IconData icon;
  final String title;
  final String date;
  final double amount;
  final bool isPositive;
  const ExpenseItems({
    super.key,
    required this.icon,
    required this.title,
    required this.date,
    required this.amount,
    required this.isPositive,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(15),
        boxShadow: [
          BoxShadow(
            color: Colors.grey.withOpacity(0.1),
            blurRadius: 10,
            offset: Offset(0, 5),
          ),
        ],
      ),
      child: Row(
        children: [
          Container(
            padding: EdgeInsets.all(12),
            margin: EdgeInsets.all(10),
            decoration: BoxDecoration(
              color: Colors.black.withOpacity(0.1),
              borderRadius: BorderRadius.circular(12),
            ),
            child: Icon(icon, size: 24),
          ),
          SizedBox(width: 15),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  title,
                  style: TextStyle(fontSize: 23, fontWeight: FontWeight.normal),
                ),
                SizedBox(height: 1),
                Text(date, style: TextStyle(fontSize: 13)),
              ],
            ),
          ),
          Text(
            amount.toString(),
            style: TextStyle(
              color: isPositive ? Colors.green : Colors.red,
              fontSize: 20,
              fontWeight: FontWeight.bold,
            ),
          ),
        ],
      ),
    );
  }
}
