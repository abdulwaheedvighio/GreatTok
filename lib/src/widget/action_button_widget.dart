import 'package:flutter/material.dart';
import 'package:great_oak/src/constants/colors.dart';
import 'package:great_oak/src/widget/custom_text_widget.dart';

class ActionButton extends StatelessWidget {
  final IconData icon;
  final String label;
  final VoidCallback? onTab;
  final Color? iconColor;
  final Color? borderColor;
  final Color? textColor;

  const ActionButton({
    required this.icon,
    required this.label, this.onTab, this.iconColor, this.borderColor, this.textColor,
  });

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        GestureDetector(
          onTap: onTab,
          child: Container(
            padding: EdgeInsets.all(8),
            decoration:BoxDecoration(
                border: Border.all(
                  color: borderColor ?? AppColors.lightBackground,
                  width: 1,
                ),
                borderRadius: BorderRadius.circular(30)
            ),
            child: Icon(
              icon,
              color: iconColor?? Colors.white,
              size: 20,
            ),
          ),
        ),
        const SizedBox(height: 4),
        CustomTextWidget(
          text:  label,
            color: textColor ?? Colors.white,
            fontSize: 12,
        ),
      ],
    );
  }
}
