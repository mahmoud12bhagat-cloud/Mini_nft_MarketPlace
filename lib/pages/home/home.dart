import 'package:flutter/material.dart';
import 'package:mini_nft_marketplace/pages/home/Home_Widgets/first_list_view.dart';
import 'package:mini_nft_marketplace/pages/home/Home_Widgets/second_list_view.dart';
import 'package:mini_nft_marketplace/pages/home/Home_Widgets/third_list_view.dart';
import 'package:mini_nft_marketplace/pages/home/customs/custom1.dart';
import 'package:mini_nft_marketplace/pages/home/customs/custom3.dart';
import 'package:mini_nft_marketplace/pages/home/customs/custom2.dart';
import 'package:mini_nft_marketplace/pages/resourses/StringsForTitlesApp/strings_app_titles.dart';
import 'package:mini_nft_marketplace/pages/resourses/app_fonts.dart';
import 'package:mini_nft_marketplace/pages/resourses/colors.dart';
import 'package:mini_nft_marketplace/pages/resourses/height/height_value.dart';
import 'package:mini_nft_marketplace/pages/resourses/widthValue/width_value.dart';

class Home extends StatelessWidget {
  Home({super.key});

  @override
  Widget build(BuildContext context) {
    return SafeArea(
      child: Scaffold(
        extendBody: false,
        bottomNavigationBar: Container(
          height: 90,
          decoration: BoxDecoration(
            borderRadius: BorderRadius.circular(50),
            color: Color(0xffFFFFFF).withOpacity(0.1),
          ),
          child: Row(
            children: [
              IconButton(
                onPressed: () {},
                icon: Icon(Icons.home, color: AppColors.white, size: 30),
              ),
              IconButton(onPressed: (){}, icon: Icon(Icons.menu))
            ],
          ),
        ),
        appBar: AppBar(
          backgroundColor: Color(0xff211134),
          title: Text(
            "NFT Marketplace",
            style: TextStyle(
              color: AppColors.white,
              fontSize: AppFonts.f28,
              fontWeight: FontWeight.bold,
            ),
          ),
          centerTitle: true,
        ),

        backgroundColor: Color(0xff211134),
        body: ListView(
          children: [
            Custom1(),
            Container(
              width: double.infinity,
              margin: EdgeInsets.only(
                top: HeightValue.h10,
                bottom: HeightValue.h10,
              ),
              padding: EdgeInsets.symmetric(horizontal: HeightValue.h10),

              child: Text(
                StringsAppTitles.trendingCollections,
                style: TextStyle(
                  color: AppColors.white,
                  fontSize: AppFonts.f20,
                ),
              ),
            ),
            Custom2(),
            ////////////////
            ///
            ////////
            Container(
              width: double.infinity,
              margin: EdgeInsets.only(
                top: HeightValue.h10,
                bottom: HeightValue.h10,
              ),
              padding: EdgeInsets.symmetric(horizontal: HeightValue.h10),

              child: Text(
                StringsAppTitles.bestSeller,
                style: TextStyle(
                  color: AppColors.white,
                  fontSize: AppFonts.f20,
                ),
              ),
            ),
            Custom3(),
          ],
        ),
      ),
    );
  }
}
