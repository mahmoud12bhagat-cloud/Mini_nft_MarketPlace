import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';
import 'package:mini_nft_marketplace/pages/resourses/StringsForTitlesApp/strings_app_titles.dart';
import 'package:mini_nft_marketplace/pages/resourses/app_fonts.dart';
import 'package:mini_nft_marketplace/pages/resourses/colors.dart';
import 'package:mini_nft_marketplace/pages/resourses/height/height_value.dart';
import 'package:mini_nft_marketplace/pages/resourses/widthValue/width_value.dart';
import 'package:mini_nft_marketplace/pages/status/custom_category.dart';
import 'package:mini_nft_marketplace/pages/status/custom_state.dart';

class StatePage extends StatefulWidget {
  const StatePage({super.key});

  @override
  State<StatePage> createState() => _StatePageState();
}

class _StatePageState extends State<StatePage> {
  final List<Map> imagesName = [
    {"Name": "Azumi", "img": "assets/images/firstListView/image.png"},
    {"Name": "Hape Prime", "img": "assets/images/firstListView/image1.png"},
    {"Name": "Crypto", "img": "assets/images/firstListView/image2.png"},
    {"Name": "Ape Club0", "img": "assets/images/secondListView/image.png"},
    {"Name": "Bat", "img": "assets/images/secondListView/image1.png"},
    {"Name": "Muntat", "img": "assets/images/secondListView/image2.png"},
  ];
  int itemIndex = 0;

  @override
  Widget build(BuildContext context) {
    dynamic mediaQuery = MediaQuery.of(context).size.height - 400;
    return Scaffold(
      backgroundColor: Color(0xff211134),
      body: SingleChildScrollView(
        physics: NeverScrollableScrollPhysics(),
        child: Column(
          children: [
            Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                CustomState(
                  title: StringsAppTitles.rank,
                  customIcon: Icon(
                    Icons.stacked_bar_chart_rounded,
                    color: const Color.fromARGB(131, 158, 158, 158),
                  ),
                  isActive: itemIndex == 0,
                  onTAB: () {
                    setState(() {
                      itemIndex = 0;
                    });
                  },
                ),
                SizedBox(width: HeightValue.h20),
                CustomState(
                  title: "Activity",
                  customIcon: Icon(
                    Icons.stacked_line_chart,
                    color: const Color.fromARGB(122, 158, 158, 158),
                  ),
                  isActive: itemIndex == 1,
                  onTAB: () {
                    setState(() {
                      itemIndex = 1;
                    });
                  },
                ),
              ],
            ),
            // SizedBox(height: HeightValue.h20),
            Divider(color: Colors.grey),
            SizedBox(height: 30),
            Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                CustomCategory(
                  title: StringsAppTitles.category,
                  categoryIcon: Icon(Icons.category, color: AppColors.white),
                  arrowIcon: Icon(
                    Icons.arrow_drop_down,
                    color: AppColors.white,
                  ),
                ),
                SizedBox(width: 10),
                CustomCategory(
                  title: StringsAppTitles.chains,
                  categoryIcon: Icon(Icons.link, color: AppColors.white),
                  arrowIcon: Icon(
                    Icons.arrow_drop_down,
                    color: AppColors.white,
                  ),
                ),
              ],
            ),
            SizedBox(height: 20),
            ListView.builder(
              shrinkWrap: true,
              itemCount: imagesName.length,
              itemBuilder: (context, index) {
                return Container(
                  padding: EdgeInsets.symmetric(horizontal: 10),
                  child: Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      Row(
                        children: [
                          Text(
                            "$index",
                            style: TextStyle(
                              color: AppColors.white,
                              fontSize: AppFonts.f20,
                            ),
                          ),
                          SizedBox(width: 10),
                          ClipRRect(
                            borderRadius: BorderRadius.circular(10),
                            child: Image.asset(
                              imagesName[index]["img"],
                              width: 39,
                              height: 39,
                              fit: BoxFit.cover,
                            ),
                          ),
                          SizedBox(width: 10),
                          Column(
                            children: [
                              Text(
                                imagesName[index]["Name"],
                                style: TextStyle(color: AppColors.white),
                              ),
                              Text(
                                "view Info",
                                style: TextStyle(color: AppColors.white),
                              ),
                            ],
                          ),
                        ],
                      ),
                      Row(
                        children: [
                          Icon(Icons.apps_rounded, color: AppColors.white),
                          SizedBox(width: 10),
                          Column(
                            children: [
                              Text(
                                "1245103.157",
                                style: TextStyle(
                                  fontSize: AppFonts.f18,
                                  color: AppColors.white,
                                ),
                              ),
                              Text(
                                "3.99 %",
                                style: TextStyle(
                                  fontSize: AppFonts.f15,
                                  color: const Color.fromARGB(255, 30, 247, 37),
                                ),
                              ),
                            ],
                          ),
                        ],
                      ),
                    ],
                  ),
                );
              },
            ),
          ],
        ),
      ),
    );
  }
}
