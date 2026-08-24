import 'dart:ui';

import 'package:flutter/material.dart';
import 'package:mini_nft_marketplace/pages/OnBoardingPage/imageWidget/image_widget.dart';
import 'package:mini_nft_marketplace/pages/resourses/StringsForTitlesApp/strings_app_titles.dart';
import 'package:mini_nft_marketplace/pages/resourses/app_fonts.dart';
import 'package:mini_nft_marketplace/pages/resourses/colors.dart';
import 'package:mini_nft_marketplace/pages/resourses/height/height_value.dart';
import 'package:mini_nft_marketplace/pages/resourses/radius.dart';
import 'package:mini_nft_marketplace/pages/resourses/sigma_value.dart';
import 'package:mini_nft_marketplace/pages/resourses/widthValue/width_value.dart';
import 'package:mini_nft_marketplace/routes/my_app_routes.dart';

class Onboardingpage extends StatelessWidget {
  const Onboardingpage({super.key});

  @override
  Widget build(BuildContext context) {
    return SafeArea(
      child: Container(
        decoration: BoxDecoration(
          gradient: LinearGradient(
            colors: [
              AppColors.backGroundForOnBoardingPage_1,
              AppColors.backGroundForOnBoardingPage_2,
            ],
          ),
        ),

        child: Scaffold(
          backgroundColor: Colors.transparent,
          body: Stack(
            children: [
              ImageWidget(),
              Column(
                mainAxisAlignment: MainAxisAlignment.spaceAround,
                children: [
                  Container(
                    width: double.infinity,
                    child: Text(
                      textAlign: TextAlign.center,
                      StringsAppTitles.onBoardingTitle,
                      style: TextStyle(
                        fontSize: AppFonts.f36,
                        color: AppColors.white,
                      ),
                    ),
                  ),

                  // Spacer(),
                  SizedBox(
                    child: ClipRRect(
                      borderRadius: BorderRadius.circular(AppRadius.r10),
                      child: BackdropFilter(
                        filter: ImageFilter.blur(
                          sigmaX: SigmaValue.sigma5,
                          sigmaY: SigmaValue.sigma5,
                        ),
                        child: Container(
                          padding: EdgeInsets.only(top: HeightValue.h10),
                          // margin: EdgeInsets.only(bottom: 30),
                          width: WidthValue.w300,
                          height: HeightValue.h165,
                          decoration: BoxDecoration(
                            gradient: LinearGradient(
                              colors: [
                                AppColors.backGroundForOnBoardingPage_1
                                    .withOpacity(0.3),
                                AppColors.backGroundForOnBoardingPage_2
                                    .withOpacity(0.3),
                              ],
                            ),
                            borderRadius: BorderRadius.circular(AppRadius.r20),
                          ),
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.center,
                            children: [
                              Text(
                                StringsAppTitles.firstCustomTitle,
                                style: TextStyle(
                                  color: AppColors.white,
                                  fontSize: AppFonts.f20,
                                  fontWeight: FontWeight.bold,
                                ),
                              ),
                              Text(
                                textAlign: TextAlign.center,
                                StringsAppTitles.secondCustomTitle,
                                style: TextStyle(
                                  color: AppColors.white.withOpacity(0.4),
                                  fontSize: AppFonts.f15,
                                ),
                              ),
                              SizedBox(height: HeightValue.h10),
                              ElevatedButton(
                                style: ElevatedButton.styleFrom(
                                  backgroundColor: AppColors
                                      .backGroundForContainer
                                      .withOpacity(.3),
                                ),
                                onPressed: () {
                                  Navigator.pushNamed(context, RouteNames.home);
                                },
                                child: Text(
                                  StringsAppTitles.buttonTitle,
                                  style: TextStyle(
                                    color: AppColors.white,
                                    fontSize: AppFonts.f18,
                                  ),
                                ),
                              ),
                            ],
                          ),
                        ),
                      ),
                    ),
                  ),
                ],
              ),
            ],
          ),
        ),
      ),
    );
  }
}
