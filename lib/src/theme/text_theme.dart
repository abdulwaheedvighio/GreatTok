import 'package:flutter/material.dart';
import 'package:great_oak/src/constants/app_text_style.dart';
import 'package:great_oak/src/constants/colors.dart';

class TextThemes {
  static final light = TextTheme(
    headlineLarge: AppTextStyles.bold32(color: AppColors.deepBlue), // old headline1
    headlineMedium: AppTextStyles.bold24(color: AppColors.deepBlue), // old headline2
    bodyLarge: AppTextStyles.regular16(color: AppColors.deepBlue), // old bodyText1
    bodyMedium: AppTextStyles.regular14(color: AppColors.deepBlue), // old bodyText2
    labelLarge: AppTextStyles.buttonText(), // old button
  );

  static final dark = TextTheme(
    headlineLarge: AppTextStyles.bold32(color: AppColors.lightBackground),
    headlineMedium: AppTextStyles.bold24(color: AppColors.lightBackground),
    bodyLarge: AppTextStyles.regular16(color: AppColors.lightBackground),
    bodyMedium: AppTextStyles.regular14(color: AppColors.lightBackground),
    labelLarge: AppTextStyles.buttonText(),
  );
}
