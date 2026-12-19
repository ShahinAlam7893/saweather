import 'dart:ui';

import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

abstract final class AppTextStyles {
  static TextStyle temperatureLarge = TextStyle(
    fontSize: 60.sp,
    fontWeight: FontWeight.w500
  );

  static TextStyle headline = TextStyle(
    fontSize: 24.sp,
    fontWeight: FontWeight.w600
  );

  static TextStyle title = TextStyle(
    fontSize: 18.sp,
    fontWeight: FontWeight.w400
  );

  static TextStyle body = TextStyle(
    fontSize: 14.sp,
    fontWeight: FontWeight.w500
  );

  static TextStyle caption = TextStyle(
    fontSize: 12.sp,
    fontWeight: FontWeight.w500
  );
}