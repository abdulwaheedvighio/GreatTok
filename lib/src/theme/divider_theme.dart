import 'package:flutter/material.dart';
import 'package:great_oak/src/constants/colors.dart';

class DividerThemes {
  static final light = DividerThemeData(
    color: AppColors.deepBlue.withOpacity(0.2),
    thickness: 1,
  );

  static final dark = DividerThemeData(
    color: AppColors.lightBackground.withOpacity(0.2),
    thickness: 1,
  );
}
