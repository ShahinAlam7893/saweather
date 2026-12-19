import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:saweather/app/theme/app_theme.dart';

class HomeLoading extends StatelessWidget {
  const HomeLoading({super.key});

  @override
  Widget build(BuildContext context) {
    Widget box(double h) => Container(
          height: h,
          decoration: BoxDecoration(
            color: context.colors.border,
            borderRadius: BorderRadius.circular(20.r),
          ),
        );

    return Padding(
      padding: EdgeInsets.all(16.w),
      child: Column(
        children: [
          box(48.h),
          SizedBox(height: 16.h),
          box(200.h),
          SizedBox(height: 16.h),
          box(130.h),
          SizedBox(height: 16.h),
          Expanded(child: box(double.infinity)),
        ],
      ),
    );
  }
}