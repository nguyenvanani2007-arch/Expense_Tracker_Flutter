import 'package:fl_chart/fl_chart.dart';
import 'package:flutter/material.dart';
import 'package:hive_flutter/adapters.dart';
import 'package:monee/models/expense.dart';

class ChartScreen extends StatelessWidget {
  final data = Hive.box<Expense>('expense');
  ChartScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text('Expense Analystic'),
        leading: IconButton(
          onPressed: () {
            Navigator.pop(context);
          },
          icon: Icon(Icons.arrow_back),
        ),
      ),
      body: Column(
        children: [
          Text("Analystic", style: TextStyle(fontSize: 20)),
          SizedBox(height: 10),
          ValueListenableBuilder(
            valueListenable: data.listenable(),
            builder: (context, Box<Expense> box, _) {
              final expenseList = box.values.toList();
              for (int i = 0; i < expenseList.length; i++) {
                if (expenseList[i].isPositive == true) {
                  expenseList.removeAt(i);
                }
              }
              return Container(
                height: 200,
                padding: EdgeInsets.all(8),
                child: LineChart(
                  LineChartData(
                    minX: 0,
                    minY: 0,
                    lineBarsData: [
                      LineChartBarData(
                        spots: List.generate(
                          expenseList.length,
                          (index) => FlSpot(
                            index.toDouble(),
                            expenseList[index].amount.toDouble(),
                          ),
                        ),
                        belowBarData: BarAreaData(show: true,color: Colors.red.withOpacity(0.4))
                      ),
                    ],
                    titlesData: FlTitlesData(
                      topTitles: AxisTitles(
                        sideTitles: SideTitles(showTitles: false),
                      ),
                      rightTitles: AxisTitles(
                        sideTitles: SideTitles(showTitles: false),
                      ),
                    ),
                  ),
                ),
              );
            },
          ),
        ],
      ),
    );
  }
}
