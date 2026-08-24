import 'package:flutter/material.dart';
import 'package:mini_nft_marketplace/pages/OnBoardingPage/onboardingpage.dart';
import 'package:mini_nft_marketplace/pages/home/home.dart';

class MyAppRoutes {
  static Map<String, WidgetBuilder> routes = {
    "${RouteNames.home}": (context) => Home(),

    "${RouteNames.onBoardingPageRoute}": (context) => Onboardingpage(),
  };
}

class RouteNames {
  static const String home = "Home";
  static const String onBoardingPageRoute = "onBoardingPageRoute";
}
