import 'package:flutter/material.dart';
import 'package:great_oak/src/constants/colors.dart';

class CustomElevatedButtonWidget extends StatelessWidget {
  final String text;
  final VoidCallback onPressed;
  final double height;
  final double? width;
  final double borderRadius;

  /// Gradient colors for dark mode
  final List<Color> darkGradientColors;

  /// Optional stops for gradient
  final List<double>? darkGradientStops;

  const CustomElevatedButtonWidget({
    super.key,
    required this.text,
    required this.onPressed,
    this.height = 52,
    this.borderRadius = 14,
    required this.darkGradientColors,
    this.darkGradientStops, this.width,
  });

  @override
  Widget build(BuildContext context) {
    final isDark = Theme.of(context).brightness == Brightness.dark;

    return SizedBox(
      width: width ?? double.infinity,
      height: height,
      child: Material(
        color: Colors.transparent,
        borderRadius: BorderRadius.circular(borderRadius),
        child: Ink(
          decoration: BoxDecoration(
            color: isDark ? null : AppColors.lightBackground,
            gradient: isDark
                ? LinearGradient(
              colors: darkGradientColors,
              stops: darkGradientStops ?? [0.0, 0.5, 1.0],
            )
                : null,
            borderRadius: BorderRadius.circular(borderRadius),
          ),
          child: InkWell(
            borderRadius: BorderRadius.circular(borderRadius),
            onTap: onPressed,
            child: Center(
              child: Text(
                text,
                style: TextStyle(
                  fontSize: 16,
                  fontWeight: FontWeight.w600,
                  color: isDark ? Colors.white : AppColors.primaryBlue,
                ),
              ),
            ),
          ),
        ),
      ),
    );
  }
}
