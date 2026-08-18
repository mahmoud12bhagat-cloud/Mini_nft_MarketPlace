import 'package:flutter/cupertino.dart';
import 'package:mini_nft_marketplace/pages/onboardingpage.dart';

class ManagerRoute {
  static Map<String, WidgetBuilder> route = {
    RouteName.routeName: (context) => Onboardingpage(),
  };
}

class RouteName {
  static const routeName = "Onboardingpage";
}

class Images {
  static const String backgroundImage =
      "assets/images/javier-miranda-MrWOCGKFVDg-unsplash 1.png";
}
