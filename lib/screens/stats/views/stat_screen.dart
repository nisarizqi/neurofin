import 'package:expenses_tracker/components/stat_top_bar.dart';
import 'package:expenses_tracker/screens/stats/views/chart.dart';
import 'package:expenses_tracker/utils/format_rupiah.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

class StatScreen extends StatelessWidget {
  const StatScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return SafeArea(
      child: SingleChildScrollView(
        child: Padding(
          padding: EdgeInsets.only(right: 20.sp, left: 20.sp, top: 20.sp),
          child: Column(
            children: [
              StatTopBar(
                onSettingsPressed: () {
                  
                },),
              SizedBox(height: 20.h),
              Container(
                padding: EdgeInsets.all(15.sp),
                width: MediaQuery.of(context).size.width,
                height: MediaQuery.of(context).size.width,
                decoration: BoxDecoration(
                  color: Colors.white,
                  borderRadius: BorderRadius.circular(20.sp),
                  boxShadow: [
                    BoxShadow(
                      color: Colors.black12,
                      blurRadius: 5.sp,
                      offset: Offset(2 .sp, 5.sp),
                    ),
                  ],
                ),
                child: 
                Column(
                  children: [
                    Text(
                      "01 June 2025 - 30 June 2025",
                      style: TextStyle(
                        fontSize: 14.sp,
                        fontWeight: FontWeight.w600,
                        color: Theme.of(context).colorScheme.outline,
                      ),
                    ),
                    SizedBox(height: 5.h),
                    Text(
                      formatRupiah(12500000),
                      style: TextStyle(
                        fontSize: 20.sp,
                        fontWeight: FontWeight.w700,
                        color: Theme.of(context).colorScheme.onBackground,
                      ),
                    ),
                    SizedBox(height: 15.h),
                    Expanded(child: MyChart()),
                  ],
                )
              )
              // Add your statistics widgets here
            ],
          ),
        ),
      ),
    );
  }
}
