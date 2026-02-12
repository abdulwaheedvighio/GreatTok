import 'package:flutter/material.dart';
import 'package:great_oak/src/constants/colors.dart';

class ChipButton extends StatelessWidget {
  final String text;
  final VoidCallback onTap;
  final bool isSelected;
  final double borderRadius;
  final EdgeInsets padding;

  const ChipButton({
    super.key,
    required this.text,
    required this.onTap,
    required this.isSelected,
    this.borderRadius = 30,
    this.padding = const EdgeInsets.symmetric(horizontal: 14, vertical: 8),
  });

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTap,
      child: isSelected
          ? _gradientBorderChip(context)
          : _normalBorderChip(context),
    );
  }

  // 🔥 Selected Chip (Gradient Border)
  Widget _gradientBorderChip(BuildContext context) {
    return Container(
      decoration: BoxDecoration(
        gradient: const LinearGradient(
          colors: [
            Color(0xff6A5AE0),
            Color(0xffF857A6),
          ],
        ),
        borderRadius: BorderRadius.circular(borderRadius),
      ),
      padding: const EdgeInsets.all(1.5),
      child: _innerChip(context),
    );
  }

  // 🧱 Unselected Chip (Solid Border)
  Widget _normalBorderChip(BuildContext context) {
    return Container(
      decoration: BoxDecoration(
        border: Border.all(
          color: AppColors.darkCard, // 👈 unselected border
          width: 1.5,
        ),
        borderRadius: BorderRadius.circular(borderRadius),
      ),
      padding: const EdgeInsets.all(1.5),
      child: _innerChip(context),
    );
  }

  // 🎯 Inner Chip UI
  Widget _innerChip(BuildContext context) {
    return Container(
      padding: padding,
      decoration: BoxDecoration(
        color: Theme.of(context).scaffoldBackgroundColor,
        borderRadius: BorderRadius.circular(borderRadius),
      ),
      child: Text(
        text,
        style: TextStyle(
          fontSize: 13,
          fontWeight: FontWeight.w500,
          color: isSelected
              ? Theme.of(context).colorScheme.primary
              : Theme.of(context).textTheme.bodyMedium?.color,
        ),
      ),
    );
  }
}
