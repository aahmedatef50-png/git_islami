import 'dart:math';

import 'package:flutter/material.dart';
import 'package:islami/Utils/app_assets.dart';
import 'package:islami/Utils/app_styles.dart';

class SebhaTab extends StatefulWidget {
  const SebhaTab({super.key});

  @override
  State<SebhaTab> createState() => _SebhaTabState();
}

class _SebhaTabState extends State<SebhaTab> {
  int count = 0;
  double angle = 0;
  List<String> azkar = ["سبحان الله", "الحمد لله", "الله أكبر"];
  int zekrIndex = 0;

  void tasbeeh() {
    setState(() {
      count++;
      angle += pi / 18;
      if (count == 33) {
        count = 0;
        zekrIndex++;
        if (zekrIndex > azkar.length) {
          zekrIndex = 0;
        }
      }
    });
  }

  @override
  Widget build(BuildContext context) {
    var height = MediaQuery.of(context).size.height;
    return Center(
      child: Column(
        spacing: height * 0.05,
        children: [
          Text('سَبِّحِ اسْمَ رَبِّكَ الأعلى', style: AppStyles.bold36White),
          GestureDetector(
            onTap: tasbeeh,
            child: Stack(
              alignment: Alignment.center,
              children: [
                Transform.rotate(
                  angle: angle,
                  child: Image.asset(AppAssets.sebha),
                ),
                Column(
                  spacing: height * 0.06,
                  children: [
                    Text(azkar[zekrIndex], style: AppStyles.bold36White),

                    Text('$count', style: AppStyles.bold36White),
                  ],
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
