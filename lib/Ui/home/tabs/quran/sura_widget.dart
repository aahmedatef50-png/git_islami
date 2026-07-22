import 'package:flutter/material.dart';
import 'package:islami/Utils/app_assets.dart';
import 'package:islami/Utils/app_styles.dart';
import 'package:islami/model/quran_resources.dart';

class SuraWidget extends StatelessWidget {
  final int index;

  const SuraWidget({super.key, required this.index});

  @override
  Widget build(BuildContext context) {
    var width = MediaQuery.of(context).size.width;
    var height = MediaQuery.of(context).size.height;
    return Row(
      spacing: width * 0.04,
      children: [
        Stack(
          alignment: AlignmentGeometry.center,
          children: [
            Image.asset(AppAssets.vector),
            Text("${index + 1}", style: AppStyles.bold16White),
          ],
        ),
        Expanded(
          child: Column(
            spacing: height * 0.01,
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                QuranResources.englishQuranSuraList[index],
                style: AppStyles.bold20White,
              ),
              Text(
                '${QuranResources.AyaNumberList[index]} Verses',
                style: AppStyles.bold14White,
              ),
            ],
          ),
        ),
        Text(
          QuranResources.arabicAuranSuraList[index],
          style: AppStyles.bold20White,
        ),
      ],
    );
  }
}
