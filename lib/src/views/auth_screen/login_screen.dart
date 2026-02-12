import 'package:flutter/gestures.dart';
import 'package:flutter/material.dart';
import 'package:great_oak/src/constants/app_images.dart';
import 'package:great_oak/src/constants/app_text_style.dart';
import 'package:great_oak/src/constants/app_texts.dart';
import 'package:great_oak/src/constants/colors.dart';
import 'package:great_oak/src/root_screen.dart';
import 'package:great_oak/src/utils/media_query.dart';
import 'package:great_oak/src/views/continue_phone_number_screen/continue_phone_number_screen.dart';
import 'package:great_oak/src/widget/header_widget.dart';
import 'package:great_oak/src/widget/social_button_widget.dart';
import 'package:iconsax/iconsax.dart';

class LoginScreen extends StatefulWidget {
  static const routeName = "/LoginScreen";
  const LoginScreen({super.key});

  @override
  State<LoginScreen> createState() => _LoginScreenState();
}

class _LoginScreenState extends State<LoginScreen> {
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
          padding: const EdgeInsets.symmetric(horizontal: 20),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.center,
            children: [

              /// 🔹 Header
              HeaderWidget(
                text: AppTexts.loginText,
                isDark: isDark,
              ),

              SizedBox(height: screenHeight * 0.12),

              /// 🔹 Google Button
              SocialButtonWidget(
                text: AppTexts.signInWithGoogle,
                image: AppImages.googleIcon,
                onPressed: () {
                  Navigator.push(
                    context,
                    MaterialPageRoute(builder: (_) => const RootScreen()),
                  );
                },
              ),

              SizedBox(height: screenHeight * 0.03),

              /// 🔹 OR Divider
              Row(
                children: [
                  Expanded(
                    child: Divider(
                      color: isDark
                          ? Colors.white24
                          : Colors.black12,
                    ),
                  ),
                  Padding(
                    padding: const EdgeInsets.symmetric(horizontal: 12),
                    child: Text(
                      "OR",
                      style: AppTextStyles.regular14(
                        color: isDark
                            ? Colors.white54
                            : Colors.black45,
                      ),
                    ),
                  ),
                  Expanded(
                    child: Divider(
                      color: isDark
                          ? Colors.white24
                          : Colors.black12,
                    ),
                  ),
                ],
              ),

              SizedBox(height: screenHeight * 0.03),

              /// 🔹 Phone Button
              SocialButtonWidget(
                text: AppTexts.continuePhoneNumber,
                onPressed: () {
                  Navigator.push(
                    context,
                    MaterialPageRoute(
                        builder: (_) => const ContinuePhoneNumberScreen()),
                  );
                },
              ),

              const Spacer(),

              /// 🔹 Terms & Privacy
              RichText(
                textAlign: TextAlign.center,
                text: TextSpan(
                  style: AppTextStyles.regular12(
                    color: isDark
                        ? Colors.white60
                        : Colors.black54,
                  ),
                  children: [
                    TextSpan(text: AppTexts.agreeToYouText),
                    TextSpan(
                      text: AppTexts.termsPoliciesText,
                      style: AppTextStyles.regular12(
                        color: AppColors.primaryPink,
                        fontWeight: FontWeight.w600,
                      ),
                      recognizer: TapGestureRecognizer()
                        ..onTap = () {
                          debugPrint("Terms clicked");
                        },
                    ),
                    TextSpan(
                      text: AppTexts.privacyPolicyText,
                      style: AppTextStyles.regular12(
                        color: AppColors.primaryPink,
                        fontWeight: FontWeight.w600,
                      ),
                      recognizer: TapGestureRecognizer()
                        ..onTap = () {
                          debugPrint("Privacy clicked");
                        },
                    ),
                  ],
                ),
              ),

              const SizedBox(height: 20),
            ],
          ),
        ),
      ),
    );
  }
}
