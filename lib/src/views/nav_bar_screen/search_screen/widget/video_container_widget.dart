import 'package:flutter/material.dart';
import 'package:great_oak/src/constants/app_images.dart';
import 'package:great_oak/src/constants/colors.dart';
import 'package:great_oak/src/utils/media_query.dart';
import 'package:great_oak/src/widget/custom_text_widget.dart';
import 'package:iconsax/iconsax.dart';

class VideoContainerWidget extends StatefulWidget {

  final String postImage;
  final String title;

  const VideoContainerWidget({super.key, required this.postImage, required this.title});

  @override
  State<VideoContainerWidget> createState() => _VideoContainerWidgetState();
}

class _VideoContainerWidgetState extends State<VideoContainerWidget> {
  @override
  Widget build(BuildContext context) {
    return Container(
      width: double.infinity,
      height: screenHeight * 0.37,
      decoration: BoxDecoration(
        color: AppColors.darkCard,
        borderRadius: BorderRadius.circular(18),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withOpacity(0.15),
            blurRadius: 10,
            offset: const Offset(0, 6),
          ),
        ],
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [

          /// 🔹 IMAGE + DURATION
          SizedBox(
            height: screenHeight * 0.24,
            width: double.infinity,
            child: ClipRRect(
              borderRadius: const BorderRadius.vertical(
                top: Radius.circular(18),
              ),
              child: Stack(
                fit: StackFit.expand,
                children: [
                  Image.asset(
                    widget.postImage,
                    fit: BoxFit.cover,
                  ),

                  /// 🔹 Gradient overlay
                  Container(
                    decoration: BoxDecoration(
                      gradient: LinearGradient(
                        begin: Alignment.topCenter,
                        end: Alignment.bottomCenter,
                        colors: [
                          Colors.black.withOpacity(0.05),
                          Colors.black.withOpacity(0.6),
                        ],
                      ),
                    ),
                  ),

                  /// 🔹 Duration badge
                  Positioned(
                    right: 10,
                    top: 10,
                    child: Container(
                      padding: const EdgeInsets.symmetric(
                        horizontal: 8,
                        vertical: 4,
                      ),
                      decoration: BoxDecoration(
                        color: AppColors.darkCard,
                        borderRadius: BorderRadius.circular(8),
                      ),
                      child: const Text(
                        "03:00",
                        style: TextStyle(
                          color: Colors.white,
                          fontSize: 12,
                          fontWeight: FontWeight.w600,
                        ),
                      ),
                    ),
                  ),

                ],
              ),
            ),
          ),

          /// 🔹 CONTENT
          Padding(
            padding: const EdgeInsets.fromLTRB(12, 10, 12, 8),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [

                /// Title
                CustomTextWidget(
                  text: widget.title,
                  fontWeight: FontWeight.w600,
                  fontSize: 14,
                  maxLines: 1,
                  overflow: TextOverflow.ellipsis,
                ),

                const SizedBox(height: 4),

                /// Hashtags
                CustomTextWidget(
                  text: "#cooking  #kitchen",
                  fontWeight: FontWeight.w400,
                  fontSize: 12,
                  color: Colors.grey,
                ),

                const SizedBox(height: 8),

                /// User row
                Row(
                  children: [
                    ClipOval(
                      child: Image.asset(
                        AppImages.userImage2,
                        width: 32,
                        height: 32,
                        fit: BoxFit.cover,
                      ),
                    ),
                    const SizedBox(width: 8),

                    CustomTextWidget(
                      text: "@fitfluencer",
                      fontSize: 13,
                      fontWeight: FontWeight.w500,
                    ),

                    const Spacer(),

                    Icon(
                      Iconsax.heart,
                      size: 18,
                      color: Colors.redAccent,
                    ),
                    const SizedBox(width: 4),

                    CustomTextWidget(
                      text: "24.4k",
                      fontSize: 12,
                      fontWeight: FontWeight.w500,
                    ),
                  ],
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
