import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:great_oak/src/constants/app_images.dart';
import 'package:great_oak/src/constants/colors.dart';
import 'package:great_oak/src/utils/media_query.dart';
import 'package:great_oak/src/views/nav_bar_screen/user_profile_screen/widget/profile_option_tile.dart';
import 'package:great_oak/src/views/report_screen/report_screen.dart';
import 'package:great_oak/src/widget/action_button_widget.dart';
import 'package:great_oak/src/widget/custom_text_widget.dart';
import 'package:iconsax/iconsax.dart';

class BottomSheetWidget extends StatelessWidget {
  const BottomSheetWidget({super.key});

  @override
  Widget build(BuildContext context) {

    final isDark = Theme.of(context).brightness == Brightness.dark;

    return Container(
      width: double.infinity,
      height: screenHeight * 0.27,
      padding: EdgeInsets.all(12),
      decoration: BoxDecoration(
        color: isDark ? AppColors.darkBackground : AppColors.lightBackground,
        borderRadius: BorderRadius.only(
          topLeft: Radius.circular(30),
          topRight: Radius.circular(30),
        )
      ),
      child: Column(
        children: [
          SizedBox(height: screenHeight * 0.010,),
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceAround,
            children: [
              favoriteContainerWidget(),
              ActionButton(
                icon: Iconsax.eye,
                label: "Views",
              ),
              ActionButton(
                icon: CupertinoIcons.exclamationmark_circle,
                label: "Report",
                iconColor: AppColors.error,
                borderColor: AppColors.error,
                textColor: AppColors.error,
                onTab: (){
                  Navigator.pushNamed(context, ReportScreen.routeName);
                },
              ),
            ],
          ),
          SizedBox(height: screenHeight * 0.010,),
          Divider(),
          ProfileOptionTile(
              icon: Iconsax.eye,
              title: "Interested",
          ),
          ProfileOptionTile(
            icon: Iconsax.eye_slash,
            title: "Not Interested",
          ),

        ],
      ),
    );
  }

  Widget favoriteContainerWidget(){
    return Column(
      children: [
        Stack(
          alignment: Alignment.center,
          children: [
            // Gradient Border
            Container(
              width: 40,
              height: 40,
              decoration: BoxDecoration(
                shape: BoxShape.circle,
                gradient: LinearGradient(
                  colors: [
                    AppColors.primaryCyan,
                    AppColors.primaryBlue,
                    AppColors.primaryPink,
                  ],
                  begin: Alignment.topLeft,
                  end: Alignment.bottomRight,
                ),
              ),
            ),
            // Inner white circle to create border effect
            Container(
              width: 37, // 50 - borderWidth*2
              height: 37,
              decoration: BoxDecoration(
                shape: BoxShape.circle,
                color: AppColors.darkBackground, // ya dark mode me AppColors.darkCard
              ),
              child: Center(
                child: Image.asset(
                  AppImages.favoriteIcon,
                  fit: BoxFit.cover,
                  width: 25,
                  height: 25,
                ),
              ),
            ),
          ],
        ),
        CustomTextWidget(text: "Favorite")
      ],
    );
  }
}
