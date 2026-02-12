import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:great_oak/src/constants/app_images.dart';
import 'package:great_oak/src/constants/colors.dart';
import 'package:great_oak/src/utils/media_query.dart';
import 'package:great_oak/src/widget/custom_app_bar.dart';
import 'package:great_oak/src/widget/custom_input_field_widget.dart';
import 'package:great_oak/src/widget/custom_text_widget.dart';
import 'package:iconsax/iconsax.dart';

class CommentScreen extends StatefulWidget {
  static const routeName = "/CommentScreen";
  const CommentScreen({super.key});

  @override
  State<CommentScreen> createState() => _CommentScreenState();
}

class _CommentScreenState extends State<CommentScreen> {

  final TextEditingController commentController = TextEditingController();

  @override
  Widget build(BuildContext context) {
    final isDark = Theme.of(context).brightness == Brightness.dark;

    return Scaffold(
      // resizeToAvoidBottomInset: false,
      backgroundColor:
      isDark ? AppColors.darkBackground : AppColors.lightBackground,
      appBar: const CustomAppBar(title: "Comment"),

      body: Padding(
        padding: EdgeInsets.symmetric(
          horizontal: screenWidth * 0.040,
          vertical: screenHeight * 0.015,
        ),
        child: Column(
          children: [
            _postPreviewCard(),

            Expanded(
              child: ListView.builder(
                itemCount: 5,
                itemBuilder: (_, __) => _commentCard(isDark),
              ),
            ),
            Padding(
              padding: const EdgeInsets.symmetric(vertical: 4),
              child: Container(
                height: 60,
                padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 6),
                decoration: BoxDecoration(
                  color: isDark ? AppColors.darkCard : AppColors.lightCard,
                  borderRadius: BorderRadius.circular(10),

                ),
                child: Row(
                  children: [
                    /// 👤 USER IMAGE
                    ClipOval(
                      child: Image.asset(
                        AppImages.userImage3,
                        width: 36,
                        height: 36,
                        fit: BoxFit.cover,
                      ),
                    ),

                    SizedBox(width: screenWidth * 0.020),

                    /// ✍️ TEXT FIELD
                    Expanded(
                      child: TextField(
                        style: TextStyle(
                          fontSize: 14
                        ),
                        controller: commentController,
                        decoration: const InputDecoration(
                          hintText: "Add comment...",
                          hintStyle: TextStyle(
                            fontSize: 14
                          ),
                          border: InputBorder.none,
                          isDense: true,
                        ),
                      ),
                    ),

                    /// 😊 EMOJI ICON
                    Icon(
                      Icons.emoji_emotions_outlined,
                      color: Colors.grey,
                      size: 22,
                    ),

                    SizedBox(width: screenWidth * 0.020),

                    /// 📩 SEND ICON CONTAINER
                    Container(
                      padding: const EdgeInsets.all(10),
                      decoration: BoxDecoration(
                        gradient: LinearGradient(
                            colors: [
                              AppColors.primaryPink,
                              AppColors.primaryCyan,
                              AppColors.primaryBlue
                            ]
                        ),
                        shape: BoxShape.circle,
                      ),
                      child: const Icon(
                        CupertinoIcons.chat_bubble_2,
                        size: 18,
                        color: Colors.white,
                      ),
                    ),
                  ],
                ),
              ),
            ),

          ],
        ),
      ),


    );
  }

  /// 🔹 POST PREVIEW
  Widget _postPreviewCard() {
    return Padding(
      padding: const EdgeInsets.all(8),
      child: Container(
        width: double.infinity,
        padding: const EdgeInsets.all(8),
        decoration: BoxDecoration(
          color: AppColors.containerColor,
          borderRadius: BorderRadius.circular(10),
        ),
        child: Row(
          children: [
            _imageBox(AppImages.greatTokImage),
            SizedBox(width: screenWidth * 0.020),
            Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: const [
                CustomTextWidget(
                  text: "Learn the yoga, stay fit!",
                  fontSize: 14,
                  fontWeight: FontWeight.w600,
                ),
                SizedBox(height: 2),
                CustomTextWidget(
                  text: "Your content is amazing",
                  fontSize: 13,
                  maxLines: 1,
                  overflow: TextOverflow.ellipsis,
                ),
              ],
            )
          ],
        ),
      ),
    );
  }

  /// 🔹 COMMENT CARD
  Widget _commentCard(bool isDark) {
    return Padding(
      padding: const EdgeInsets.all(8),
      child: Container(
        padding: const EdgeInsets.all(8),
        decoration: BoxDecoration(
          color: isDark ? AppColors.darkCard : AppColors.lightCard,
          borderRadius: BorderRadius.circular(10),
          boxShadow: const [
            BoxShadow(blurRadius: 8, offset: Offset(0, 4)),
          ],
        ),
        child: Row(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            ClipOval(
              child: Image.asset(
                AppImages.userImage3,
                width: 48,
                height: 48,
                fit: BoxFit.cover,
              ),
            ),

            SizedBox(width: screenWidth * 0.030),

            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: const [
                  CustomTextWidget(
                    text: "@creative_soul",
                    fontSize: 14,
                    fontWeight: FontWeight.w600,
                  ),
                  SizedBox(height: 4),
                  CustomTextWidget(
                    text: "Your content is amazing",
                    fontSize: 13,
                    maxLines: 1,
                    overflow: TextOverflow.ellipsis,
                  ),
                ],
              ),
            ),

            SizedBox(width: screenWidth * 0.020),

            Column(
              crossAxisAlignment: CrossAxisAlignment.end,
              children: [
                const CustomTextWidget(
                  text: "11:10 AM",
                  fontSize: 11,
                  color: Colors.grey,
                ),
                const SizedBox(height: 6),
                Row(
                  children: [
                    const CustomTextWidget(
                      text: "Reply",
                      fontSize: 11,
                      color: Colors.grey,
                    ),
                    SizedBox(width: screenWidth * 0.010),
                    const Icon(
                      Iconsax.message,
                      size: 18,
                      color: AppColors.textPrimaryDark,
                    ),
                  ],
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }

  /// 🔹 IMAGE BOX
  Widget _imageBox(String image) {
    return Container(
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(5),
        border: Border.all(color: AppColors.lightBorder),
      ),
      child: ClipRRect(
        borderRadius: BorderRadius.circular(5),
        child: Image.asset(
          image,
          width: 48,
          height: 48,
          fit: BoxFit.cover,
        ),
      ),
    );
  }
}
