import 'dart:math';

import 'package:expenses_tracker/components/icon_data_widget.dart';
import 'package:expenses_tracker/utils/format_rupiah.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

class HomeCardWidget extends StatelessWidget {
  final int totalBalance;
  final int income;
  final int expenses;
  const HomeCardWidget({
    super.key,
    required this.income,
    required this.expenses,
    required this.totalBalance,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: EdgeInsets.symmetric(horizontal: 20.sp, vertical: 25.sp),
      width: MediaQuery.of(context).size.width,
      height: MediaQuery.of(context).size.width / 2,
      decoration: BoxDecoration(
        gradient: LinearGradient(
          colors: [
            Theme.of(context).colorScheme.primary,
            Theme.of(context).colorScheme.secondary,
            Theme.of(context).colorScheme.tertiary,
          ],
          transform: GradientRotation(pi / 4),
        ),
        borderRadius: BorderRadius.circular(20.sp),
        boxShadow: [
          BoxShadow(
            color: Colors.black12,
            blurRadius: 5.sp,
            offset: Offset(2 .sp, 5.sp),
          ),
        ],
      ),
      child: Column(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Text(
            'Total Balance',
            style: TextStyle(fontSize: 16.sp, color: Colors.white70),
          ),
          SizedBox(height: 10.h),
          Text(
            formatRupiah(totalBalance),
            style: TextStyle(
              fontSize: 32.sp,
              fontWeight: FontWeight.w600,
              color: Colors.white,
            ),
          ),
          SizedBox(height: 10.h),
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              IconDataWidget(
                icon: Icon(
                  Icons.arrow_downward,
                  color: Colors.lightGreenAccent.shade400,
                  size: 15.sp,
                  weight: 700,
                  grade: 200,
                ),
                label: "Income",
                amount: formatRupiah(income),
              ),
              IconDataWidget(
                icon: Icon(
                  Icons.arrow_upward,
                  color: Colors.redAccent.shade400,
                  size: 15.sp,
                  weight: 700,
                  grade: 200,
                ),
                label: "Expenses",
                amount: formatRupiah(expenses),
              ),
            ],
          ),
        ],
      ),
    );
  }
}
