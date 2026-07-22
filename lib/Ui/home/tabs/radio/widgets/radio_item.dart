import 'package:flutter/material.dart';
import 'package:islami/Utils/app_colors.dart';
import 'package:islami/Utils/app_styles.dart';

class RadioItem extends StatelessWidget {
  final String text;
  final IconData icon;
  final IconData icon1;
  final String image;

  const RadioItem({
    super.key,
    required this.text,
    required this.icon,
    required this.icon1,
    required this.image,
  });

  @override
  Widget build(BuildContext context) {
    var height = MediaQuery.of(context).size.height;
    var width = MediaQuery.of(context).size.width;
    return Column(
      spacing: 15,
      children: [
        Container(
          height: height * 0.15,
          decoration: BoxDecoration(
            color: AppColors.primaryColor,
            borderRadius: BorderRadius.circular(20),
          ),
          child: Stack(
            alignment: Alignment.bottomCenter,
            children: [
              Image.asset(image),
              Column(
                spacing: height * 0.02,
                mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                children: [
                  Text(text, style: AppStyles.bold20bleck),
                  Row(
                    spacing: width * 0.01,
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [Icon(icon, size: 40), Icon(icon1, size: 40)],
                  ),
                ],
              ),
            ],
          ),
        ),
      ],
    );
  }
}
