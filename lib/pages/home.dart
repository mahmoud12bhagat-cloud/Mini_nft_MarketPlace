import 'package:flutter/material.dart';
import 'package:mini_nft_marketplace/OnBoardingPage/sizedbox.dart';
import 'package:mini_nft_marketplace/classes/classmanager.dart';
import 'package:mini_nft_marketplace/classes/fonts/classfont.dart';
import 'package:mini_nft_marketplace/colors/colors.dart';
import 'package:mini_nft_marketplace/pages/home/design/design_home_radius.dart';
import 'package:mini_nft_marketplace/pages/home/design/home_height_width.dart';
// import 'package:mini_nft_marketplace/pages/home/design/home_listOfImages.dart';
import 'package:mini_nft_marketplace/pages/home/design/image_positioned.dart';

class Home extends StatefulWidget {
  const Home({super.key});

  @override
  State<Home> createState() => _HomeState();
}

class _HomeState extends State<Home> {
  List<Map> listOfImages = [
    {"img": "assets/images/image.png", "title": "Art"},
    {"img": "assets/images/image1.png", "title": "Abstract"},
    {"img": "assets/images/image2.png", "title": "Music"},
  ];
  @override
  Widget build(BuildContext context) {
    return SafeArea(
      child: Scaffold(
        appBar: AppBar(
          centerTitle: true,
          backgroundColor: Color(0xff211134),
          title: Text(
            StringTitles.homtTitle,
            style: TextStyle(
              fontSize: TitleFont.titleFont,
              fontWeight: AppFontWeight.bold,
              color: LinearColors.white,
            ),
          ),
        ),
        backgroundColor: Color(0xff211134),
        body: SizedBox(
          width: double.infinity,
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.center,
            children: [
              SizedBox(
                height: 160,
                child: ListView.separated(
                  itemBuilder: (context, index) {
                    return ImagePositioned(
                      img: listOfImages[index]["img"],
                      title: listOfImages[index]["title"],
                    );
                  },
                  scrollDirection: Axis.horizontal,
                  separatorBuilder: (context, index) {
                    return SizedBox(width: 10);
                  },
                  itemCount: listOfImages.length,
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
