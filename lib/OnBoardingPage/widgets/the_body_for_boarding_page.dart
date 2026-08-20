import 'package:flutter/material.dart';
import 'package:mini_nft_marketplace/OnBoardingPage/sizedbox.dart';
import 'package:mini_nft_marketplace/OnBoardingPage/widgets/container.dart';
import 'package:mini_nft_marketplace/OnBoardingPage/widgets/image_on_boarding_page.dart';
import 'package:mini_nft_marketplace/OnBoardingPage/widgets/title_on_boarding_page.dart';
import 'package:mini_nft_marketplace/colors/colors.dart';

class TheBodyForBoardingPage extends StatelessWidget {
  const TheBodyForBoardingPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Container(
      width: double.infinity,
      decoration: BoxDecoration(
        gradient: LinearGradient(
          colors: [LinearColors.lightGrey, LinearColors.lilnearPurple],
        ),
      ),
      child: Stack(
        children: [
          ImageOnBoardingPage(),

          Column(
            children: [
              SizedboxOnBoardingPage(),
              TitleOnBoardingPage(),
              Spacer(),
              ContainerBox(),
              SizedBox(height: 70),
            ],
          ),
        ],
      ),
    );
  }
}
