import 'package:flutter/material.dart';
import 'package:great_oak/src/constants/app_text_style.dart';
import 'package:great_oak/src/constants/colors.dart';


class AppBarThemes {
  // Light AppBar
  static final light = AppBarTheme(
    backgroundColor: AppColors.primaryBlue,
    elevation: 4,
    centerTitle: true,
    iconTheme: IconThemeData(color: AppColors.lightBackground),
    titleTextStyle: TextStyle(
      fontFamily: AppTextStyles.fontFamily,
      fontSize: 20,
      fontWeight: FontWeight.bold,
      color: AppColors.lightBackground,
    ),
  );

  // Dark AppBar
  static final dark = AppBarTheme(
    backgroundColor: AppColors.deepBlue,
    elevation: 0,
    centerTitle: true,
    iconTheme: IconThemeData(color: AppColors.lightBackground),
    titleTextStyle: TextStyle(
      fontFamily: AppTextStyles.fontFamily,
      fontSize: 20,
      fontWeight: FontWeight.bold,
      color: AppColors.lightBackground,
    ),
  );
}
