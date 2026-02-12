import 'package:flutter/material.dart';
import 'package:great_oak/src/constants/app_images.dart';
import 'package:great_oak/src/constants/colors.dart';
import 'package:great_oak/src/utils/media_query.dart';
import 'package:great_oak/src/views/nav_bar_screen/search_screen/widget/video_container_widget.dart';
import 'package:great_oak/src/widget/chip_button.dart';
import 'package:great_oak/src/widget/custom_input_field_widget.dart';
import 'package:great_oak/src/widget/custom_text_widget.dart';
import 'package:iconsax/iconsax.dart';

class SearchScreen extends StatefulWidget {
  const SearchScreen({super.key});

  @override
  State<SearchScreen> createState() => _SearchScreenState();
}

class _SearchScreenState extends State<SearchScreen> {

  int selectedIndex = 0;

  final TextEditingController searchController = TextEditingController();

  List<String> chips = [
    "All",
    "Entertainment",
    "Sports",
    "Game",
    "Daily Life",
    "AI"
  ];

  List<Map<String,String>> posts = [
    {
      "postImage":"assets/images/onboarding_images/post_image.jpg",
      "title":"Day In Kitchen",
    },
    {
      "postImage":"assets/images/onboarding_images/post_image1.jpg",
      "title":"Day In Kitchen",
    },


  ];

  @override
  Widget build(BuildContext context) {

    final isDark = Theme.of(context).brightness == Brightness.dark;

    return Scaffold(
      backgroundColor: isDark ? AppColors.darkBackground : AppColors.lightBackground,
      body: Padding(
        padding: EdgeInsets.symmetric(horizontal: screenWidth * 0.030,vertical: screenHeight * 0.015),
        child: Column(
          children: [
            SizedBox(height: screenHeight * 0.060,),
            SizedBox(
              height: screenHeight * 0.054,
              child: CustomInputFieldWidget(
                controller: searchController,
                prefixIcon: Iconsax.search_normal,
                hintText: "Discover topics of your choice",

              ),
            ),
            SizedBox(height: screenHeight * 0.010,),
            SizedBox(
              height: 45,
              child: SingleChildScrollView(
                scrollDirection: Axis.horizontal,
                child: Row(
                  children: List.generate(chips.length, (index) {
                    return Padding(
                      padding: const EdgeInsets.only(right: 6),
                      child: ChipButton(
                        text: chips[index],
                        isSelected: selectedIndex == index,
                        onTap: () {
                          setState(() {
                            selectedIndex = index;
                          });
                        },
                      ),
                    );
                  }),
                ),
              ),
            ),
            SizedBox(height: screenHeight * 0.020,),
            Expanded(
              child: ListView.builder(
                itemCount: posts.length,
                itemBuilder: (context, index) {
                  final data = posts[index]; // 👈 this is already the map for current index
                  return Padding(
                    padding: const EdgeInsets.all(8.0),
                    child: VideoContainerWidget(
                      postImage: data["postImage"]!, // 👈 use keys directly
                      title: data["title"]!,
                    ),
                  );
                },
              ),
            ),



          ],
        ),
      ),
    );
  }
}
