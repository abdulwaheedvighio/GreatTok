import 'package:flutter/material.dart';
import 'package:great_oak/src/constants/colors.dart';
import 'package:great_oak/src/theme/app_bar_theme.dart';
import 'package:great_oak/src/theme/bottom_sheet_theme.dart';
import 'package:great_oak/src/theme/divider_theme.dart';
import 'package:great_oak/src/theme/fab_Theme.dart';
import 'package:great_oak/src/theme/text_theme.dart';


class AppThemes {
  static final lightTheme = ThemeData(
    brightness: Brightness.light,
    primaryColor: AppColors.primaryBlue,
    scaffoldBackgroundColor: AppColors.lightBackground,
    fontFamily: 'Roboto',
    appBarTheme: AppBarThemes.light,
    bottomSheetTheme: BottomSheetThemes.light,
    floatingActionButtonTheme: FABThemes.light,
    textTheme: TextThemes.light,
    dividerTheme: DividerThemes.light,
    iconTheme: IconThemeData(color: AppColors.deepBlue),
  );

  static final darkTheme = ThemeData(
    brightness: Brightness.dark,
    primaryColor: AppColors.accentBlue,
    scaffoldBackgroundColor: AppColors.darkBackground,
    fontFamily: 'Roboto',
    appBarTheme: AppBarThemes.dark,
    bottomSheetTheme: BottomSheetThemes.dark,
    floatingActionButtonTheme: FABThemes.dark,
    textTheme: TextThemes.dark,
    dividerTheme: DividerThemes.dark,
    iconTheme: IconThemeData(color: AppColors.lightBackground),
  );
}
