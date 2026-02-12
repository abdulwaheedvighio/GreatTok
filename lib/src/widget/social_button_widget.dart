import 'package:flutter/material.dart';
import 'package:great_oak/src/constants/colors.dart';
import 'package:great_oak/src/widget/custom_text_widget.dart';

class SocialButtonWidget extends StatelessWidget {
  final String text;
  final VoidCallback onPressed;
  final double height;
  final double borderRadius;
  final String? image;

  const SocialButtonWidget({
    super.key,
    required this.text,
    required this.onPressed,
    this.height = 52,
    this.borderRadius = 50,
    this.image,
  });

  @override
  Widget build(BuildContext context) {
    final isDark = Theme.of(context).brightness == Brightness.dark;

    return Container(
      width: double.infinity,
      height: height,
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(borderRadius),

        /// 🌈 Premium Soft Glow
        boxShadow: [
          BoxShadow(
            color: AppColors.primaryPink.withOpacity(0.18),
            blurRadius: 28,
            spreadRadius: -14,
            offset: const Offset(0, 0),
          ),
          BoxShadow(
            color: AppColors.primaryBlue.withOpacity(0.14),
            blurRadius: 36,
            spreadRadius: -18,
            offset: const Offset(0, 0),
          ),

          /// 🔽 Subtle Depth
          BoxShadow(
            color: Colors.black.withOpacity(isDark ? 0.12 : 0.08),
            blurRadius: 12,
            offset: const Offset(0, 6),
          ),
        ],
      ),

      child: ElevatedButton(
        style: ElevatedButton.styleFrom(
          backgroundColor:
          isDark ? Colors.white.withOpacity(0.95) : AppColors.lightCard,
          foregroundColor: Colors.black,
          elevation: 0,
          padding: const EdgeInsets.symmetric(horizontal: 18),
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(borderRadius),
            side: BorderSide(
              color: Colors.white.withOpacity(isDark ? 0.35 : 0.6),
              width: 0.8,
            ),
          ),
        ),
        onPressed: onPressed,
        child: Row(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            if (image != null) ...[
              Image.asset(
                image!,
                width: 22,
                height: 22,
              ),
              const SizedBox(width: 12),
            ],
            CustomTextWidget(
              text: text,
              color: AppColors.darkCard,
              fontSize: 15.5,
              fontWeight: FontWeight.w600,
            ),
          ],
        ),
      ),
    );
  }
}
