import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

class StatTopBar extends StatelessWidget {
  final VoidCallback? onSettingsPressed;
  const StatTopBar({super.key, required this.onSettingsPressed});

  @override
  Widget build(BuildContext context) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: [
        Text(
          'Transactions',
          style: TextStyle(
            fontSize: 20.sp,
            color: Theme.of(context).colorScheme.onBackground,
            fontWeight: FontWeight.w700,
          ),
        ),
        Container(
          decoration: BoxDecoration(
            color: Colors.white,
            borderRadius: BorderRadius.circular(12.sp),
          ),
          child: IconButton(
            onPressed: () {},
            icon: Icon(CupertinoIcons.settings_solid),
          ),
        ),
      ],
    );
  }
}
