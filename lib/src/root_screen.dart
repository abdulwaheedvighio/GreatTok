import 'package:flutter/material.dart';
import 'package:great_oak/src/constants/colors.dart';
import 'package:great_oak/src/views/nav_bar_screen/dashboard_screen/dashboard_screen.dart';
import 'package:great_oak/src/views/nav_bar_screen/inbox_screen/inbox_screen.dart';
import 'package:great_oak/src/views/nav_bar_screen/post_upload_screen/upload_post_screen.dart';
import 'package:great_oak/src/views/nav_bar_screen/search_screen/search_screen.dart';
import 'package:great_oak/src/views/nav_bar_screen/user_profile_screen/other_profile_screen.dart';
import 'package:great_oak/src/views/nav_bar_screen/user_profile_screen/user_profile_screen.dart';
import 'package:iconsax/iconsax.dart';

class RootScreen extends StatefulWidget {

  static const routeName = "/RootScreen";

  const RootScreen({super.key});

  @override
  State<RootScreen> createState() => _RootScreenState();
}

class _RootScreenState extends State<RootScreen> {
  int selectedIndex = 0;

  final List<IconData> icons = [
    Iconsax.home,
    Iconsax.search_normal_1,
    Iconsax.message,
    Iconsax.user,
  ];

  final List<Widget> screens = const [
    DashboardScreen(),
    SearchScreen(),
    InboxScreen(),
    UserProfileScreen()
  ];


  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.black,
      extendBody: true, // important for floating effect
      body: screens[selectedIndex],


      bottomNavigationBar: Container(
       // margin: const EdgeInsets.fromLTRB(16, 0, 16, 20),
        height: 70,
        child: Stack(
          clipBehavior: Clip.none,
          alignment: Alignment.center,
          children: [

            /// 🔳 Main Bottom Bar
            Container(
              height: 60,
              padding: const EdgeInsets.symmetric(horizontal: 25),
              decoration: BoxDecoration(
                color: AppColors.cardPrimaryColor,
                borderRadius: BorderRadius.circular(4),
                boxShadow: [
                  BoxShadow(
                    color: Colors.black.withValues(alpha: 0.5),
                    blurRadius: 20,
                    spreadRadius: 5,
                    offset: const Offset(0, 10),
                  ),
                ],
              ),
              child: Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  navItem(0),
                  navItem(1),
                  const SizedBox(width: 60),
                  navItem(2),
                  navItem(3),
                ],
              ),
            ),

            /// 🔵 Floating Gradient Button
            Positioned(
              top: -5,
              child: GestureDetector(
                onTap: () {
                  debugPrint("Plus Clicked");
                  Navigator.pushNamed(context, UploadPostScreen.routeName);
                },
                child: Container(
                  height: 55,
                  width: 55,
                  decoration: BoxDecoration(
                    shape: BoxShape.circle,
                    gradient: LinearGradient(
                      colors: [
                        AppColors.primaryPink,
                        AppColors.primaryBlue,
                        AppColors.accentBlue,
                      ],
                      begin: Alignment.topLeft,
                      end: Alignment.bottomRight,
                    ),
                    boxShadow: [
                      BoxShadow(
                        color: AppColors.primaryBlue.withOpacity(0.6),
                        blurRadius: 25,
                        spreadRadius: 3,
                      ),
                    ],
                  ),
                  child: const Icon(
                    Icons.add,
                    color: Colors.white,
                    size: 30,
                  ),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget navItem(int index) {
    final bool isSelected = selectedIndex == index;

    return GestureDetector(
      onTap: () {
        setState(() {
          selectedIndex = index;
        });
      },
      child: AnimatedContainer(
        duration: const Duration(milliseconds: 250),
        padding: const EdgeInsets.all(8),
        decoration: BoxDecoration(
          // color: isSelected
          //     ? AppColors.primaryBlue.withValues(alpha: 0.15)
          //     : Colors.transparent,
          borderRadius: BorderRadius.circular(12),
        ),
        child: Icon(
          icons[index],
          size: 26,
          color: isSelected
              ? AppColors.primaryBlue
              : Colors.grey.shade500,
        ),
      ),
    );
  }
}
