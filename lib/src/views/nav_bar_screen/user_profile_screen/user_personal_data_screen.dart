import 'dart:io';
import 'package:flutter/material.dart';
import 'package:great_oak/src/constants/app_images.dart';
import 'package:great_oak/src/constants/colors.dart';
import 'package:great_oak/src/utils/media_query.dart';
import 'package:great_oak/src/widget/custom_elevated_button_widget.dart';
import 'package:great_oak/src/widget/custom_input_field_widget.dart';
import 'package:great_oak/src/widget/custom_text_widget.dart';
import 'package:iconsax/iconsax.dart';
import 'package:image_picker/image_picker.dart';

class UserPersonalDataScreen extends StatefulWidget {
  static const routeName = "/UserPersonalDataScreen";

  const UserPersonalDataScreen({super.key});

  @override
  State<UserPersonalDataScreen> createState() => _UserPersonalDataScreenState();
}

class _UserPersonalDataScreenState extends State<UserPersonalDataScreen> {
  final TextEditingController userNameController = TextEditingController();
  final TextEditingController dateOfBirthController = TextEditingController();
  final TextEditingController tagLineController = TextEditingController();

  final ImagePicker _picker = ImagePicker();
  File? _profileImage;

  /// 📸 Pick Image (Camera / Gallery)
  Future<void> _pickImage(ImageSource source) async {
    final XFile? pickedFile = await _picker.pickImage(
      source: source,
      imageQuality: 80,
    );

    if (pickedFile != null) {
      setState(() {
        _profileImage = File(pickedFile.path);
      });
    }
  }

  /// 🧾 Bottom Sheet
  void _showImagePickerOptions() {
    showModalBottomSheet(
      context: context,
      shape: const RoundedRectangleBorder(
        borderRadius: BorderRadius.vertical(top: Radius.circular(20)),
      ),
      builder: (_) {
        return Padding(
          padding: const EdgeInsets.symmetric(vertical: 20),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              _pickerTile(
                icon: Iconsax.camera,
                title: "Take Photo",
                onTap: () {
                  Navigator.pop(context);
                  _pickImage(ImageSource.camera);
                },
              ),
              _pickerTile(
                icon: Iconsax.gallery,
                title: "Choose from Gallery",
                onTap: () {
                  Navigator.pop(context);
                  _pickImage(ImageSource.gallery);
                },
              ),
            ],
          ),
        );
      },
    );
  }

  Future<void> _pickDate() async {
    final pickedDate = await showDatePicker(
      context: context,
      initialDate: DateTime(2000),
      firstDate: DateTime(1950),
      lastDate: DateTime.now(),
    );

    if (pickedDate != null) {
      dateOfBirthController.text =
      "${pickedDate.day}/${pickedDate.month}/${pickedDate.year}";
    }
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
          icon: const Icon(Iconsax.arrow_circle_left),
          onPressed: () => Navigator.pop(context),
        ),
        title: const CustomTextWidget(
          text: "Personal Data",
          fontSize: 18,
          fontWeight: FontWeight.w600,
        ),
      ),
      body: SingleChildScrollView(
        child: Column(
          children: [
            SizedBox(height: screenHeight * 0.030),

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
                      backgroundImage: _profileImage != null
                          ? FileImage(_profileImage!)
                          : const AssetImage(AppImages.userImage2)
                      as ImageProvider,
                      backgroundColor: Colors.grey.shade200,
                    ),
                  ),

                  /// 📸 CAMERA BUTTON
                  GestureDetector(
                    onTap: _showImagePickerOptions,
                    child: Container(
                      padding: const EdgeInsets.all(8),
                      decoration: BoxDecoration(
                        shape: BoxShape.circle,
                        color: isDark
                            ? AppColors.darkCard
                            : AppColors.lightBackground,
                        boxShadow: const [BoxShadow(blurRadius: 6)],
                      ),
                      child: const Icon(
                        Iconsax.camera,
                        size: 18,
                        color: AppColors.primaryPink,
                      ),
                    ),
                  ),
                ],
              ),
            ),

            SizedBox(height: screenHeight * 0.030),

            /// 🔹 FORM
            Padding(
              padding:
              EdgeInsets.symmetric(horizontal: screenWidth * 0.050),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  _fieldLabel("Username"),
                  CustomInputFieldWidget(
                    controller: userNameController,
                    hintText: "Enter username",
                  ),

                  SizedBox(height: screenHeight * 0.020),

                  _fieldLabel("Date of Birth"),
                  GestureDetector(
                    onTap: _pickDate,
                    child: AbsorbPointer(
                      child: CustomInputFieldWidget(
                        controller: dateOfBirthController,
                        hintText: "DD / MM / YYYY",
                        suffixIcon: Iconsax.calendar,
                      ),
                    ),
                  ),

                  SizedBox(height: screenHeight * 0.020),

                  _fieldLabel("Tag Line"),
                  CustomInputFieldWidget(
                    controller: tagLineController,
                    hintText: "Write something about yourself",
                  ),
                ],
              ),
            ),

            SizedBox(height: screenHeight * 0.040),

            /// 🔹 SAVE BUTTON
            Center(
              child: CustomElevatedButtonWidget(
                width: screenWidth * 0.65,
                text: "SAVE",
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
                 
                },
              ),
            ),

            SizedBox(height: screenHeight * 0.040),
          ],
        ),
      ),
    );
  }

  Widget _fieldLabel(String text) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 6),
      child: CustomTextWidget(
        text: text,
        fontSize: 13,
        fontWeight: FontWeight.w500,
        color: AppColors.textPrimaryDark,
      ),
    );
  }

  Widget _pickerTile({
    required IconData icon,
    required String title,
    required VoidCallback onTap,
  }) {
    return ListTile(
      leading: Icon(icon, color: AppColors.primaryPink),
      title: Text(title),
      onTap: onTap,
    );
  }
}
