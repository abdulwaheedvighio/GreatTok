import 'package:flutter/material.dart';
import 'package:great_oak/src/constants/app_text_style.dart';
import 'package:great_oak/src/constants/app_texts.dart';
import 'package:great_oak/src/constants/colors.dart';
import 'package:great_oak/src/utils/media_query.dart';
import 'package:great_oak/src/views/otp_verification_screen/otp_verification_screen.dart';
import 'package:great_oak/src/widget/custom_elevated_button_widget.dart';
import 'package:great_oak/src/widget/custom_input_field_widget.dart';
import 'package:great_oak/src/widget/header_widget.dart';
import 'package:iconsax/iconsax.dart';

class ContinuePhoneNumberScreen extends StatefulWidget {
  static const routeName = "/ContinuePhoneNumberScreen";
  const ContinuePhoneNumberScreen({super.key});

  @override
  State<ContinuePhoneNumberScreen> createState() =>
      _ContinuePhoneNumberScreenState();
}

class _ContinuePhoneNumberScreenState
    extends State<ContinuePhoneNumberScreen> {
  final TextEditingController phoneNumberController =
  TextEditingController();

  @override
  Widget build(BuildContext context) {
    final isDark = Theme.of(context).brightness == Brightness.dark;

    return Scaffold(
      backgroundColor:
      isDark ? AppColors.darkBackground : AppColors.lightBackground,

      appBar: AppBar(
        elevation: 0,
        backgroundColor:
        isDark ? AppColors.darkBackground : AppColors.lightBackground,
        leading: IconButton(
          onPressed: () => Navigator.pop(context),
          icon: Icon(
            Iconsax.close_circle,
            size: 26,
            color: isDark ? AppColors.lightCard : AppColors.darkCard,
          ),
        ),
      ),

      body: SafeArea(
        child: Padding(
          padding:
          EdgeInsets.symmetric(horizontal: screenWidth * 0.06),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [

              /// 🔹 Header
              Center(
                child: HeaderWidget(
                  text: AppTexts.loginText,
                  isDark: isDark,
                ),
              ),

              SizedBox(height: screenHeight * 0.06),

              /// 🔹 Label
              Text(
                AppTexts.phoneNumberText,
                style: AppTextStyles.regular14(
                  color: isDark
                      ? Colors.white60
                      : AppColors.textSecondaryDark,
                ),
              ),

              SizedBox(height: screenHeight * 0.015),

              /// 🔹 Input Field
              CustomInputFieldWidget(
                controller: phoneNumberController,
                hintText: AppTexts.phoneNumberHintText,
                keyboardType: TextInputType.phone,
              ),

              SizedBox(height: screenHeight * 0.12),

              /// 🔹 Continue Button
              Center(
                child: CustomElevatedButtonWidget(
                  width: screenWidth * 0.65,
                  text: AppTexts.continueText,
                  borderRadius: 100,
                  darkGradientColors: const [
                    AppColors.primaryPink,
                    AppColors.primaryBlue,
                    AppColors.primaryCyan,
                  ],
                  darkGradientStops: const [
                    0.12,
                    0.31,
                    1.10,
                  ],
                  onPressed: () {
                    Navigator.pushNamed(
                      context,
                      OtpVerificationScreen.routeName,
                    );
                  },
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
