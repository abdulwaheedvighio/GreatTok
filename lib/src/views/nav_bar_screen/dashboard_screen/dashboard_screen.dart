import 'package:flutter/material.dart';
import 'package:great_oak/src/constants/app_images.dart';
import 'package:great_oak/src/constants/colors.dart';
import 'package:great_oak/src/utils/media_query.dart';
import 'package:great_oak/src/views/nav_bar_screen/comment_screen/commnet_screen.dart';
import 'package:great_oak/src/views/nav_bar_screen/dashboard_screen/widget/bottom_sheet_widget.dart';
import 'package:great_oak/src/views/nav_bar_screen/search_screen/search_screen.dart';
import 'package:great_oak/src/widget/action_button_widget.dart';
import 'package:great_oak/src/widget/custom_text_widget.dart';
import 'package:iconsax/iconsax.dart';

class DashboardScreen extends StatelessWidget {
  static const routeName = "/DashboardScreen";

  const DashboardScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final isDark = Theme.of(context).brightness == Brightness.dark;

    return Scaffold(
      backgroundColor: isDark ? AppColors.darkBackground : AppColors.lightBackground,
      body: Stack(
        children: [

          /// 🔹 Full Screen Image / Video Placeholder
          Positioned.fill(
            child: Image.asset(
              "assets/images/onboarding_images/GreatTokImage.jpg",
              fit: BoxFit.cover,
            ),
          ),

          /// 🔹 Gradient Overlay for readability
          Positioned.fill(
            child: Container(
              decoration: BoxDecoration(
                gradient: LinearGradient(
                  begin: Alignment.topCenter,
                  end: Alignment.bottomCenter,
                  colors: [
                    Colors.black.withOpacity(0.25),
                    Colors.transparent,
                    Colors.black.withOpacity(0.75),
                  ],
                  stops: const [0, 0.5, 1],
                ),
              ),
            ),
          ),

          /// 🔹 Top TikTok-style Scrollable Tabs + Search
          Positioned(
            top: 40,
            left: 140,
            right: 20,
            child: Row(
              mainAxisAlignment: MainAxisAlignment.end,
              children: [
                Expanded(
                  child: SingleChildScrollView(
                    //scrollDirection: Axis.horizontal,
                    child: Row(
                      mainAxisAlignment: MainAxisAlignment.end,
                      children: [
                        _categoryItem("Popular", true, isDark),
                        _categoryItem("Favorite", false, isDark),
                      ],
                    ),
                  ),
                ),
                IconButton(
                  onPressed: (){
                    Navigator.push(context, MaterialPageRoute(builder: (context)=> SearchScreen()));
                  },
                  icon: Icon(
                    Iconsax.search_normal,
                    color: isDark ? Colors.white : Colors.black,
                    size: 22,
                  ),
                ),
              ],
            ),
          ),

          /// 🔹 Right Side Action Buttons
          Positioned(
            right: 12,
            bottom: 120,
            child: Column(
              children: [
                ActionButton(icon: Iconsax.like_14, label: "12.4K"),
                const SizedBox(height: 24),
                ActionButton(
                  icon: Iconsax.messages_2,
                  label: "860",
                  onTab: (){
                    Navigator.pushNamed(context, CommentScreen.routeName);
                  },
                ),
                const SizedBox(height: 24),
                ActionButton(
                  icon: Iconsax.send_2,
                  label: "Share",
                  onTab: () {
                    showModalBottomSheet(
                      context: context,
                      backgroundColor: Colors.transparent,
                      builder: (_) => _shareBottomSheet(),
                    );
                  },
                ),

                const SizedBox(height: 24),
                ActionButton(
                  icon: Icons.more_vert,
                  label: "",
                  onTab:(){
                    showModalBottomSheet(
                        context: context,
                        builder: (context){
                          return BottomSheetWidget();
                        }
                    );
                  }
                ),
              ],
            ),
          ),

          /// 🔹 Bottom Left: User Info + Caption + Hashtags
          Positioned(
            left: 12,
            right: 100,
            bottom: 120,
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [

                /// 🔹 User Row
                Row(
                  children: [
                    ClipRRect(
                      borderRadius: BorderRadius.circular(22),
                      child: Image.asset(
                        AppImages.userImage,
                        width: 44,
                        height: 44,
                        fit: BoxFit.cover,
                      ),
                    ),
                    SizedBox(width: screenWidth * 0.015),
                    CustomTextWidget(
                      text: "@greatoak",
                      fontWeight: FontWeight.w700,
                      fontSize: 16,
                      color: isDark ? AppColors.lightCard : AppColors.darkCard,
                    ),
                    SizedBox(width: screenWidth * 0.025),
                    CustomTextWidget(
                      text: "Follow",
                      fontSize: 13,
                      fontWeight: FontWeight.w600,
                      color: AppColors.textPrimaryDark,
                    ),
                  ],
                ),

                const SizedBox(height: 12),

                /// 🔹 Hashtags
                RichText(
                  text: TextSpan(
                    children: [
                      _hashTag("#motivation ", isDark),
                      _hashTag("#mindset ", isDark),
                      _hashTag("#success ", isDark),
                      _hashTag("#dailyinspiration", isDark),
                    ],
                  ),
                ),

                const SizedBox(height: 8),

                /// 🔹 Main caption
                CustomTextWidget(
                  text: "Stay motivated every day 🌱✨",
                  fontSize: 15,
                  fontWeight: FontWeight.w500,
                  color: isDark ? AppColors.lightCard : AppColors.darkCard,
                ),

                const SizedBox(height: 6),

                /// 🔹 Category info
                CustomTextWidget(
                  text: "Category: Fitness",
                  fontSize: 14,
                  fontWeight: FontWeight.w400,
                  color: isDark
                      ? AppColors.lightCard.withOpacity(0.7)
                      : AppColors.darkCard.withOpacity(0.7),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }

  Widget _shareIcon(IconData icon, String label) {
    return Column(
      children: [
        Container(
          padding: const EdgeInsets.all(14),
          decoration: BoxDecoration(
            color: AppColors.primaryBlue.withOpacity(0.1),
            shape: BoxShape.circle,
          ),
          child: Icon(
            icon,
            color: AppColors.primaryCyan,
            size: 22,
          ),
        ),
        const SizedBox(height: 6),
        CustomTextWidget(
          text: label,
          fontSize: 12,
        ),
      ],
    );
  }

  Widget _shareBottomSheet() {
    return Container(
      padding: const EdgeInsets.all(20),
      decoration: BoxDecoration(
        color: AppColors.darkCard,
        borderRadius: const BorderRadius.vertical(
          top: Radius.circular(20),
        ),
      ),
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          /// 🔘 DRAG INDICATOR
          Container(
            width: 40,
            height: 4,
            decoration: BoxDecoration(
              color: Colors.grey.shade400,
              borderRadius: BorderRadius.circular(10),
            ),
          ),

          const SizedBox(height: 20),

          const CustomTextWidget(
            text: "Share to",
            fontSize: 16,
            fontWeight: FontWeight.w600,
          ),

          const SizedBox(height: 20),

          /// 🔹 SHARE ICONS
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceAround,
            children: [
              _shareIcon(Iconsax.direct, "Direct"),
              _shareIcon(Iconsax.message, "Message"),
              _shareIcon(Iconsax.link, "Copy"),
              _shareIcon(Iconsax.export_1, "More"),
            ],
          ),

          const SizedBox(height: 25),
        ],
      ),
    );
  }


  /// 🔹 TikTok-style Top Category Item
  Widget _categoryItem(String text, bool isSelected, bool isDark) {
    return Padding(
      padding: const EdgeInsets.only(right: 16.0),
      child: Text(
        text,
        style: TextStyle(
          fontSize: 16,
          fontWeight: isSelected ? FontWeight.bold : FontWeight.w500,
          color: isSelected
              ? AppColors.primaryPink
              : isDark
              ? Colors.white70
              : Colors.black54,
        ),
      ),
    );
  }
}

/// 🔹 Hashtag TextSpan
TextSpan _hashTag(String text, bool isDark) {
  return TextSpan(
    text: text,
    style: TextStyle(
      color: AppColors.textPrimaryDark,
      fontSize: 14,
      fontWeight: FontWeight.w600,
    ),
  );
}
