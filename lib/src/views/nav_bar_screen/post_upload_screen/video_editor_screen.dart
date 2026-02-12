import 'dart:io';
import 'package:flutter/material.dart';
import 'package:great_oak/src/constants/app_texts.dart';
import 'package:great_oak/src/constants/colors.dart';
import 'package:great_oak/src/utils/media_query.dart';
import 'package:great_oak/src/views/nav_bar_screen/post_upload_screen/successful_post_upload_screen.dart';
import 'package:great_oak/src/widget/chip_button.dart';
import 'package:great_oak/src/widget/custom_elevated_button_widget.dart' show CustomElevatedButtonWidget;
import 'package:great_oak/src/widget/custom_input_field_widget.dart';
import 'package:great_oak/src/widget/custom_text_widget.dart';
import 'package:iconsax/iconsax.dart';
import 'package:video_editor/video_editor.dart';
import 'package:video_player/video_player.dart';
import 'package:path/path.dart' as p;

class VideoEditorScreen extends StatefulWidget {
  final File videoFile;

  const VideoEditorScreen({super.key, required this.videoFile});

  @override
  State<VideoEditorScreen> createState() => _VideoEditorScreenState();
}

class _VideoEditorScreenState extends State<VideoEditorScreen> {
  late VideoEditorController _editorController;
  late VideoPlayerController _playerController;

  bool _exporting = false;
  bool _editingThumbnail = false;
  String _thumbnailText = '';

  final TextEditingController _thumbnailController = TextEditingController();
  final TextEditingController descriptionController = TextEditingController();
  final TextEditingController tagsController = TextEditingController();
  final TextEditingController categoryController = TextEditingController();

  List<String> tags = ["#Cooking", "#QuickRecipes", "#Learning"];
  List<String> categories = ["Skills", "Fitness", "Motivation"];
  int selectedTagIndex = -1;
  int selectedCategoryIndex = -1;

  @override
  void initState() {
    super.initState();

    _editorController = VideoEditorController.file(
      widget.videoFile,
      minDuration: const Duration(seconds: 1),
      maxDuration: const Duration(minutes: 2),
    )..initialize().then((_) {
      if (mounted) setState(() {});
    });

    _playerController = VideoPlayerController.file(widget.videoFile)
      ..initialize().then((_) {
        if (mounted) setState(() {});
        _playerController
          ..setLooping(true)
          ..play();
      });
  }

  @override
  void dispose() {
    _editorController.dispose();
    _playerController.dispose();
    _thumbnailController.dispose();
    descriptionController.dispose();
    tagsController.dispose();
    categoryController.dispose();
    super.dispose();
  }

  Future<void> exportVideo() async {
    if (_exporting) return;
    setState(() => _exporting = true);

    final start = _editorController.startTrim.inSeconds;
    final end = _editorController.endTrim.inSeconds;
    final duration = end - start;
    final videoSize = _editorController.video.value.size;
    final minCrop = _editorController.minCrop;
    final maxCrop = _editorController.maxCrop;

    final cropX = (minCrop.dx * videoSize.width).round();
    final cropY = (minCrop.dy * videoSize.height).round();
    final cropW = ((maxCrop.dx - minCrop.dx) * videoSize.width).round();
    final cropH = ((maxCrop.dy - minCrop.dy) * videoSize.height).round();
    final rotation = _editorController.rotation;

    final outputPath = p.join(
      widget.videoFile.parent.path,
      'edited_${DateTime.now().millisecondsSinceEpoch}.mp4',
    );

    String rotationFilter = '';
    if (rotation == 90) rotationFilter = 'transpose=1';
    if (rotation == 180) rotationFilter = 'transpose=1,transpose=1';
    if (rotation == 270) rotationFilter = 'transpose=2';

    final cropFilter = 'crop=$cropW:$cropH:$cropX:$cropY';
    final filter = rotationFilter.isEmpty ? cropFilter : '$cropFilter,$rotationFilter';

    final command =
        '-ss $start -i "${widget.videoFile.path}" '
        '-t $duration '
        '-vf "$filter" '
        '-preset veryfast '
        '-c:a copy '
        '"$outputPath"';

    // await FFmpegKit.execute(command);

    setState(() => _exporting = false);
    if (!mounted) return;

    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(content: Text("Video saved:\n$outputPath")),
    );
  }

  @override
  Widget build(BuildContext context) {
    final isDark = Theme.of(context).brightness == Brightness.dark;

    if (!_editorController.initialized || !_playerController.value.isInitialized) {
      return const Scaffold(
        body: Center(child: CircularProgressIndicator()),
      );
    }

    return Scaffold(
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
        actions: [
          IconButton(
            icon: _exporting
                ? const CircularProgressIndicator(color: Colors.white)
                : const Icon(Icons.check),
            onPressed: _exporting ? null : exportVideo,
          ),
        ],
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            /// VIDEO PREVIEW
            Container(
              height: 230,
              decoration: BoxDecoration(
                color: Colors.black,
                borderRadius: BorderRadius.circular(14),
              ),
              child: Stack(
                children: [
                  GestureDetector(
                    onTap: () {
                      setState(() {
                        _playerController.value.isPlaying
                            ? _playerController.pause()
                            : _playerController.play();
                      });
                    },
                    child: ClipRRect(
                      borderRadius: BorderRadius.circular(14),
                      child: VideoPlayer(_playerController),
                    ),
                  ),
                  if (!_playerController.value.isPlaying)
                    Positioned.fill(
                      child: Center(
                        child: Container(
                          decoration: BoxDecoration(
                            color: Colors.black45,
                            shape: BoxShape.circle,
                          ),
                          padding: const EdgeInsets.all(14),
                          child: const Icon(Icons.play_arrow, color: Colors.white, size: 30),
                        ),
                      ),
                    ),

                  /// THUMBNAIL LABEL
                  Positioned(
                    bottom: 40,
                    left: 80,
                    child: GestureDetector(
                      onTap: () {
                        setState(() {
                          _editingThumbnail = true;
                          _thumbnailController.text = _thumbnailText;
                        });
                      },
                      child: AnimatedContainer(
                        duration: const Duration(milliseconds: 250),
                        curve: Curves.easeInOut,
                        width: _editingThumbnail ? 200 : 150,
                        height: 38,
                        padding: const EdgeInsets.symmetric(horizontal: 14),
                        decoration: BoxDecoration(
                          color: AppColors.darkCard,
                          borderRadius: BorderRadius.circular(8),
                        ),
                        child: _editingThumbnail
                            ? Center(
                              child: TextField(
                                controller: _thumbnailController,
                                autofocus: true,
                                style: const TextStyle(
                                color: Colors.white,
                                fontWeight: FontWeight.w600,
                                fontSize: 14,
                                ),
                                decoration: const InputDecoration(
                                hintText: "Enter thumbnail label...",
                                hintStyle: TextStyle(color: Colors.white70, fontWeight: FontWeight.w400),
                                border: InputBorder.none,
                                isDense: true,
                                contentPadding: EdgeInsets.symmetric(horizontal: 0, vertical: 0),
                                ),
                                onSubmitted: (value) {
                              setState(() {
                                _thumbnailText = value;
                                _editingThumbnail = false;
                              });
                              },
                              ),
                            )
                            : Center(
                          child: CustomTextWidget(
                            text: _thumbnailText.isEmpty
                                ? "Tap to edit thumbnail"
                                : _thumbnailText,
                            color: Colors.white,
                            fontWeight: FontWeight.w600,
                            fontSize: 13,
                          ),
                        ),
                      ),
                    ),
                  ),
                ],
              ),
            ),

            const SizedBox(height: 20),

            /// TRIM SLIDER
            CustomTextWidget(
              text: "Trim Video",
              fontSize: 16,
              fontWeight: FontWeight.w600,
            ),
            const SizedBox(height: 10),
            Container(
              height: 60,
              padding: const EdgeInsets.symmetric(horizontal: 6),
              child: TrimSlider(controller: _editorController, height: 60),
            ),
            const SizedBox(height: 8),
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                CustomTextWidget(
                    text: "${_editorController.startTrim.inSeconds}s",
                    color: Colors.white70,
                    fontSize: 12),
                CustomTextWidget(
                    text: "${_editorController.video.value.duration.inSeconds}s",
                    color: Colors.white70,
                    fontSize: 12),
                CustomTextWidget(
                    text: "${_editorController.endTrim.inSeconds}s",
                    color: Colors.white70,
                    fontSize: 12),
              ],
            ),

            const SizedBox(height: 24),

            /// DESCRIPTION
            CustomTextWidget(
              text: "Description",
              fontSize: 16,
              fontWeight: FontWeight.w600,
            ),
            const SizedBox(height: 8),
            CustomInputFieldWidget(
              controller: descriptionController,
              hintText: "Add a description for your video",
            ),

            const SizedBox(height: 24),

            /// TAGS
            CustomTextWidget(
              text: "Tags",
              fontSize: 16,
              fontWeight: FontWeight.w600,
            ),
            const SizedBox(height: 8),
            CustomInputFieldWidget(
              controller: tagsController,
              hintText: "Add tags for your video",
            ),
            const SizedBox(height: 8),
            SizedBox(
              height: 42,
              child: SingleChildScrollView(
                scrollDirection: Axis.horizontal,
                child: Row(
                  children: List.generate(tags.length, (index) {
                    return Padding(
                      padding: const EdgeInsets.only(right: 8),
                      child: ChipButton(
                        text: tags[index],
                        isSelected: selectedTagIndex == index,
                        onTap: () {
                          setState(() {
                            selectedTagIndex = index;
                            tagsController.text = tags[index];
                          });
                        },
                      ),
                    );
                  }),
                ),
              ),
            ),

            const SizedBox(height: 24),

            /// CATEGORY
            CustomTextWidget(
              text: "Category",
              fontSize: 16,
              fontWeight: FontWeight.w600,
            ),
            const SizedBox(height: 8),
            CustomInputFieldWidget(
              controller: categoryController,
              hintText: "Select category",
            ),
            const SizedBox(height: 8),
            SizedBox(
              height: 42,
              child: SingleChildScrollView(
                scrollDirection: Axis.horizontal,
                child: Row(
                  children: List.generate(categories.length, (index) {
                    return Padding(
                      padding: const EdgeInsets.only(right: 8),
                      child: ChipButton(
                        text: categories[index],
                        isSelected: selectedCategoryIndex == index,
                        onTap: () {
                          setState(() {
                            selectedCategoryIndex = index;
                            categoryController.text = categories[index];
                          });
                        },
                      ),
                    );
                  }),
                ),
              ),
            ),

            const SizedBox(height: 32),


            Center(
              child: CustomElevatedButtonWidget(
                width: screenWidth * 0.65,
                text: "POST",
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
                  Navigator.pushNamed(context, SuccessfulPostUploadScreen.routeName);
                },
              ),
            ),
          ],
        ),
      ),
    );
  }
}
