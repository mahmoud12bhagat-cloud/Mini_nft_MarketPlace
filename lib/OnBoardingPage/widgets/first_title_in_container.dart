import 'package:flutter/material.dart';
import 'package:mini_nft_marketplace/classes/fonts/classfont.dart';
import 'package:mini_nft_marketplace/colors/colors.dart';

class FirstTitleInContainer extends StatelessWidget {
  const FirstTitleInContainer({super.key});

  @override
  Widget build(BuildContext context) {
    return Text(
      "Explore and Mint NFTs",
      style: TextStyle(
        color: LinearColors.white,
        fontWeight: AppFontWeight.bold,
        fontSize: TitleFont.font20,
      ),
    );
  }
}
