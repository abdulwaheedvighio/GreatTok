import 'package:flutter/material.dart';
import 'package:great_oak/src/constants/colors.dart';
import 'package:great_oak/src/widget/custom_text_widget.dart';
import 'package:iconsax/iconsax.dart';

class AppSettingScreen extends StatefulWidget {
  static const routeName = "/AppSettingScreen";

  const AppSettingScreen({super.key});

  @override
  State<AppSettingScreen> createState() => _AppSettingScreenState();
}

class _AppSettingScreenState extends State<AppSettingScreen> {
  bool pushNotification = true;
  bool likeNotification = true;
  bool commentNotification = true;
  bool followNotification = false;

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
          text: "Settings",
          fontSize: 18,
          fontWeight: FontWeight.w600,
        ),
      ),

      body: SingleChildScrollView(
        child: Padding(
          padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [

              /// 🔹 NOTIFICATION SECTION
              _sectionTitle("Notifications"),
              _settingsCard(
                isDark,
                children: [
                  _settingTile(
                    icon: Iconsax.notification,
                    title: "Push Notifications",
                    subtitle: "Receive app notifications",
                    value: pushNotification,
                    onChanged: (val) =>
                        setState(() => pushNotification = val),
                  ),
                ],
              ),

              const SizedBox(height: 20),

              /// 🔹 INTERACTIONS SECTION
              _sectionTitle("Interactions"),
              _settingsCard(
                isDark,
                children: [
                  _settingTile(
                    icon: Iconsax.like_1,
                    title: "Likes",
                    subtitle: "Notify when someone likes",
                    value: likeNotification,
                    onChanged: (val) =>
                        setState(() => likeNotification = val),
                  ),
                  _divider(),
                  _settingTile(
                    icon: Iconsax.message,
                    title: "Comments",
                    subtitle: "Notify on new comments",
                    value: commentNotification,
                    onChanged: (val) =>
                        setState(() => commentNotification = val),
                  ),
                  _divider(),
                  _settingTile(
                    icon: Iconsax.user_add,
                    title: "New Followers",
                    subtitle: "Notify when someone follows you",
                    value: followNotification,
                    onChanged: (val) =>
                        setState(() => followNotification = val),
                  ),
                ],
              ),
            ],
          ),
        ),
      ),
    );
  }

  /// 🔹 SECTION TITLE
  Widget _sectionTitle(String title) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 8),
      child: CustomTextWidget(
        text: title,
        fontSize: 14,
        fontWeight: FontWeight.w600,
        color: AppColors.textPrimaryDark,
      ),
    );
  }

  /// 🔹 SETTINGS CARD
  Widget _settingsCard(bool isDark, {required List<Widget> children}) {
    return Container(
      decoration: BoxDecoration(
        color: isDark ? AppColors.darkCard : AppColors.lightCard,
        borderRadius: BorderRadius.circular(14),
        boxShadow: const [BoxShadow(blurRadius: 10)],
      ),
      child: Column(children: children),
    );
  }

  /// 🔹 SETTINGS TILE
  Widget _settingTile({
    required IconData icon,
    required String title,
    required String subtitle,
    required bool value,
    required ValueChanged<bool> onChanged,
  }) {
    return ListTile(
      leading: Container(
        padding: const EdgeInsets.all(8),
        decoration: BoxDecoration(
          color: AppColors.primaryPink.withOpacity(0.12),
          shape: BoxShape.circle,
        ),
        child: Icon(icon, color: AppColors.primaryPink, size: 20),
      ),
      title: CustomTextWidget(
        text: title,
        fontSize: 14,
        fontWeight: FontWeight.w500,
      ),
      subtitle: CustomTextWidget(
        text: subtitle,
        fontSize: 12,
        color: Colors.grey,
      ),
      trailing: Switch(
        value: value,
        activeColor: AppColors.primaryPink,
        onChanged: onChanged,
      ),
    );
  }

  Widget _divider() {
    return Divider(
      height: 1,
      thickness: 0.5,
      color: Colors.grey.withOpacity(0.3),
    );
  }
}
