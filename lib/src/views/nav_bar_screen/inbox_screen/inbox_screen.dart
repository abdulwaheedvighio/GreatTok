import 'package:flutter/material.dart';
import 'package:great_oak/src/constants/app_images.dart';
import 'package:great_oak/src/constants/colors.dart';
import 'package:great_oak/src/utils/media_query.dart';
import 'package:great_oak/src/views/nav_bar_screen/inbox_screen/chat_screen.dart';
import 'package:great_oak/src/widget/custom_text_widget.dart';
import 'package:iconsax/iconsax.dart';

class InboxScreen extends StatefulWidget {
  const InboxScreen({super.key});

  @override
  State<InboxScreen> createState() => _InboxScreenState();
}

class _InboxScreenState extends State<InboxScreen> {
  @override
  Widget build(BuildContext context) {
    final isDark = Theme.of(context).brightness == Brightness.dark;

    return Scaffold(
      backgroundColor:
      isDark ? AppColors.darkBackground : AppColors.lightBackground,
      appBar: AppBar(
        automaticallyImplyLeading: false,
        elevation: 0,
        backgroundColor:
        isDark ? AppColors.darkBackground : AppColors.lightBackground,
        title: const CustomTextWidget(
          text: "Inbox",
          fontSize: 18,
          fontWeight: FontWeight.w600,
        ),
      ),

      body: Padding(
        padding: EdgeInsets.symmetric(
          horizontal: screenWidth * 0.040,
          vertical: screenHeight * 0.015,
        ),
        child: Column(
          children: [
            Expanded(
              child: ListView.builder(
                  itemCount: 9,
                  itemBuilder: (context, index){
                    return  Padding(
                      padding: const EdgeInsets.all(8.0),
                      child: _inboxCard(isDark),
                    );
                  }
              ),
            ),
          ],
        ),
      ),
      floatingActionButton: Padding(
        padding: const EdgeInsets.only(bottom: 110), // 👈 yahan se height control
        child: FloatingActionButton(
          onPressed: () {
            // your action
            Navigator.push(context, MaterialPageRoute(builder: (context)=> ChatScreen()));
          },
          backgroundColor: isDark ? AppColors.lightCard : AppColors.darkCard,
          child: Image.asset(AppImages.chatIcon,)
        ),
      ),
      floatingActionButtonLocation: FloatingActionButtonLocation.endFloat,

    );
  }

  /// 🔹 INBOX MESSAGE CARD
  Widget _inboxCard(bool isDark) {
    return GestureDetector(
      onTap: (){
        Navigator.push(context, MaterialPageRoute(builder: (context)=> ChatScreen()));

      },
      child: Container(
        width: double.infinity,
        padding: const EdgeInsets.all(8),
        decoration: BoxDecoration(
          color: isDark ? AppColors.darkCard : AppColors.lightCard,
          borderRadius: BorderRadius.circular(10),
          boxShadow: const [
            BoxShadow(
              blurRadius: 8,
              offset: Offset(0, 4),
            ),
          ],
        ),
        child: Row(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            /// 👤 USER IMAGE
            ClipOval(
              child: Image.asset(
                AppImages.userImage3,
                width: 48,
                height: 48,
                fit: BoxFit.cover,
              ),
            ),

            SizedBox(width: screenWidth * 0.030),

            /// 📝 MESSAGE INFO
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  CustomTextWidget(
                    text: "@creative_soul",
                    fontSize: 14,
                    fontWeight: FontWeight.w600,
                  ),
                  const SizedBox(height: 4),
                  CustomTextWidget(
                    text: "Your content is amazing 👏",
                    fontSize: 13,
                    fontWeight: FontWeight.w400,
                    maxLines: 1,
                    overflow: TextOverflow.ellipsis,
                  ),
                ],
              ),
            ),

            SizedBox(width: screenWidth * 0.020),

            /// ⏰ TIME + ACTION
            Column(
              crossAxisAlignment: CrossAxisAlignment.end,
              children: [
                CustomTextWidget(
                  text: "11:10 AM",
                  fontSize: 11,
                  color: Colors.grey,
                ),
                const SizedBox(height: 6),
                Row(
                  children: [
                    CustomTextWidget(
                      text: "Reply",
                      fontSize: 11,
                      color: Colors.grey,
                    ),
                    SizedBox(width: screenWidth * 0.010,),
                    Icon(
                      Iconsax.message,
                      size: 18,
                      color: AppColors.textPrimaryDark,
                    ),

                  ],
                ),
              ],
            ),

            SizedBox(width: screenWidth * 0.020),

            /// 🎥 VIDEO THUMB
            Container(
              decoration: BoxDecoration(
                borderRadius: BorderRadius.circular(5),
                border: Border.all(
                  color: AppColors.lightBorder,
                )
              ),
              child: ClipRRect(
                borderRadius: BorderRadius.circular(5),
                child: Image.asset(
                  AppImages.greatTokImage,
                  width: 48,
                  height: 48,
                  fit: BoxFit.cover,
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
