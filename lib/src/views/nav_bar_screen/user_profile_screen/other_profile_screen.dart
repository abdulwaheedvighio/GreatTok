import 'package:flutter/material.dart';
import 'package:great_oak/src/constants/app_images.dart';
import 'package:great_oak/src/constants/colors.dart';
import 'package:great_oak/src/utils/media_query.dart';
import 'package:great_oak/src/widget/custom_app_bar.dart';
import 'package:great_oak/src/widget/custom_elevated_button_widget.dart';
import 'package:great_oak/src/widget/custom_text_widget.dart';
import 'package:iconsax/iconsax.dart';

class OtherUserProfileScreen extends StatefulWidget {

  static const routeName = "/OtherUserProfileScreen";

  const OtherUserProfileScreen({super.key});

  @override
  State<OtherUserProfileScreen> createState() => _OtherUserProfileScreenState();
}

class _OtherUserProfileScreenState extends State<OtherUserProfileScreen> {
  bool isFollowing = false;

  @override
  Widget build(BuildContext context) {
    final isDark = Theme.of(context).brightness == Brightness.dark;

    return Scaffold(
      backgroundColor: isDark ? AppColors.darkBackground : AppColors.lightBackground,
      appBar: CustomAppBar(
        title: "@creative_soul",
        action: [
          IconButton(
            icon: const Icon(Icons.share, color: Colors.white),
            onPressed: () {},
          ),
        ],
      ),
      body: SingleChildScrollView(
        padding: EdgeInsets.symmetric(vertical: screenHeight * 0.015),
        child: Column(
          children: [
            _profileHeader(),
            SizedBox(height: screenHeight * 0.020),
            _statsCard(isDark),
            SizedBox(height: screenHeight * 0.020),
            _actionButtons(),
            SizedBox(height: screenHeight * 0.025),
            _videoGrid(),
            SizedBox(height: screenHeight * 0.020),
          ],
        ),
      ),
    );
  }

  /// 🔹 PROFILE HEADER
  Widget _profileHeader() {
    return Padding(
      padding: EdgeInsets.symmetric(horizontal: screenWidth * 0.08),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.center,
        children: [
          CircleAvatar(
            radius: 40,
            backgroundImage: const AssetImage(AppImages.userImage),
            backgroundColor: Colors.grey.shade200,
          ),
          SizedBox(width: screenWidth * 0.04),
          Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: const [
              CustomTextWidget(
                text: "Original Sound",
                fontSize: 14,
                fontWeight: FontWeight.w500,
              ),
              SizedBox(height: 4),
              CustomTextWidget(
                text: "@creative_soul",
                fontSize: 13,
                maxLines: 2,
              ),
              SizedBox(height: 4),
              CustomTextWidget(
                text: "5 Videos",
                fontSize: 13,
                maxLines: 2,
              ),
            ],
          )
        ],
      ),
    );
  }

  /// 🔹 STATS CARD
  Widget _statsCard(bool isDark) {
    return Padding(
      padding: EdgeInsets.symmetric(horizontal: screenWidth * 0.04),
      child: Container(
        padding: const EdgeInsets.symmetric(vertical: 12),
        decoration: BoxDecoration(
          color: isDark ? AppColors.darkCard : AppColors.lightCard,
          borderRadius: BorderRadius.circular(10),
          boxShadow: const [BoxShadow(blurRadius: 6)],
        ),
        child: Row(
          mainAxisAlignment: MainAxisAlignment.spaceEvenly,
          children: const [
            _ProfileStat(title: "Followers", value: "5.2K"),
            _ProfileDivider(),
            _ProfileStat(title: "Following", value: "180"),
            _ProfileDivider(),
            _ProfileStat(title: "Likes", value: "21.4K"),
          ],
        ),
      ),
    );
  }

  /// 🔹 ACTION BUTTONS (Follow + Favorite)
  Widget _actionButtons() {
    return Padding(
      padding: EdgeInsets.symmetric(horizontal: screenWidth * 0.04),
      child: Column(
        children: [
          SizedBox(
            width: double.infinity,
            height: 50,
            child: ElevatedButton(
              onPressed: () {},
              style: ElevatedButton.styleFrom(
                backgroundColor: AppColors.darkCard,
                shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(14)),
              ),
              child: const CustomTextWidget(
                text: "Add to Favorite",
                color: AppColors.textPrimaryDark,
                fontWeight: FontWeight.w600,
              ),
            ),
          ),
          SizedBox(height: screenHeight * 0.02),
          CustomElevatedButtonWidget(
            width: double.infinity,
            text: isFollowing ? "Following" : "Follow",
            borderRadius: 14,
            darkGradientColors: const [
              AppColors.primaryPink,
              AppColors.primaryBlue,
              AppColors.primaryCyan,
            ],
            darkGradientStops: const [0.12, 0.31, 1.10],
            onPressed: () {
              setState(() {
                isFollowing = !isFollowing;
              });
            },
          ),
        ],
      ),
    );
  }

  /// 🔹 VIDEO GRID
  Widget _videoGrid() {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 8.0),
      child: GridView.builder(
        shrinkWrap: true,
        physics: const NeverScrollableScrollPhysics(),
        gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
          crossAxisCount: 3,
          crossAxisSpacing: 6,
          mainAxisSpacing: 6,
        ),
        itemCount: 6, // sample videos
        itemBuilder: (context, index) {
          return ClipRRect(
            borderRadius: BorderRadius.circular(8),
            child: Image.asset(
              AppImages.greatTokImage,
              fit: BoxFit.cover,
            ),
          );
        },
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
          fontSize: 16,
          fontWeight: FontWeight.w600,
        ),
        const SizedBox(height: 4),
        CustomTextWidget(
          text: title,
          fontSize: 12,
          fontWeight: FontWeight.w400,
        ),
      ],
    );
  }
}

/// 🔹 VERTICAL DIVIDER
class _ProfileDivider extends StatelessWidget {
  const _ProfileDivider();

  @override
  Widget build(BuildContext context) {
    return Container(
      height: 28,
      width: 1,
      color: Colors.grey.withOpacity(0.3),
    );
  }
}
