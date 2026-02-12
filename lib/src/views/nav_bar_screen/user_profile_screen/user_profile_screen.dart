import 'package:flutter/material.dart';
import 'package:great_oak/src/constants/app_images.dart';
import 'package:great_oak/src/constants/colors.dart';
import 'package:great_oak/src/utils/media_query.dart';
import 'package:great_oak/src/views/nav_bar_screen/user_profile_screen/app_setting_screen.dart';
import 'package:great_oak/src/views/nav_bar_screen/user_profile_screen/other_profile_screen.dart';
import 'package:great_oak/src/views/nav_bar_screen/user_profile_screen/user_personal_data_screen.dart';
import 'package:great_oak/src/views/nav_bar_screen/user_profile_screen/widget/profile_option_tile.dart';
import 'package:great_oak/src/widget/chip_button.dart';
import 'package:great_oak/src/widget/custom_text_widget.dart';
import 'package:iconsax/iconsax.dart';

class UserProfileScreen extends StatefulWidget {
  const UserProfileScreen({super.key});

  @override
  State<UserProfileScreen> createState() => _UserProfileScreenState();
}

class _UserProfileScreenState extends State<UserProfileScreen> {
  int selectedIndex = 0;
  List<bool> isSelected = [true, false]; // Toggle: UserProfile / OtherProfile


  final List<String> category = ["My Video", "Favorite", "Liked"];

  // Sample images for each category
  final List<List<String>> categoryImages = [
    [AppImages.greatTokImage, AppImages.postImage1, AppImages.postImage2,AppImages.greatTokImage, AppImages.postImage1, AppImages.postImage2],
    [AppImages.greatTokImage, AppImages.postImage1, AppImages.postImage2,AppImages.greatTokImage, ],
    [AppImages.greatTokImage, AppImages.postImage1, AppImages.postImage2,AppImages.greatTokImage, AppImages.postImage2],
  ];

  @override
  Widget build(BuildContext context) {
    final isDark = Theme.of(context).brightness == Brightness.dark;

    return Scaffold(
      backgroundColor: isDark ? AppColors.darkBackground : AppColors.lightBackground,
      appBar: AppBar(
        elevation: 0,
        backgroundColor: isDark ? AppColors.darkBackground : AppColors.lightBackground,
        leading: IconButton(
          icon: const Icon(Iconsax.arrow_circle_left),
          onPressed: () => Navigator.pop(context),
        ),
        title: const CustomTextWidget(
          text: "Anna",
          fontSize: 18,
          fontWeight: FontWeight.w600,
        ),
      ),
      body: SingleChildScrollView(
        child: Column(
          children: [
            SizedBox(height: screenHeight * 0.010),

            /// 🔹 PROFILE IMAGE
            Center(
              child: Stack(
                alignment: Alignment.bottomRight,
                children: [
                  Container(
                    width: 120,
                    height: 120,
                    padding: const EdgeInsets.all(4),
                    decoration: const BoxDecoration(
                      shape: BoxShape.circle,
                      gradient: LinearGradient(
                        colors: [
                          AppColors.primaryPink,
                          AppColors.primaryBlue,
                          AppColors.primaryCyan,
                        ],
                      ),
                    ),
                    child: CircleAvatar(
                      radius: 60,
                      backgroundImage: const AssetImage(AppImages.userImage2),
                      backgroundColor: Colors.grey.shade200,
                    ),
                  ),
                  /// Camera Icon
                  Container(
                    padding: const EdgeInsets.all(7),
                    decoration: BoxDecoration(
                      shape: BoxShape.circle,
                      color: isDark ? AppColors.darkCard : AppColors.lightBackground,
                      boxShadow: const [BoxShadow(blurRadius: 6)],
                    ),
                    child: const Icon(
                      Iconsax.camera,
                      size: 18,
                      color: AppColors.primaryPink,
                    ),
                  ),
                ],
              ),
            ),

            SizedBox(height: screenHeight * 0.010),

            /// 🔹 USERNAME
            CustomTextWidget(
              text: "@fitfluencer",
              fontSize: 14,
              fontWeight: FontWeight.w500,
              color: AppColors.textPrimaryDark,
            ),

            /// 🔹 BIO
            Padding(
              padding: EdgeInsets.symmetric(horizontal: screenWidth * 0.12),
              child: CustomTextWidget(
                text: "Yoga and wellness coach, sharing flows that inspire peace",
                fontSize: 13,
                maxLines: 2,
                textAlign: TextAlign.center,
                color: AppColors.textPrimaryDark,
              ),
            ),

            SizedBox(height: screenHeight * 0.030),

            /// 🔹 STATS CARD
            Padding(
              padding: EdgeInsets.symmetric(horizontal: screenWidth * 0.040),
              child: Container(
                padding: const EdgeInsets.symmetric(vertical: 14),
                decoration: BoxDecoration(
                  color: isDark ? AppColors.darkCard : AppColors.lightCard,
                  borderRadius: BorderRadius.circular(10),
                  boxShadow: const [BoxShadow(blurRadius: 10)],
                ),
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                  children: const [
                    _ProfileStat(title: "Followers", value: "12.5K"),
                    _Divider(),
                    _ProfileStat(title: "Following", value: "350"),
                    _Divider(),
                    _ProfileStat(title: "Likes", value: "89.1K"),
                  ],
                ),
              ),
            ),

            SizedBox(height: screenHeight * 0.010),
            ProfileOptionTile(
              icon: Iconsax.setting,
              title: "Setting",
              onTap: (){
                Navigator.pushNamed(context, AppSettingScreen.routeName);

              },
            ),
            ProfileOptionTile(
              icon: Iconsax.user,
              title: "Personal Data",
              onTap: (){
                Navigator.pushNamed(context, UserPersonalDataScreen.routeName);
                },
            ),

            ProfileOptionTile(
              icon: Iconsax.user,
              title: "Other Profile",
              onTap: (){
                Navigator.pushNamed(context, OtherUserProfileScreen.routeName);
              },
            ),
            /// 🔹 Toggle Buttons


            /// 🔹 CATEGORY CHIPS
            SizedBox(
              height: 45,
              child: Row(
                mainAxisAlignment: MainAxisAlignment.center,
                children: List.generate(category.length, (index) {
                  return Padding(
                    padding: const EdgeInsets.only(right: 6),
                    child: ChipButton(
                      text: category[index],
                      isSelected: selectedIndex == index,
                      onTap: () {
                        setState(() {
                          selectedIndex = index;
                        });
                      },
                    ),
                  );
                }),
              ),
            ),

            const SizedBox(height: 16),

            /// 🔹 CATEGORY CONTENT
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 8.0),
              child: GridView.builder(
                shrinkWrap: true,
                physics: const NeverScrollableScrollPhysics(),
                gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
                  crossAxisCount: 3,
                  crossAxisSpacing: 6,
                  mainAxisSpacing: 6,
                ),
                itemCount: categoryImages[selectedIndex].length,
                itemBuilder: (context, index) {
                  return ClipRRect(
                    borderRadius: BorderRadius.circular(8),
                    child: Image.asset(
                      categoryImages[selectedIndex][index],
                      fit: BoxFit.cover,
                    ),
                  );
                },
              ),
            ),
          ],
        ),
      ),
    );
  }
}

/// 🔹 STAT ITEM
class _ProfileStat extends StatelessWidget {
  final String title;
  final String value;

  const _ProfileStat({required this.title, required this.value});

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        CustomTextWidget(
          text: value,
          fontSize: 18,
          fontWeight: FontWeight.w600,
        ),
        const SizedBox(height: 4),
        CustomTextWidget(
          text: title,
          fontSize: 13,
          fontWeight: FontWeight.w400,
          color: AppColors.textPrimaryDark,
        ),
      ],
    );
  }
}

/// 🔹 VERTICAL DIVIDER
class _Divider extends StatelessWidget {
  const _Divider();

  @override
  Widget build(BuildContext context) {
    return Container(
      height: 30,
      width: 1,
      color: Colors.grey.withOpacity(0.3),
    );
  }
}
