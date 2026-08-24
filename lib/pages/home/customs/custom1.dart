import 'package:flutter/material.dart';
import 'package:mini_nft_marketplace/pages/home/Home_Widgets/first_list_view.dart';
import 'package:mini_nft_marketplace/pages/resourses/height/height_value.dart';
import 'package:mini_nft_marketplace/pages/resourses/widthValue/width_value.dart';

class Custom1 extends StatelessWidget {
  const Custom1({super.key});

  @override
  Widget build(BuildContext context) {
    return Container(
      margin: EdgeInsets.symmetric(horizontal: 10),
      height: HeightValue.h190,
      child: ListView.separated(
        scrollDirection: Axis.horizontal,
        itemBuilder: (context, index) {
          return Container(
            width: WidthValue.w280,
            height: HeightValue.h168,
            child: Image.asset(FirstListView.firstListView[index]["img"]),
          );
        },
        separatorBuilder: (context, index) {
          return SizedBox(width: WidthValue.w10);
        },
        itemCount: FirstListView.firstListView.length,
      ),
    );
  }
}
