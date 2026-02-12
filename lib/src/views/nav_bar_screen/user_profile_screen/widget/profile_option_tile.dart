import 'package:flutter/material.dart';
import 'package:great_oak/src/utils/media_query.dart';
import 'package:iconsax/iconsax.dart';
import 'package:great_oak/src/constants/colors.dart';
import 'package:great_oak/src/widget/custom_text_widget.dart';

class ProfileOptionTile extends StatelessWidget {
  final IconData icon;
  final String title;
  final VoidCallback? onTap;

  const ProfileOptionTile({
    super.key,
    required this.icon,
    required this.title,
    this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    final isDark = Theme.of(context).brightness == Brightness.dark;

    return InkWell(
      onTap: onTap,
      child: Padding(
        padding: EdgeInsets.symmetric(horizontal: screenWidth * 0.040,vertical: screenHeight * 0.010),
        child: Row(
          children: [
            Icon(
              icon,
              size: 22,
              color: isDark
                  ? AppColors.textPrimaryDark
                  : AppColors.textPrimaryLight,
            ),
            const SizedBox(width: 14),
            CustomTextWidget(
              text: title,
              fontSize: 15,
              fontWeight: FontWeight.w500,
            ),
          ],
        ),
      ),
    );
  }
}
