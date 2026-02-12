import 'package:flutter/material.dart';
import 'package:great_oak/src/constants/app_text_style.dart';
import 'package:great_oak/src/constants/app_texts.dart';
import 'package:great_oak/src/constants/colors.dart';
import 'package:great_oak/src/utils/media_query.dart';
import 'package:great_oak/src/views/otp_verification_screen/add_user_name_screen.dart';
import 'package:great_oak/src/widget/custom_elevated_button_widget.dart';
import 'package:great_oak/src/widget/custom_pinput_widget.dart';
import 'package:great_oak/src/widget/header_widget.dart';
import 'package:iconsax/iconsax.dart';

class OtpVerificationScreen extends StatefulWidget {
  static const routeName = "/OtpVerificationScreen";
  const OtpVerificationScreen({super.key});

  @override
  State<OtpVerificationScreen> createState() =>
      _OtpVerificationScreenState();
}

class _OtpVerificationScreenState extends State<OtpVerificationScreen> {
  final TextEditingController otpController = TextEditingController();

  @override
  void dispose() {
    otpController.dispose();
    super.dispose();
  }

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
        child: SingleChildScrollView(
          physics: const BouncingScrollPhysics(),
          child: Padding(
            padding:
            EdgeInsets.symmetric(horizontal: screenWidth * 0.06),
            child: Center(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.center,
                children: [

                  /// 🔹 Header
                  HeaderWidget(
                    text: AppTexts.loginText,
                    isDark: isDark,
                  ),

                  SizedBox(height: screenHeight * 0.05),

                  /// 🔹 Instruction Text
                  Text(
                    AppTexts.otpFourDigitText,
                    textAlign: TextAlign.center,
                    style: AppTextStyles.regular14(
                      color: isDark
                          ? Colors.white70
                          : AppColors.textSecondaryDark,
                    ),
                  ),

                  SizedBox(height: screenHeight * 0.035),

                  /// 🔹 OTP Input
                  CustomPinputWidget(
                    controller: otpController,
                    onCompleted: (otp) {
                      debugPrint("Entered OTP: $otp");
                    },
                  ),

                  SizedBox(height: screenHeight * 0.08),

                  /// 🔹 Submit Button
                  CustomElevatedButtonWidget(
                    width: screenWidth * 0.65,
                    text: AppTexts.submitText,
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
                        AddUserNameScreen.routeName,
                      );
                    },
                  ),
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }
}
