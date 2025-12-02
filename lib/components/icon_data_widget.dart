import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

class IconDataWidget extends StatelessWidget {
  final Icon icon;
  final String label;
  final String amount;

  const IconDataWidget({
    required this.icon,
    required this.label, 
    required this.amount,
    super.key
    });

  @override
  Widget build(BuildContext context) {
    return Row(
      children: [
        Container(
          width: 25.w,
          height: 25.h,
          decoration: BoxDecoration(
            color: Colors.white24,
            shape: BoxShape.circle,
          ),
          child: Center(
            child: icon,
          ),
        ),
        SizedBox(width: 10.0.w),
        Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              label,
              style: TextStyle(
                fontSize: 10.0.sp,
                color: Colors.white,
                fontWeight: FontWeight.w400,
              ),
            ),
            Text(
              amount,
              style: TextStyle(
                fontSize: 14.0.sp,
                color: Colors.white,
                fontWeight: FontWeight.w600,
              ),
            ),
          ],
        ),
      ],
    );
  }
}