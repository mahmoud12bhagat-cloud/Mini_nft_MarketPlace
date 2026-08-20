import 'package:flutter/material.dart';
import 'package:mini_nft_marketplace/classes/fonts/classfont.dart';
import 'package:mini_nft_marketplace/colors/colors.dart';

class SecondTitleInContainer extends StatelessWidget {
  const SecondTitleInContainer({super.key});

  @override
  Widget build(BuildContext context) {
    return Text(
      "You Can Buy and Sell The NFTs Of The Best Artists In The World",
      textAlign: CenterClass.textCenter,
      style: TextStyle(
        color: LinearColors.white,
        fontWeight: AppFontWeight.small,
      ),
    );
  }
}
