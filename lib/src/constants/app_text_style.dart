import 'package:flutter/material.dart';
import 'package:great_oak/src/constants/colors.dart';

class AppTextStyles {
  static const String fontFamily = 'Roboto';

  // Bold
  static TextStyle bold32({Color? color}) => TextStyle(
    fontFamily: fontFamily,
    fontWeight: FontWeight.bold,
    fontSize: 32,
    color: color ?? AppColors.deepBlue,
  );

  static TextStyle bold24({Color? color,double? fontSize}) => TextStyle(
    fontFamily: fontFamily,
    fontWeight: FontWeight.w700,
    fontSize: fontSize ?? 24,
    color: color ?? AppColors.deepBlue,
  );

  // SemiBold
  static TextStyle semiBold12({Color? color}) => TextStyle(
    fontFamily: fontFamily,
    fontWeight: FontWeight.w600,
    fontSize: 12,
    color: color ?? AppColors.deepBlue,
  );

  // Medium
  static TextStyle medium18({Color? color}) => TextStyle(
    fontFamily: fontFamily,
    fontWeight: FontWeight.w500,
    fontSize: 18,
    color: color ?? AppColors.deepBlue,
  );

  // Regular
  static TextStyle regular16({Color? color}) => TextStyle(
    fontFamily: fontFamily,
    fontWeight: FontWeight.w400,
    fontSize: 16,
    color: color ?? AppColors.deepBlue,
  );

  static TextStyle regular14({Color? color}) => TextStyle(
    fontFamily: fontFamily,
    fontWeight: FontWeight.w400,
    fontSize: 14,
    color: color ?? AppColors.deepBlue,
  );

  static TextStyle regular12({Color? color,FontWeight? fontWeight}) => TextStyle(
    fontFamily: fontFamily,
    fontWeight: fontWeight?? FontWeight.w400,
    fontSize: 12,
    color: color ?? AppColors.deepBlue,
  );

  // Button Text
  static TextStyle buttonText({Color? color}) => TextStyle(
    fontFamily: fontFamily,
    fontWeight: FontWeight.w500,
    fontSize: 16,
    color: color ?? AppColors.lightBackground,
  );
}
