import 'package:flutter/material.dart';
import 'package:mini_nft_marketplace/pages/resourses/app_fonts.dart';
import 'package:mini_nft_marketplace/pages/resourses/colors.dart';
import 'package:mini_nft_marketplace/pages/resourses/height/height_value.dart';

class StatePage extends StatefulWidget {
  const StatePage({super.key});

  @override
  State<StatePage> createState() => _StatePageState();
}

class _StatePageState extends State<StatePage> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Color(0xff211134),
      body: Column(
        children: [
          Row(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Column(
                children: [
                  Row(
                    children: [
                      Icon(
                        Icons.bar_chart_rounded,
                        color: const Color.fromARGB(255, 191, 191, 191),
                      ),
                      Text(
                        "Ranking",
                        style: TextStyle(
                          fontWeight: FontWeight.bold,
                          fontSize: AppFonts.f20,
                          color: AppColors.white,
                        ),
                      ),
                    ],
                  ),
                  Container(
                    width: 120,
                    decoration: BoxDecoration(
                      color: Color(0xff97A9F6).withOpacity(0.7),
                      borderRadius: BorderRadius.only(
                        topLeft: Radius.circular(10),
                        topRight: Radius.circular(10),
                      ),
                    ),
                    height: 4,
                  ),
                ],
              ),
              SizedBox(width: HeightValue.h20),
              Row(
                children: [
                  Icon(
                    Icons.stacked_line_chart_outlined,
                    color: const Color.fromARGB(255, 178, 178, 178),
                    size: 30,
                  ),
                  Text(
                    "Activity",
                    style: TextStyle(
                      fontWeight: FontWeight.bold,
                      fontSize: AppFonts.f20,
                      color: AppColors.white,
                    ),
                  ),
                ],
              ),
            ],
          ),
          // SizedBox(height: HeightValue.h20),
          Divider(color: Colors.grey),
        ],
      ),
    );
  }
}
