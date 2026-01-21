import 'package:hive/hive.dart';
part 'expense.g.dart';

@HiveType(typeId: 0)
class Expense extends HiveObject{

  @HiveField(0)
  final String title;

  @HiveField(1)
  final double amount;

  @HiveField(2)
  final bool isPositive;

  @HiveField(3)
  final String date;

  Expense({
    required this.title,
    required this.amount,
    required this.date,
    required this.isPositive,
  });
}
