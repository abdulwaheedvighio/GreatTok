import 'package:flutter/material.dart';
import 'package:flutter_spinkit/flutter_spinkit.dart';
import 'package:great_oak/src/constants/app_images.dart';
import 'package:great_oak/src/constants/colors.dart';
import 'package:great_oak/src/utils/media_query.dart';
import 'package:great_oak/src/views/onboarding_screen/onboarding_screen.dart';

class SplashScreen extends StatefulWidget {

  static const routeName = "/SplashScreen";

  const SplashScreen({super.key});

  @override
  State<SplashScreen> createState() => _SplashScreenState();
}

class _SplashScreenState extends State<SplashScreen> {

  @override
  void initState() {
    // TODO: implement initState
    super.initState();

    Future.delayed(Duration(seconds: 3),(){
      Navigator.push(context, MaterialPageRoute(builder: (context)=>OnboardingScreen()));
    });
  }

  @override
  Widget build(BuildContext context) {
    final isDark = Theme.of(context).brightness == Brightness.dark;

    return Scaffold(
      backgroundColor:
      isDark ? AppColors.darkBackground : AppColors.lightBackground,
      body: Center(
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            Image.asset(
              AppImages.appLogo,
              width: 170,
              height: 170,
            ),

            SizedBox(height: screenHeight * 0.070),

            // 🔥 Gradient circular loader
            ShaderMask(
              shaderCallback: (Rect bounds) {
                return SweepGradient(
                  colors: [
                    AppColors.primaryPink,
                    AppColors.primaryBlue,
                    AppColors.primaryCyan,
                    AppColors.primaryPink,
                  ],
                ).createShader(bounds);
              },
              child: const SpinKitFadingCircle(
                size: 48,          // 👈 tab loader jaisa size
                color: Colors.white,
              ),
            ),


          ],
        ),
      ),
    );
  }
}
