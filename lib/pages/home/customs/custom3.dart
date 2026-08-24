import 'package:flutter/material.dart';
import 'package:mini_nft_marketplace/pages/home/Home_Widgets/third_list_view.dart';
import 'package:mini_nft_marketplace/pages/resourses/app_fonts.dart';
import 'package:mini_nft_marketplace/pages/resourses/colors.dart';
import 'package:mini_nft_marketplace/pages/resourses/height/height_value.dart';

class Custom3 extends StatelessWidget {
  const Custom3({super.key});

  @override
  Widget build(BuildContext context) {
    return Container(
      margin: EdgeInsets.symmetric(horizontal: 10),
      height: HeightValue.h230,
      child: ListView.separated(
        scrollDirection: Axis.horizontal,
        itemBuilder: (context, index) {
          return Container(
            padding: EdgeInsets.only(top: 10),
            alignment: Alignment.topCenter,
            width: 175,
            height: 213,
            decoration: BoxDecoration(
              borderRadius: BorderRadius.circular(10),
              color: Color(0xff5C609B).withOpacity(0.3),
            ),

            child: Column(
              children: [
                ClipRRect(
                  borderRadius: BorderRadius.circular(10),

                  child: Image.asset(
                    ThirdListView.third[index]["img"],
                    fit: BoxFit.cover,
                    width: 155,
                    height: 155,
                  ),
                ),
                SizedBox(height: 10),
                Positioned(
                  bottom: 5,
                  left: 10,
                  right: 10,
                  child: Row(
                    mainAxisAlignment: MainAxisAlignment.spaceAround,
                    children: [
                      Text(
                        ThirdListView.third[index]["title"],
                        style: TextStyle(
                          color: AppColors.white,
                          fontSize: AppFonts.f18,
                        ),
                      ),
                      Row(
                        children: [
                          Icon(Icons.favorite, color: Colors.red),
                          SizedBox(width: 5),
                          Text(
                            "${ThirdListView.third[index]["likes"]}",
                            style: TextStyle(
                              color: AppColors.white,
                              fontSize: AppFonts.f18,
                            ),
                          ),
                        ],
                      ),
                    ],
                  ),
                ),
              ],
            ),
          );
        },
        separatorBuilder: (context, index) {
          return SizedBox(width: 10);
        },
        itemCount: ThirdListView.third.length,
      ),
    );
    // ],
    // );
  }
}
