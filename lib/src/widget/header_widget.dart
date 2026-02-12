import 'package:flutter/material.dart';
import 'package:great_oak/src/constants/app_images.dart';
import 'package:great_oak/src/constants/app_text_style.dart';
import 'package:great_oak/src/constants/colors.dart';
import 'package:great_oak/src/utils/media_query.dart';
import 'package:great_oak/src/widget/gradient_text_widget.dart';

class HeaderWidget extends StatelessWidget {
  const HeaderWidget({
    super.key,
    required this.isDark, required this.text,
  });

  final bool isDark;
  final String text;

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        Image.asset(
          isDark
              ? AppImages.appLogoLight // dark mode image
              : AppImages.appLogoDark, // light mode image
          width: 130,
          height: 130,
        ),
        GradientText(
          text: "GreatTok",
          gradientColors: [
            AppColors.primaryPink,
            AppColors.accentBlue,
            AppColors.accentBlue
          ],
          style: TextStyle(
              fontSize: 30,
              fontWeight: FontWeight.bold
          ),
        ),
        SizedBox(height: screenHeight * 0.015,),
        Text(
          text,
          textAlign: TextAlign.center,
          style: AppTextStyles.regular14(
            color: isDark ? AppColors.textPrimaryDark : AppColors.textPrimaryLight,
          ),
        ),
      ],
    );
  }
}
