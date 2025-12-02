import 'package:expenses_tracker/expense_repository.dart';
import 'package:cloud_firestore/cloud_firestore.dart';

class FirebaseExpenseRepo implements ExpenseRepository {

  final categoryCollection = FirebaseFirestore.instance.collection('categories');
  final expenseCollection = FirebaseFirestore.instance.collection('expenses');

  @override
  Future<void> addExpense(Expense expense) async {
    try {
      await expenseCollection.doc().set({
        // 'amount': expense.amount,
        // 'categoryId': expense.categoryId,
        // 'date': expense.date,
        // 'note': expense.note,
      });
    } catch (e) {
      throw Exception('Failed to add expense: $e');
    }
  }

}