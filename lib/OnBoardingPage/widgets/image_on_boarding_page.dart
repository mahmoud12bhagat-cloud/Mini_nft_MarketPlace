import 'package:flutter/material.dart';
import 'package:mini_nft_marketplace/classes/fonts/classfont.dart';

class ImageOnBoardingPage extends StatelessWidget {
  const ImageOnBoardingPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Image(
      width: double.infinity,
      fit: ImageClass.cover,
      image: AssetImage(
        "assets/images/javier-miranda-MrWOCGKFVDg-unsplash 1.png",
      ),
    );
  }
}
