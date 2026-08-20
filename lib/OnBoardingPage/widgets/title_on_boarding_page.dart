import 'package:flutter/material.dart';
import 'package:mini_nft_marketplace/classes/fonts/classfont.dart';

class TitleOnBoardingPage extends StatelessWidget {
  const TitleOnBoardingPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: AppPadding.allPadding,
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
    );
  }
}
