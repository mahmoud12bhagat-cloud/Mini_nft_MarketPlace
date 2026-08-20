import 'package:flutter/material.dart';
import 'package:mini_nft_marketplace/OnBoardingPage/widgets/container_button.dart';
import 'package:mini_nft_marketplace/OnBoardingPage/widgets/first_title_in_container.dart';
import 'package:mini_nft_marketplace/OnBoardingPage/widgets/second_title_in_container.dart';
import 'package:mini_nft_marketplace/OnBoardingPage/widgets/sizedbox_in_container.dart';
import 'package:mini_nft_marketplace/classes/fonts/classfont.dart';
import 'package:mini_nft_marketplace/colors/colors.dart';

class ContainerBox extends StatelessWidget {
  const ContainerBox({super.key});

  @override
  Widget build(BuildContext context) {
    return ClipRRect(
      borderRadius: Radius.circular,
      //  BorderRadius.circular(10),
      child: BackdropFilter(
        filter: SigmaFilter.getSigma,

        child: Container(
          alignment: CenterClass.alignMentCenter,
          // margin: EdgeInsets.only(bottom: 15),
          padding: AppPadding.verticalPadding,

          width: 300,
          height: 200,
          decoration: BoxDecoration(
            color: LinearColors.white.withOpacity(0.1),
            // borderRadius: BorderRadius.circular(10),
          ),
          child: Column(
            children: [
              FirstTitleInContainer(),
              SecondTitleInContainer(),
              SizedboxInContainer(),
              ContainerButton(),
            ],
          ),
        ),
      ),
    );
  }
}
