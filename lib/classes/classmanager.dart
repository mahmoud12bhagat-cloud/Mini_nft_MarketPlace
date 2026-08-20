import 'package:flutter/cupertino.dart';
import 'package:mini_nft_marketplace/pages/home.dart';
import 'package:mini_nft_marketplace/pages/onboardingpage.dart';

class ManagerRoute {
  static Map<String, WidgetBuilder> route = {
    RouteName.routeName: (context) => Onboardingpage(),
    RouteName.homePage: (context) => Home(),
  };
}

class RouteName {
  static const routeName = "Onboardingpage";
  static const homePage = "Home";
}

class Images {
  static const String backgroundImage =
      "assets/images/javier-miranda-MrWOCGKFVDg-unsplash 1.png";
}

class StringTitles {
  static const homtTitle = "NFT Marketplace";
}
