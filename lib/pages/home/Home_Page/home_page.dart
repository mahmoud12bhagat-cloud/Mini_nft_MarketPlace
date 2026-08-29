import 'package:flutter/material.dart';
import 'package:mini_nft_marketplace/pages/home/customs/custom1.dart';
import 'package:mini_nft_marketplace/pages/home/customs/custom2.dart';
import 'package:mini_nft_marketplace/pages/home/customs/custom3.dart';
import 'package:mini_nft_marketplace/pages/resourses/StringsForTitlesApp/strings_app_titles.dart';
import 'package:mini_nft_marketplace/pages/resourses/app_fonts.dart';
import 'package:mini_nft_marketplace/pages/resourses/colors.dart';
import 'package:mini_nft_marketplace/pages/resourses/height/height_value.dart';

class HomePage extends StatelessWidget {
  const HomePage({super.key});

  @override
  Widget build(BuildContext context) {
    return ListView(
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
            style: TextStyle(color: AppColors.white, fontSize: AppFonts.f20),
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
            style: TextStyle(color: AppColors.white, fontSize: AppFonts.f20),
          ),
        ),
        Custom3(),
      ],
    );
  }
}
