import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

class HomeTopBarWidget extends StatelessWidget {
  final String userName;
  final VoidCallback onSettingsPressed;
  const HomeTopBarWidget({
    super.key,
    required this.userName,
    required this.onSettingsPressed,
  });

  @override
  Widget build(BuildContext context) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: [
        Row(
          children: [
            Stack(
              alignment: Alignment.center,
              children: [
                Container(
                  width: 50.w,
                  height: 50.h,
                  decoration: BoxDecoration(
                    color: Color.fromARGB(255, 255, 215, 39),
                    shape: BoxShape.circle,
                  ),
                ),
                Icon(
                  CupertinoIcons.person_fill,
                  size: 30.sp,
                  color: Color.fromARGB(255, 180, 153, 34),
                ),
              ],
            ),
            SizedBox(width: 12.w),
            Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  'Welcome!',
                  style: TextStyle(
                    fontSize: 14.sp,
                    fontWeight: FontWeight.w500,
                    color: Theme.of(context).colorScheme.outline,
                  ),
                ),
                Text(
                  userName,
                  style: TextStyle(
                    fontSize: 18.sp,
                    fontWeight: FontWeight.w700,
                  ),
                ),
              ],
            ),
          ],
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
