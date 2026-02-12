import 'package:flutter/material.dart';
import 'package:great_oak/src/constants/colors.dart';
import 'package:pinput/pinput.dart';

class CustomPinputWidget extends StatelessWidget {
  final TextEditingController controller;
  final void Function(String)? onCompleted;

  const CustomPinputWidget({
    super.key,
    required this.controller,
    this.onCompleted,
  });

  @override
  Widget build(BuildContext context) {
    final defaultPinTheme = PinTheme(
      width: 60,
      height: 60,
      textStyle: const TextStyle(
        fontSize: 20,
        color: Colors.white,
        fontWeight: FontWeight.w600,
      ),
      decoration: BoxDecoration(
        color: AppColors.darkCard, // ✅ darkCard used
        borderRadius: BorderRadius.circular(10),
      ),
    );

    return Pinput(
      controller: controller,
      length: 4,
      defaultPinTheme: defaultPinTheme,
      focusedPinTheme: defaultPinTheme.copyWith(
        decoration: BoxDecoration(
          color: AppColors.darkCard,
          borderRadius: BorderRadius.circular(12),
          border: Border.all(
            color: AppColors.primaryPink,
            width: 1.5,
          ),
        ),
      ),
      submittedPinTheme: defaultPinTheme,
      onCompleted: onCompleted,
    );
  }
}
