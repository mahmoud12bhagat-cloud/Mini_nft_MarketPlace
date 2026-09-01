import 'package:flutter/material.dart';
import 'package:mini_nft_marketplace/pages/resourses/app_fonts.dart';
import 'package:mini_nft_marketplace/pages/resourses/colors.dart';
import 'package:mini_nft_marketplace/pages/resourses/height/height_value.dart';
import 'package:mini_nft_marketplace/pages/resourses/widthValue/width_value.dart';

class CustomCategory extends StatelessWidget {
  final String title;
  final Icon categoryIcon;
  final Icon arrowIcon;
  const CustomCategory({
    super.key,
    required this.title,
    required this.categoryIcon,
    required this.arrowIcon,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      width: WidthValue.w174,
      height: HeightValue.h44,
      decoration: BoxDecoration(
        color: Color(0xffFFFFFF).withOpacity(0.2),
        borderRadius: BorderRadius.circular(15),
      ),
      child: Row(
        mainAxisSize: MainAxisSize.min,
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          categoryIcon,
          SizedBox(width: 4),
          Text(
            title,
            style: TextStyle(color: AppColors.white, fontSize: AppFonts.f20),
          ),
          arrowIcon,
        ],
      ),
    );
  }
}
