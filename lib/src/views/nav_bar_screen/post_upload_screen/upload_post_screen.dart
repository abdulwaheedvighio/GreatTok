import 'dart:io';
import 'package:flutter/material.dart';
import 'package:great_oak/src/constants/colors.dart';
import 'package:great_oak/src/utils/media_query.dart';
import 'package:great_oak/src/views/nav_bar_screen/post_upload_screen/video_editor_screen.dart';
import 'package:great_oak/src/widget/custom_elevated_button_widget.dart';
import 'package:great_oak/src/widget/custom_text_widget.dart';
import 'package:iconsax/iconsax.dart';
import 'package:image_picker/image_picker.dart';

class UploadPostScreen extends StatefulWidget {
  static const routeName = "/UploadPostScreen";

  const UploadPostScreen({super.key});

  @override
  State<UploadPostScreen> createState() => _UploadPostScreenState();
}

class _UploadPostScreenState extends State<UploadPostScreen> {
  File? _videoFile;

  Future<void> pickVideo() async {
    final picker = ImagePicker();
    final picked = await picker.pickVideo(source: ImageSource.gallery);
    if (picked != null) {
      setState(() => _videoFile = File(picked.path));
      Navigator.push(
        context,
        MaterialPageRoute(
          builder: (_) => VideoEditorScreen(videoFile: _videoFile!),
        ),
      );
    }
  }

  @override
  Widget build(BuildContext context) {
    final isDark = Theme.of(context).brightness == Brightness.dark;

    return Scaffold(
      backgroundColor: isDark ? AppColors.darkBackground : AppColors.lightBackground,
      appBar: AppBar(
        backgroundColor: isDark ? AppColors.darkBackground : AppColors.lightBackground,
        leading: IconButton(
          icon: const Icon(Iconsax.arrow_circle_left),
          onPressed: () => Navigator.pop(context),
        ),
        title: const CustomTextWidget(
          text: "Upload Video",
          fontSize: 20,
          fontWeight: FontWeight.w600,
        ),
      ),
      body: Center(
        child: Padding(
          padding: const EdgeInsets.symmetric(horizontal: 24.0),
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              // Upload icon
              Container(
                decoration: BoxDecoration(
                  color: isDark ? Colors.white10 : Colors.grey[200],
                  shape: BoxShape.circle,
                ),
                padding: const EdgeInsets.all(24),
                child: Icon(
                  Iconsax.video_add,
                  size: 60,
                  color: isDark ? AppColors.primaryPink : AppColors.primaryPink,
                ),
              ),

              const SizedBox(height: 24),

              // Heading
              const CustomTextWidget(
                text: "Upload Your Video",
                fontSize: 22,
                fontWeight: FontWeight.w700,
              ),

              const SizedBox(height: 12),

              // Subtext
              const CustomTextWidget(
                text: "Pick a video from your gallery to start editing and sharing.",
                fontSize: 14,
                fontWeight: FontWeight.w400,
                color: Colors.white70,
                textAlign: TextAlign.center,
              ),

              const SizedBox(height: 32),

              // Upload button

              Center(
                child: CustomElevatedButtonWidget(
                  width: screenWidth * 0.65,
                  text: "Pick Video from Gallery",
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
                  onPressed: pickVideo,
                ),
              ),


              const SizedBox(height: 16),

              // Optional hint text
              const CustomTextWidget(
                text: "Supported formats: MP4, MOV | Max size: 500MB",
                fontSize: 12,
                fontWeight: FontWeight.w400,
                color: Colors.white54,
                textAlign: TextAlign.center,
              ),
            ],
          ),
        ),
      ),
    );
  }
}
