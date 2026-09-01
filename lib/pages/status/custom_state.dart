import 'package:flutter/material.dart';
import 'package:mini_nft_marketplace/pages/resourses/app_fonts.dart';
import 'package:mini_nft_marketplace/pages/resourses/colors.dart';

class CustomState extends StatelessWidget {
  final String title;
  final Icon customIcon;
  final bool isActive;
  final VoidCallback onTAB;

  const CustomState({
    super.key,
    required this.title,
    required this.customIcon,
    required this.isActive,
    required this.onTAB,
    // required this.isActive,
  });

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        GestureDetector(
          onTap: onTAB,
          child: Row(
            children: [
              customIcon,
              Text(
                title,
                style: TextStyle(
                  fontWeight: FontWeight.bold,
                  fontSize: AppFonts.f20,
                  color: AppColors.white,
                ),
              ),
            ],
          ),
        ),
        if (isActive)
          Container(
            width: 120,
            decoration: BoxDecoration(
              boxShadow: [BoxShadow(offset: Offset(0, 1))],
              color: Color(0xff97A9F6).withOpacity(0.7),
              borderRadius: BorderRadius.only(
                topLeft: Radius.circular(10),
                topRight: Radius.circular(10),
              ),
            ),
            height: 4,
          ),
      ],
    );
  }
}
