// import 'dart:ui';

import 'package:flutter/material.dart';
import 'package:mini_nft_marketplace/OnBoardingPage/widgets/the_body_for_boarding_page.dart';
// import 'package:mini_nft_marketplace/OnBoardingPage/sizedbox.dart';
// import 'package:mini_nft_marketplace/OnBoardingPage/widgets/container.dart';
// import 'package:mini_nft_marketplace/OnBoardingPage/widgets/container_button.dart';
// import 'package:mini_nft_marketplace/OnBoardingPage/widgets/first_title_in_container.dart';
// import 'package:mini_nft_marketplace/OnBoardingPage/widgets/image_on_boarding_page.dart';
// import 'package:mini_nft_marketplace/OnBoardingPage/widgets/second_title_in_container.dart';
// import 'package:mini_nft_marketplace/OnBoardingPage/widgets/sizedbox_in_container.dart';
// import 'package:mini_nft_marketplace/OnBoardingPage/widgets/the_body_for_boarding_page.dart';
// import 'package:mini_nft_marketplace/OnBoardingPage/widgets/title_on_boarding_page.dart';
// // import 'package:mini_nft_marketplace/classes/classmanager.dart';
// import 'package:mini_nft_marketplace/classes/fonts/classfont.dart';
// import 'package:mini_nft_marketplace/colors/colors.dart';

class Onboardingpage extends StatefulWidget {
  const Onboardingpage({super.key});

  @override
  State<Onboardingpage> createState() => _OnboardingpageState();
}

class _OnboardingpageState extends State<Onboardingpage> {
  @override
  Widget build(BuildContext context) {
    return SafeArea(
      child: Scaffold(appBar: AppBar(), body: TheBodyForBoardingPage()),
    );
  }
}
