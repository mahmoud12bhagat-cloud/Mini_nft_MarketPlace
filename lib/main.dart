import 'package:flutter/material.dart';
import 'package:mini_nft_marketplace/classes/classmanager.dart';

void main() {
  runApp(MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      initialRoute: RouteName.routeName,
      routes: ManagerRoute.route,
    );
  }
}
