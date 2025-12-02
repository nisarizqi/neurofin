import 'package:expenses_tracker/expense_repository.dart';

abstract class ExpenseRepository {
  
  Future<void> addExpense(Expense expense);

}