import 'package:flutter/material.dart';
import 'package:great_oak/src/constants/colors.dart';

class BottomSheetThemes {
  static final light = BottomSheetThemeData(
    backgroundColor: AppColors.lightBackground,
    shape: RoundedRectangleBorder(
      borderRadius: BorderRadius.vertical(top: Radius.circular(20)),
    ),
  );

  static final dark = BottomSheetThemeData(
    backgroundColor: AppColors.darkBackground,
    shape: RoundedRectangleBorder(
      borderRadius: BorderRadius.vertical(top: Radius.circular(20)),
    ),
  );
}
