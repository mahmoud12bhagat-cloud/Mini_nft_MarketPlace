import 'package:flutter/material.dart';

class ImageWidget extends StatelessWidget {
  const ImageWidget({super.key});

  @override
  Widget build(BuildContext context) {
    return Image.asset(
      width: double.infinity,
      fit: BoxFit.cover,
      "assets/images/javier-miranda-MrWOCGKFVDg-unsplash 1.png",
    );
  }
}
