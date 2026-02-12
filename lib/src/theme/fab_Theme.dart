import 'package:flutter/material.dart';
import 'package:great_oak/src/constants/colors.dart';

class FABThemes {
  static final light = FloatingActionButtonThemeData(
    backgroundColor: AppColors.primaryPink,
    foregroundColor: AppColors.lightBackground,
  );

  static final dark = FloatingActionButtonThemeData(
    backgroundColor: AppColors.primaryCyan,
    foregroundColor: AppColors.lightBackground,
  );
}
