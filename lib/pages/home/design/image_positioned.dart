import 'package:flutter/material.dart';
import 'package:mini_nft_marketplace/classes/fonts/classfont.dart';
import 'package:mini_nft_marketplace/colors/colors.dart';
import 'package:mini_nft_marketplace/pages/home/design/design_home_radius.dart';
import 'package:mini_nft_marketplace/pages/home/design/home_images.dart';

class ImagePositioned extends StatelessWidget {
  final String img;
  final String title;
  const ImagePositioned({super.key, required this.img, required this.title});

  @override
  Widget build(BuildContext context) {
    return Stack(
      children: [
        ClipRRect(
          borderRadius: DesignHomeRadius.r26,
          child: Image.asset(img, width: 280, height: 186),
        ),
        Positioned(
          bottom: 20,
          left: 20,
          child: Container(
            alignment: Alignment.center,
            width: 250,
            height: 30,
            margin: EdgeInsets.only(right: 0),
            child: Text(
              title,
              textAlign: TextAlign.center,
              style: TextStyle(
                fontSize: TitleFont.font20,
                color: LinearColors.white,
                fontWeight: AppFontWeight.medium,
              ),
            ),
          ),
        ),
      ],
    );
  }
}
