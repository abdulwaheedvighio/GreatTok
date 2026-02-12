import 'package:flutter/material.dart';
import 'package:great_oak/src/constants/colors.dart';
import 'package:great_oak/src/widget/custom_text_widget.dart';
import 'package:iconsax/iconsax.dart';

class CustomAppBar extends StatelessWidget implements PreferredSizeWidget {
  final String title;
  final double? fontSize;
  final IconData? leadingIcon;
  final Color? backgroundColor;
  final int? maxLine;
  final List<Widget>? action;

  const CustomAppBar({Key? key, required this.title, this.leadingIcon, this.backgroundColor, this.fontSize, this.maxLine, this.action}) : super(key: key);

  @override
  Widget build(BuildContext context) {

    final isDark = Theme.of(context).brightness == Brightness.dark;

    return AppBar(
      backgroundColor: isDark ? backgroundColor?? AppColors.darkBackground : AppColors.lightBackground,

      elevation: 0,
      leading: IconButton(
        icon:  Icon(leadingIcon ?? Iconsax.arrow_circle_left, size: 25),
        onPressed: () => Navigator.pop(context),
      ),
      title: CustomTextWidget(
        text: title,
        fontSize: fontSize ?? 16,
        fontWeight: FontWeight.w600,
        maxLines: maxLine,
        color: Colors.white,
        textAlign: TextAlign.center,
      ),
      centerTitle: true,
      actions: action,
    );

  }

  // This is required for PreferredSizeWidget
  @override
  Size get preferredSize => const Size.fromHeight(kToolbarHeight);
}