import 'package:flutter/material.dart';
import 'package:great_oak/src/constants/app_images.dart';
import 'package:great_oak/src/constants/app_texts.dart';
import 'package:great_oak/src/constants/colors.dart';
import 'package:great_oak/src/root_screen.dart';
import 'package:great_oak/src/utils/media_query.dart';
import 'package:great_oak/src/widget/custom_elevated_button_widget.dart';
import 'package:great_oak/src/widget/custom_text_widget.dart';
import 'package:iconsax/iconsax.dart';

class SuccessfulPostUploadScreen extends StatefulWidget {

  static const routeName = "/SuccessfulPostUploadScreen";

  const SuccessfulPostUploadScreen({super.key});

  @override
  State<SuccessfulPostUploadScreen> createState() => _SuccessfulPostUploadScreenState();
}

class _SuccessfulPostUploadScreenState extends State<SuccessfulPostUploadScreen> {
  @override
  Widget build(BuildContext context) {
    final isDark = Theme.of(context).brightness == Brightness.dark;
    return Scaffold(
      appBar: AppBar(
        backgroundColor: isDark ? AppColors.darkBackground : AppColors.lightBackground,
        leading: IconButton(
          icon: const Icon(Iconsax.arrow_circle_left),
          onPressed: () => Navigator.pop(context),
        ),
      ),
      body: Padding(
        padding: EdgeInsets.symmetric(horizontal: screenWidth * 0.040,vertical: screenHeight * 0.010),
        child: Center(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.center,
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Image.asset(
                AppImages.uploadImage,
                width: 150,
                height: 150,
              ),
              SizedBox(height: screenHeight * 0.030,),
              CustomTextWidget(
                text: AppTexts.uploadedComplete,
                fontSize: 22,
                fontWeight: FontWeight.w600,
              ),

              SizedBox(height: screenHeight * 0.020,),
              CustomTextWidget(
                text: AppTexts.postUploadText,
                fontSize: 16,
                maxLines: 3,
                textAlign: TextAlign.center,
              ),
              SizedBox(height: screenHeight * 0.15,),
              Center(
                child: CustomElevatedButtonWidget(
                  width: screenWidth * 0.65,
                  text: "EXPLORE MORE VIDEOS",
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

            ],
          ),
        ),
      ),
    );
  }
}
