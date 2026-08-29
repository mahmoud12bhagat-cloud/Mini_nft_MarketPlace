import 'package:flutter/material.dart';
import 'package:mini_nft_marketplace/pages/OnBoardingPage/onboardingpage.dart';
import 'package:mini_nft_marketplace/pages/home/home.dart';
import 'package:mini_nft_marketplace/routes/my_app_routes.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      initialRoute: RouteNames.onBoardingPageRoute, 
      debugShowCheckedModeBanner: false,
      routes: MyAppRoutes.routes,
    );
  }
}
