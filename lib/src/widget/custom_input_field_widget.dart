import 'package:flutter/material.dart';
import 'package:great_oak/src/constants/colors.dart';
import 'package:great_oak/src/utils/media_query.dart';

class CustomInputFieldWidget extends StatelessWidget {
  final TextEditingController controller;
  final String hintText;
  final IconData? prefixIcon;
  final bool obscureText;
  final bool readOnly;
  final VoidCallback? onTab;
  final IconData? suffixIcon;
  final TextInputType keyboardType;

  const CustomInputFieldWidget({
    super.key,
    required this.controller,
    required this.hintText,
    this.prefixIcon,
    this.obscureText = false,
    this.keyboardType = TextInputType.text, this.suffixIcon, this.readOnly = false, this.onTab,
  });

  @override
  Widget build(BuildContext context) {
    return TextFormField(
      onTap: onTab,
      controller: controller,
      obscureText: obscureText,
      keyboardType: keyboardType,
      readOnly: readOnly,
      style:  TextStyle(color: Colors.white,fontSize: 12),
      decoration: InputDecoration(

        filled: true,
        fillColor: AppColors.darkCard, // ✅ darkCard used here
        hintText: hintText,

        hintStyle: TextStyle(color: Colors.white.withValues(alpha: 0.6)),
        prefixIcon: prefixIcon != null
            ? Icon(prefixIcon, color: Colors.white70)
            : null,

        suffixIcon: suffixIcon != null
            ? Icon(suffixIcon, color: Colors.white70)
            : null,
        border: OutlineInputBorder(
          borderRadius: BorderRadius.circular(12),
          borderSide: BorderSide.none,
        ),
        enabledBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(12),
          borderSide: BorderSide.none,
        ),
        focusedBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(12),
          borderSide: BorderSide.none,
        ),
      ),
    );
  }
}
