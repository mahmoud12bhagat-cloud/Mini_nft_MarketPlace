import 'dart:ui';

import 'package:flutter/material.dart';
import 'package:mini_nft_marketplace/colors/colors.dart';

class TitleFont {
  static const double titleFont = 36;
  static const double commonFont = 16;
  static const double font20 = 20;
}

class AppFontWeight {
  static FontWeight bold = FontWeight.bold;
  static FontWeight medium = FontWeight.w500;
  static FontWeight small = FontWeight.w200;
}

class AppPadding {
  static const EdgeInsets allPadding = EdgeInsets.all(10);
  static const EdgeInsets verticalPadding = EdgeInsets.symmetric(vertical: 15);
  static const EdgeInsets horizontalPadding = EdgeInsets.symmetric(
    horizontal: 15,
  );
}

class Radius {
  static BorderRadius circular = BorderRadius.circular(10);
}

class CenterClass {
  static const TextAlign textCenter = TextAlign.center;
  static const Alignment alignMentCenter = Alignment.center;
}

class ImageClass {
  static const BoxFit cover = BoxFit.cover;
}

class Styling {
  static const TextStyle generalStyle = TextStyle(
    fontSize: TitleFont.font20,
    color: LinearColors.white,
  );
}

class SigmaFilter {
  static ImageFilter getSigma = ImageFilter.blur(sigmaX: 5, sigmaY: 5);
}
