import 'package:expenses_tracker/data/data.dart';

int getTotalBalance() {
  return transactionData.fold<int>(0, (sum, item) {
    final amount = item['totalAmount'] as int;
    return sum + amount;
  });
}

int getTotalIncome() {
  return transactionData
      .where((x) => (x['totalAmount'] as int) > 0)
      .fold<int>(0, (sum, item) => sum + (item['totalAmount'] as int));
}

int getTotalExpenses() {
  return transactionData
      .where((x) => (x['totalAmount'] as int) < 0)
      .fold<int>(0, (sum, item) => sum + (item['totalAmount'] as int));
}

