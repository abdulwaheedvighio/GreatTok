import 'package:flutter/material.dart';
import 'package:great_oak/src/constants/app_text_style.dart';
import 'package:great_oak/src/constants/app_texts.dart';
import 'package:great_oak/src/constants/colors.dart';
import 'package:great_oak/src/root_screen.dart';
import 'package:great_oak/src/utils/media_query.dart';
import 'package:great_oak/src/widget/custom_elevated_button_widget.dart';
import 'package:great_oak/src/widget/custom_input_field_widget.dart';
import 'package:great_oak/src/widget/header_widget.dart';
import 'package:iconsax/iconsax.dart';

class UserBirthdayScreen extends StatefulWidget {
  static const routeName = "/UserBirthdayScreen";

  const UserBirthdayScreen({super.key});

  @override
  State<UserBirthdayScreen> createState() => _UserBirthdayScreenState();
}

class _UserBirthdayScreenState extends State<UserBirthdayScreen> {
  final TextEditingController userBirthdayController =
  TextEditingController();

  @override
  void dispose() {
    userBirthdayController.dispose();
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
                    text: AppTexts.birthdayPublicallyText,
                    isDark: isDark,
                  ),
                ),

                SizedBox(height: screenHeight * 0.06),

                /// 🔹 Label
                Text(
                  AppTexts.selectBirthDayText,
                  style: AppTextStyles.regular14(
                    color: isDark
                        ? Colors.white70
                        : AppColors.textSecondaryDark,
                  ),
                ),

                SizedBox(height: screenHeight * 0.015),

                /// 🔹 Birthday Input
                CustomInputFieldWidget(
                  controller: userBirthdayController,
                  hintText: AppTexts.selectBirthDayText,
                  readOnly: true,
                  suffixIcon: Iconsax.calendar5,
                  onTab: () async {
                    final pickedDate = await showDatePicker(
                      context: context,
                      initialDate: DateTime(2000),
                      firstDate: DateTime(1950),
                      lastDate: DateTime.now(),
                    );

                    if (pickedDate != null) {
                      userBirthdayController.text =
                      "${pickedDate.day}/${pickedDate.month}/${pickedDate.year}";
                    }
                  },
                ),

                SizedBox(height: screenHeight * 0.10),

                /// 🔹 Continue Button
                Center(
                  child: CustomElevatedButtonWidget(
                    width: screenWidth * 0.65,
                    text: AppTexts.continueText.toUpperCase(),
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
                      Navigator.pushNamed(context, RootScreen.routeName);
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
