import 'package:flutter/material.dart';

import '../../../../Utils/app_assets.dart';
import '../../../../Utils/app_colors.dart';
import '../../../../Utils/app_styles.dart';

class MostRecently extends StatefulWidget {
  MostRecently({super.key});

  @override
  State<MostRecently> createState() => _MostRecentlyState();
}

class _MostRecentlyState extends State<MostRecently> {
  List<int> mostRecentList = [];

  @override
  @override
  Widget build(BuildContext context) {
    var width = MediaQuery.of(context).size.width;
    var height = MediaQuery.of(context).size.height;
    return Column(
      spacing: height * 0.01,
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text("Most Recently", style: AppStyles.bold16White),
        SizedBox(
          height: height * 0.18,
          child: ListView.separated(
            scrollDirection: Axis.horizontal,
            itemBuilder: (context, index) {
              return Container(
                padding: EdgeInsets.symmetric(horizontal: width * 0.04),
                decoration: BoxDecoration(
                  borderRadius: BorderRadius.circular(20),
                  color: AppColors.primaryColor,
                ),
                child: Row(
                  children: [
                    Column(
                      mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text("Al-Anbiya", style: AppStyles.bold24bleck),
                        Text("الأنبياء", style: AppStyles.bold24bleck),
                        Text("112 Verses", style: AppStyles.bold14black),
                      ],
                    ),
                    Image.asset(AppAssets.mostRecently),
                  ],
                ),
              );
            },
            separatorBuilder: (context, index) {
              return SizedBox(width: width * 0.04);
            },
            itemCount: 10,
          ),
        ),
      ],
    );
  }
}
