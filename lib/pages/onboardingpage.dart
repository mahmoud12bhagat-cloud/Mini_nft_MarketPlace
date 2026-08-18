import 'dart:ui';

import 'package:flutter/material.dart';
import 'package:mini_nft_marketplace/classes/classmanager.dart';
import 'package:mini_nft_marketplace/classes/fonts/classfont.dart';
import 'package:mini_nft_marketplace/colors/colors.dart';

class Onboardingpage extends StatefulWidget {
  const Onboardingpage({super.key});

  @override
  State<Onboardingpage> createState() => _OnboardingpageState();
}

class _OnboardingpageState extends State<Onboardingpage> {
  @override
  Widget build(BuildContext context) {
    return SafeArea(
      child: Scaffold(
        appBar: AppBar(),
        body: Container(
          width: double.infinity,
          decoration: BoxDecoration(
            gradient: LinearGradient(
              colors: [LinearColors.lightGrey, LinearColors.lilnearPurple],
            ),
          ),
          child: Stack(
            children: [
              Image(
                width: double.infinity,
                fit: BoxFit.cover,
                image: AssetImage(
                  "assets/images/javier-miranda-MrWOCGKFVDg-unsplash 1.png",
                ),
              ),

              Column(
                children: [
                  SizedBox(height: 70),
                  Container(
                    padding: EdgeInsets.all(10),
                    width: double.infinity,
                    child: Text(
                      "Welcome to  \nNFT Marketplace",
                      textAlign: TextAlign.start,
                      style: TextStyle(
                        fontSize: TitleFont.titleFont,
                        fontWeight: AppFontWeight.bold,
                        color: Colors.white,
                      ),
                    ),
                  ),
                  Spacer(),
                  ClipRRect(
                    borderRadius: BorderRadius.circular(10),
                    child: BackdropFilter(
                      filter: ImageFilter.blur(sigmaX: 5, sigmaY: 5),
                      child: Container(
                        alignment: Alignment.center,
                        // margin: EdgeInsets.only(bottom: 15),
                        padding: EdgeInsets.symmetric(vertical: 15),
                        width: 300,
                        height: 200,
                        decoration: BoxDecoration(
                          color: LinearColors.white.withOpacity(0.1),
                          // borderRadius: BorderRadius.circular(10),
                        ),
                        child: Column(
                          children: [
                            Text(
                              "Explore and Mint NFTs",
                              style: TextStyle(
                                color: LinearColors.white,
                                fontWeight: AppFontWeight.bold,
                                fontSize: TitleFont.font20,
                              ),
                            ),
                            Text(
                              "You Can Buy and Sell The NFTs Of The Best Artists In The World",
                              textAlign: TextAlign.center,
                              style: TextStyle(
                                color: LinearColors.white,
                                fontWeight: AppFontWeight.small,
                              ),
                            ),
                            SizedBox(height: 20),
                            ElevatedButton(
                              style: ElevatedButton.styleFrom(),
                              onPressed: () {},
                              child: Text("Get Started Now"),
                            ),
                          ],
                        ),
                      ),
                    ),
                  ),
                  SizedBox(height: 70),
                ],
              ),
            ],
          ),
        ),
      ),
    );
  }
}
