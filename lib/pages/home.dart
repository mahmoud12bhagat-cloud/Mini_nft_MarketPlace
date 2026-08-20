import 'package:flutter/material.dart';
import 'package:mini_nft_marketplace/OnBoardingPage/sizedbox.dart';
import 'package:mini_nft_marketplace/classes/fonts/classfont.dart';
import 'package:mini_nft_marketplace/colors/colors.dart';

class Home extends StatefulWidget {
  const Home({super.key});

  @override
  State<Home> createState() => _HomeState();
}

class _HomeState extends State<Home> {
  List<Map> images = [
    {"img": "assets/images/image.png", "title": "Art"},
    {"img": "image (1).png", "title": "Abstract"},
    {"img": "image (2).png", "title": "Music"},
  ];
  @override
  Widget build(BuildContext context) {
    return SafeArea(
      child: Scaffold(
        backgroundColor: Color(0xff211134),
        body: SizedBox(
          width: double.infinity,
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.center,
            children: [
              SizedboxOnBoardingPage(),
              Text(
                "NFT Marketplace",
                style: TextStyle(
                  fontSize: TitleFont.titleFont,
                  fontWeight: AppFontWeight.bold,
                  color: LinearColors.white,
                ),
              ),
              SizedBox(
                height: 120,
                child: PageView.builder(
                  
                  controller: PageController(viewportFraction: 0.8),
                  itemCount: images.length,
                  itemBuilder: (context, index) {
                    return Container(
                      width: 200,
                      height: 120,
                      decoration: BoxDecoration(
                        color: LinearColors.white,
                        borderRadius: BorderRadius.circular(10),
                      ),
                      child: Image.asset(images[index]["img"]),
                    );
                  },
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
