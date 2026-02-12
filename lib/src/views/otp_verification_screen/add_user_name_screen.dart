import 'package:flutter/material.dart';
import 'package:great_oak/src/constants/app_text_style.dart';
import 'package:great_oak/src/constants/app_texts.dart';
import 'package:great_oak/src/constants/colors.dart';
import 'package:great_oak/src/utils/media_query.dart';
import 'package:great_oak/src/views/otp_verification_screen/user_birthday_screen.dart';
import 'package:great_oak/src/widget/custom_elevated_button_widget.dart';
import 'package:great_oak/src/widget/custom_input_field_widget.dart';
import 'package:great_oak/src/widget/header_widget.dart';
import 'package:iconsax/iconsax.dart';

class AddUserNameScreen extends StatefulWidget {
  static const routeName = "/AddUserNameScreen";

  const AddUserNameScreen({super.key});

  @override
  State<AddUserNameScreen> createState() => _AddUserNameScreenState();
}

class _AddUserNameScreenState extends State<AddUserNameScreen> {
  final TextEditingController addUserNameController =
  TextEditingController();

  @override
  void dispose() {
    addUserNameController.dispose();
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
            Iconsax.arrow_circle_left,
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
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [

                /// 🔹 Header
                Center(
                  child: HeaderWidget(
                    text: AppTexts.userUploadedContent,
                    isDark: isDark,
                  ),
                ),

                SizedBox(height: screenHeight * 0.06),

                /// 🔹 Username Label
                Text(
                  AppTexts.userName,
                  style: AppTextStyles.regular14(
                    color: isDark
                        ? Colors.white70
                        : AppColors.textSecondaryDark,
                  ),
                ),

                SizedBox(height: screenHeight * 0.015),

                /// 🔹 Username Input
                CustomInputFieldWidget(
                  controller: addUserNameController,
                  hintText: AppTexts.addUsername,
                ),

                SizedBox(height: screenHeight * 0.10),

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
                        UserBirthdayScreen.routeName,
                      );
                    },
                  ),
                ),

                SizedBox(height: screenHeight * 0.04),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
