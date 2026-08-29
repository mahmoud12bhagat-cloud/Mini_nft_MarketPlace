import 'dart:ui';

import 'package:flutter/material.dart';
import 'package:mini_nft_marketplace/pages/home/Home_Page/home_page.dart';
// import 'package:mini_nft_marketplace/pages/home/Home_Widgets/first_list_view.dart';
// import 'package:mini_nft_marketplace/pages/home/Home_Widgets/second_list_view.dart';
// import 'package:mini_nft_marketplace/pages/home/Home_Widgets/third_list_view.dart';
import 'package:mini_nft_marketplace/pages/home/customs/custom1.dart';
import 'package:mini_nft_marketplace/pages/home/customs/custom3.dart';
import 'package:mini_nft_marketplace/pages/home/customs/custom2.dart';
import 'package:mini_nft_marketplace/pages/resourses/StringsForTitlesApp/strings_app_titles.dart';
import 'package:mini_nft_marketplace/pages/resourses/app_fonts.dart';
import 'package:mini_nft_marketplace/pages/resourses/colors.dart';
import 'package:mini_nft_marketplace/pages/resourses/height/height_value.dart';
import 'package:mini_nft_marketplace/pages/status/state.dart';
// import 'package:mini_nft_marketplace/pages/resourses/widthValue/width_value.dart';

class Home extends StatefulWidget {
  const Home({super.key});

  @override
  State<Home> createState() => _HomeState();
}

final List<String> title = ["NFT Marketplace", "State"];

class _HomeState extends State<Home> {
  bool isHome = true;
  int index = 0;
  @override
  Widget build(BuildContext context) {
    final List<Widget> pages = [HomePage(), StatePage()];
    // double mediaQueryForWidth = MediaQuery.of(context).size.width;
    return SafeArea(
      child: Scaffold(
        extendBody: false,

        bottomNavigationBar: SizedBox(
          height: 122,
          child: Stack(
            clipBehavior: Clip.none,
            children: [
              // Bottom Navigation Bar
              Positioned(
                left: 0,
                right: 0,
                bottom: 0,
                child: ClipRRect(
                  borderRadius: BorderRadius.circular(50),
                  child: BackdropFilter(
                    filter: ImageFilter.blur(sigmaX: 100, sigmaY: 100),
                    child: Container(
                      height: 90,
                      alignment: Alignment.center,
                      decoration: BoxDecoration(
                        borderRadius: BorderRadius.circular(50),
                        color: Color(0xffFFFFF),
                      ),
                      child: Row(
                        mainAxisAlignment: MainAxisAlignment.spaceAround,
                        children: [
                          IconButton(
                            onPressed: () {
                              setState(() {
                                index = 0;
                                isHome = true;
                              });
                            },
                            icon: Icon(
                              Icons.home,
                              color: AppColors.white,
                              size: 30,
                            ),
                          ),

                          IconButton(
                            onPressed: () {
                              setState(() {
                                index = 1;
                                isHome = false;
                              });
                            },
                            icon: Icon(
                              Icons.stacked_bar_chart,
                              color: AppColors.white,
                              size: 30,
                            ),
                          ),

                          // مكان زرار +
                          SizedBox(width: 50),
                          IconButton(
                            onPressed: () {},
                            icon: Icon(
                              Icons.search,
                              color: AppColors.white,
                              size: 30,
                            ),
                          ),

                          IconButton(
                            onPressed: () {},
                            icon: Icon(
                              Icons.person,
                              color: AppColors.white,
                              size: 30,
                            ),
                          ),
                        ],
                      ),
                    ),
                  ),
                ),
              ),

              Positioned(
                top: 0,
                left: 0,
                right: 0,
                child: Center(
                  child: Container(
                    width: 60,
                    height: 60,
                    decoration: ShapeDecoration(
                      color: AppColors.white,
                      shape: StarBorder.polygon(sides: 6, pointRounding: .5),
                    ),
                    child: IconButton(
                      onPressed: () {},
                      icon: Icon(Icons.add, size: 35),
                    ),
                  ),
                ),
              ),
            ],
          ),
        ),

        appBar: AppBar(
          backgroundColor: Color(0xff211134),
          title: Text(
            title[index],
            style: TextStyle(
              color: AppColors.white,
              fontSize: AppFonts.f28,
              fontWeight: FontWeight.bold,
            ),
          ),
          actions: isHome
              ? null
              : [Icon(Icons.more_horiz, color: AppColors.white)],
          centerTitle: true,
        ),

        backgroundColor: Color(0xff211134),
        body: pages[index],
      ),
    );
  }
}
