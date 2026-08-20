import 'package:flutter/material.dart';
import 'package:mini_nft_marketplace/classes/fonts/classfont.dart';
import 'package:mini_nft_marketplace/colors/colors.dart';

class ContainerButton extends StatelessWidget {
  const ContainerButton({super.key});

  @override
  Widget build(BuildContext context) {
    return ElevatedButton(
      style: ElevatedButton.styleFrom(
        shape: RoundedRectangleBorder(borderRadius: Radius.circular),
        backgroundColor: LinearColors.buttonColor.withOpacity(0.1),
      ),
      onPressed: () {
        Navigator.pushNamed(context, "Home");
      },
      child: Text(
        "Get started now",
        style: TextStyle(
          color: LinearColors.white,
          fontWeight: AppFontWeight.bold,
          fontSize: TitleFont.font20,
        ),
      ),
    );
  }
}
