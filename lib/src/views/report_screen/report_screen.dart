import 'package:flutter/material.dart';
import 'package:great_oak/src/constants/colors.dart';
import 'package:great_oak/src/utils/media_query.dart';
import 'package:great_oak/src/widget/custom_app_bar.dart';
import 'package:great_oak/src/widget/custom_elevated_button_widget.dart';
import 'package:great_oak/src/widget/custom_text_widget.dart';

class ReportScreen extends StatefulWidget {
  static const routeName = "/ReportScreen";
  const ReportScreen({super.key});

  @override
  State<ReportScreen> createState() => _ReportScreenState();
}

class _ReportScreenState extends State<ReportScreen> {

  int selectedValue = 0;


  @override
  Widget build(BuildContext context) {

    final isDark = Theme.of(context).brightness == Brightness.dark;

    return Scaffold(
      backgroundColor: isDark ? AppColors.darkBackground : AppColors.lightBackground,
      appBar: CustomAppBar(
        title: "Why you are reporting this video",
        fontSize: 20,
        maxLine: 2,
      ),
      body: Padding(
        padding: EdgeInsets.symmetric(horizontal: screenWidth * 0.050),
        child: Column(
          children: [
            Column(
              children: [

                SizedBox(height: screenHeight * 0.040,),
                _radioTile(1, "Harassment"),
                SizedBox(height: screenHeight * 0.020,),
                _radioTile(2, "Spam or Scam"),
                SizedBox(height: screenHeight * 0.020,),
                _radioTile(3, "Hate Speech"),
                SizedBox(height: screenHeight * 0.020,),
                _radioTile(4, "Violence"),
                SizedBox(height: screenHeight * 0.020,),
                _radioTile(5, "Other"),
                SizedBox(height: screenHeight * 0.040,),
                Center(
                  child: CustomElevatedButtonWidget(
                    width: screenWidth * 0.65,
                    text: "SUBMIT REPORT",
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
              ],
            ),
          ],
        ),
      ),
    );
  }


  Widget _radioTile(int value, String title) {
    final bool isSelected = selectedValue == value;

    return Container(
      decoration: BoxDecoration(
        color: AppColors.darkCard,
        borderRadius: BorderRadius.circular(10)
      ),
      child: ListTile(
        onTap: () {
          setState(() => selectedValue = value);
        },
        
        leading: Radio<int>(
          value: value,
          groupValue: selectedValue,
          onChanged: (val) {
            setState(() => selectedValue = val!);
          },
        ),
        title: CustomTextWidget(
          text: title,
          fontWeight: FontWeight.w600,
        ),
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(12),
        ),
      ),
    );
  }


}
