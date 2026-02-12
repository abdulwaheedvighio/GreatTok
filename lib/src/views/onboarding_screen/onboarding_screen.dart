import 'package:flutter/material.dart';
import 'package:great_oak/src/constants/app_images.dart';
import 'package:great_oak/src/constants/app_text_style.dart';
import 'package:great_oak/src/constants/app_texts.dart';
import 'package:great_oak/src/constants/colors.dart';
import 'package:great_oak/src/models/onboarding_model.dart';
import 'package:great_oak/src/views/auth_screen/login_screen.dart';
import 'package:great_oak/src/widget/custom_elevated_button_widget.dart';

class OnboardingScreen extends StatefulWidget {

  static const routeName = "/OnboardingScreen";

  const OnboardingScreen({super.key});

  @override
  State<OnboardingScreen> createState() => _OnboardingScreenState();
}

class _OnboardingScreenState extends State<OnboardingScreen> {


  final List<OnboardingData> onboardingList = [
    OnboardingData(
      image: AppImages.onboardingImage1,
      title: AppTexts.onboardingTitle1,
      subtitle:
      AppTexts.onboardingSubTitle1,
    ),
    OnboardingData(
      image: AppImages.onboardingImage2,
      title: AppTexts.onboardingTitle2,
      subtitle: AppTexts.onboardingSubTitle2
      //"Watch expert-led content and improve your lifestyle with practical knowledge.",
    ),
    OnboardingData(
      image: AppImages.onboardingImage3,
      title: AppTexts.onboardingTitle3,
      subtitle:
      AppTexts.onboardingSubTitle3,
    ),
  ];


  late PageController _pageController;
  int currentIndex = 0;

  @override
  void initState() {
    super.initState();
    _pageController = PageController();
  }

  @override
  Widget build(BuildContext context) {
    final isDark = Theme.of(context).brightness == Brightness.dark;

    return Scaffold(
      appBar: AppBar(
        elevation: 0,
        backgroundColor:
        isDark ? AppColors.lightBackground : AppColors.lightBackground,
        title: Text(
          "GreatTok",
          style: AppTextStyles.bold24(
            color: AppColors.darkCard,
            fontSize: 22
          ),
        ),
      ),
      body: Container(
        decoration:  BoxDecoration(
          gradient: LinearGradient(
            begin: Alignment.topCenter,
            end: Alignment.bottomLeft,
            colors: isDark
                ? [
              AppColors.darkBackground,
              AppColors.darkBackground,
            ]
                : [
              AppColors.primaryBlue,
              AppColors.primaryCyan,
              AppColors.primaryPink,
            ],
            stops: isDark ? [0.0, 1.0] : [0.0, 0.55, 1.0],
          ),

          /// 🌈 Bottom Glow in Dark Mode
          boxShadow: isDark
              ? [
            BoxShadow(
              color: AppColors.primaryBlue.withValues(alpha: 0.45),
              blurRadius: 40,
              spreadRadius: -5,
              offset: const Offset(0, 25), // 👈 bottom
            ),
            BoxShadow(
              color: AppColors.primaryCyan.withValues(alpha: 0.40),
              blurRadius: 60,
              spreadRadius: -5,
              offset: const Offset(0, 35), // 👈 deeper bottom
            ),
            BoxShadow(
              color: AppColors.primaryPink.withValues(alpha: 0.35),
              blurRadius: 80,
              spreadRadius: -5,
              offset: const Offset(0, 45), // 👈 deepest glow
            ),
          ]
              : [],
        ),
        child: PageView.builder(
          controller: _pageController,
          itemCount: onboardingList.length,
          onPageChanged: (index) {
            setState(() {
              currentIndex = index;
            });
          },
          itemBuilder: (context, index) {
            final data = onboardingList[index];

            return Column(
              children: [
                /// 🔝 White Top Section
                Expanded(
                  flex: 3,
                  child: Container(
                    width: double.infinity,
                    decoration: BoxDecoration(
                      color: AppColors.lightBackground,
                      borderRadius: const BorderRadius.only(
                        bottomLeft: Radius.circular(30),
                        bottomRight: Radius.circular(30),
                      ),
                      // 🔹 Dark Mode Glow/Shadow
                      boxShadow: isDark
                          ? [
                        BoxShadow(
                          color: AppColors.primaryBlue.withOpacity(0.4),
                          blurRadius: 5,
                          spreadRadius: 0,
                          offset: const Offset(0, 10),
                        ),
                        BoxShadow(
                          color: AppColors.primaryCyan.withOpacity(0.35),
                          blurRadius: 5,
                          spreadRadius: -5,
                          offset: const Offset(0, 10),
                        ),
                        BoxShadow(
                          color: AppColors.primaryPink.withOpacity(0.3),
                          blurRadius: 10,
                          spreadRadius: -5,
                          offset: const Offset(0, 20),
                        ),
                      ]
                          : [],
                    ),
                    child: Center(
                      child: Image.asset(
                        data.image,
                        width: 250,
                        height: 250,
                      ),
                    ),
                  ),
                ),



                /// 🔽 Bottom Section
                Expanded(
                  flex: 4,
                  child: Padding(
                    padding: const EdgeInsets.all(18),
                    child: Column(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        Text(
                          data.title,
                          style: AppTextStyles.bold24(
                            color: AppColors.lightBackground,
                            fontSize: 22,
                          ),
                          textAlign: TextAlign.center,
                        ),
                        const SizedBox(height: 12),
                        Text(
                          data.subtitle,
                          style: const TextStyle(
                            color: Colors.white70,
                            fontSize: 14,
                          ),
                          textAlign: TextAlign.center,
                        ),

                        const SizedBox(height: 30),

                        /// 🔵 Dots Indicator
                        Row(
                          mainAxisAlignment: MainAxisAlignment.center,
                          children: List.generate(
                            onboardingList.length,
                                (dotIndex) {
                              final isDark = Theme.of(context).brightness == Brightness.dark;

                              return AnimatedContainer(
                                duration: const Duration(milliseconds: 300),
                                margin: const EdgeInsets.symmetric(horizontal: 4),
                                height: 8,
                                width: currentIndex == dotIndex ? 27 : 10,
                                decoration: BoxDecoration(
                                  color: currentIndex == dotIndex
                                      ? (isDark ? AppColors.primaryPink : AppColors.darkCard) // selected dot color for both modes
                                      : (isDark ? AppColors.lightBackground : AppColors.lightCard), // unselected dot color
                                  borderRadius: BorderRadius.circular(10),
                                ),
                              );
                            },
                          ),
                        ),
                        const SizedBox(height: 30),
                      ],
                    ),
                  ),
                ),
              ],
            );
          },
        ),

      ),
      bottomNavigationBar: Container(
        decoration: BoxDecoration(
          color: AppColors.darkBackground
        ),
        child: SafeArea(
          child: Padding(
            padding: const EdgeInsets.fromLTRB(20, 10, 20, 20),
            child: CustomElevatedButtonWidget(
              text: currentIndex == onboardingList.length - 1
                  ? "Get Started"
                  : "Next",
              borderRadius: 100,
              darkGradientColors: const [
                AppColors.primaryPink,
                AppColors.primaryBlue,
                AppColors.primaryCyan,
              ],
              darkGradientStops: const [0.12, 0.31, 1.0],
              onPressed: () {
                if (currentIndex < onboardingList.length - 1) {
                  _pageController.nextPage(
                    duration: const Duration(milliseconds: 300),
                    curve: Curves.easeInOut,
                  );
                } else {
                  Navigator.push(
                    context,
                    MaterialPageRoute(builder: (_) => LoginScreen()),
                  );
                }
              },
            ),
          ),
        ),
      ),
    );
  }
}
