import 'package:expenses_tracker/components/home_card_widget.dart';
import 'package:expenses_tracker/components/home_top_bar_widget.dart';
import 'package:expenses_tracker/components/list_tile_transactions.dart';
import 'package:expenses_tracker/data/data.dart';
import 'package:expenses_tracker/utils/count_total_balance.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

class MainScreen extends StatelessWidget {
  const MainScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return SafeArea(
      child: Padding(
        padding: EdgeInsets.only(right: 20.sp, left: 20.sp, top: 20.sp),
        child: Column(
          children: [
            HomeTopBarWidget(userName: "Jane Doe", onSettingsPressed: () {}),
            SizedBox(height: 20.h),
            HomeCardWidget(
              income: getTotalIncome(),
              expenses: getTotalExpenses(),
              totalBalance: getTotalBalance(),
            ),
            SizedBox(height: 30.h),
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Text(
                  'Transactions',
                  style: TextStyle(
                    fontSize: 16.sp,
                    color: Theme.of(context).colorScheme.onBackground,
                    fontWeight: FontWeight.w600,
                  ),
                ),
                GestureDetector(
                  onTap: () {
                    // Handle view all action
                  },
                  child: Text(
                    'View All',
                    style: TextStyle(
                      fontSize: 12.sp,
                      color: Theme.of(context).colorScheme.outline,
                      fontWeight: FontWeight.w400,
                    ),
                  ),
                ),
              ],
            ),
            SizedBox(height: 20.h),
            Expanded(
              child: ListView.builder(
                itemCount: transactionData.length,
                itemBuilder: (context, int index) {
                  final item = transactionData[index];
                  return ListTileTransactions(
                    type: item['type'].toString(), 
                    description: item['description'].toString(), 
                    date: item['date'].toString(), 
                    amount: item['totalAmount'] as int
                  );
                },
              ),
            ),
            // Add more widgets here as needed
          ],
        ),
      ),
    );
  }
}
