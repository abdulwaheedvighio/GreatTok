import 'package:firebase_core/firebase_core.dart';
import 'package:flutter/material.dart';
import 'package:great_oak/src/auth.dart';
import 'package:great_oak/src/root_screen.dart';
import 'package:great_oak/src/theme/app_theme.dart';
import 'package:great_oak/src/utils/media_query.dart';
import 'package:great_oak/src/views/auth_screen/login_screen.dart';
import 'package:great_oak/src/views/continue_phone_number_screen/continue_phone_number_screen.dart';
import 'package:great_oak/src/views/nav_bar_screen/comment_screen/commnet_screen.dart';
import 'package:great_oak/src/views/nav_bar_screen/post_upload_screen/successful_post_upload_screen.dart';
import 'package:great_oak/src/views/nav_bar_screen/post_upload_screen/upload_post_screen.dart';
import 'package:great_oak/src/views/nav_bar_screen/user_profile_screen/app_setting_screen.dart';
import 'package:great_oak/src/views/nav_bar_screen/user_profile_screen/other_profile_screen.dart';
import 'package:great_oak/src/views/nav_bar_screen/user_profile_screen/user_personal_data_screen.dart';
import 'package:great_oak/src/views/onboarding_screen/onboarding_screen.dart';
import 'package:great_oak/src/views/otp_verification_screen/add_user_name_screen.dart';
import 'package:great_oak/src/views/otp_verification_screen/otp_verification_screen.dart';
import 'package:great_oak/src/views/otp_verification_screen/user_birthday_screen.dart';
import 'package:great_oak/src/views/report_screen/report_screen.dart';
import 'package:great_oak/src/views/splash_screen/splash_screen.dart';

void main() {

  WidgetsFlutterBinding.ensureInitialized();
  Firebase.initializeApp();
  runApp(MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {

    screenWidth = MediaQuery.of(context).size.width;
    screenHeight = MediaQuery.of(context).size.height;

    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'Great Oak App',
      // Theme setup
      theme: AppThemes.lightTheme,       // Light theme
      darkTheme: AppThemes.darkTheme,    // Dark theme
      themeMode: ThemeMode.dark,       // System decides light/dark
      // Home Screen
      home: Auth(),
      routes: {
        SplashScreen.routeName : (context) => SplashScreen(),
        OnboardingScreen.routeName : (context) => OnboardingScreen(),
        LoginScreen.routeName : (context) => LoginScreen(),
        ContinuePhoneNumberScreen.routeName : (context)=> ContinuePhoneNumberScreen(),
        OtpVerificationScreen.routeName : (context) => OtpVerificationScreen(),
        RootScreen.routeName : (context) => RootScreen(),
        UserPersonalDataScreen.routeName : (context) => UserPersonalDataScreen(),
        AppSettingScreen.routeName : (context)=> AppSettingScreen(),
        UploadPostScreen.routeName : (context)=> UploadPostScreen(),
        ReportScreen.routeName : (context) => ReportScreen(),
        OtherUserProfileScreen.routeName : (context) => OtherUserProfileScreen(),
        CommentScreen.routeName : (context) => CommentScreen(),
        AddUserNameScreen.routeName : (context) => AddUserNameScreen(),
        UserBirthdayScreen.routeName : (context) => UserBirthdayScreen(),
        SuccessfulPostUploadScreen.routeName : (context) => SuccessfulPostUploadScreen(),
      },
    );
  }
}
