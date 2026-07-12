import 'package:flutter/material.dart';
import 'package:introduction_screen/introduction_screen.dart';
import 'package:islami/Utils/app_assets.dart';
import 'package:islami/Utils/app_colors.dart';

import '../Utils/app_routes.dart';

class IntroScreen extends StatefulWidget {
  @override
  State<IntroScreen> createState() => _IntroScreenState();
}

class _IntroScreenState extends State<IntroScreen> {
  final introKey = GlobalKey<IntroductionScreenState>();

  @override
  Widget build(BuildContext context) {
    final bodyStyle = TextStyle(fontSize: 20, color: AppColors.primaryColor);

    final pageDecoration = PageDecoration(
      titleTextStyle: TextStyle(
        fontSize: 24,
        fontWeight: FontWeight.bold,
        color: AppColors.primaryColor,
      ),
      bodyTextStyle: bodyStyle,
      titlePadding: EdgeInsets.only(top: 120),
      bodyPadding: EdgeInsets.fromLTRB(16, 41, 16, 87),
      pageColor: AppColors.blackColor,
      imagePadding: EdgeInsets.zero,
    );
    // TODO: implement build
    return Scaffold(
      backgroundColor: AppColors.blackColor,
      body: Column(
        spacing: 80,
        children: [
          Container(child: Image.asset(AppAssets.logo)),
          Expanded(
            child: IntroductionScreen(
              showDoneButton: true,
              showNextButton: true,
              showBackButton: true,
              next: Text(
                "Next",
                style: TextStyle(
                  color: AppColors.primaryColor,
                  fontWeight: FontWeight.bold,
                ),
              ),
              back: Text(
                "Back",
                style: TextStyle(
                  color: AppColors.primaryColor,
                  fontWeight: FontWeight.bold,
                ),
              ),
              done: Text(
                "Finish",
                style: TextStyle(
                  color: AppColors.primaryColor,
                  fontWeight: FontWeight.bold,
                ),
              ),
              onDone: () {
                Navigator.pushReplacementNamed(context, AppRoutes.home_screen);
              },
              dotsDecorator: DotsDecorator(
                size: Size(8, 8),
                activeSize: Size(22, 8),
                activeColor: AppColors.primaryColor,
                spacing: EdgeInsets.symmetric(horizontal: 4),
                activeShape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.all(Radius.circular(20)),
                ),
              ),
              globalBackgroundColor: AppColors.blackColor,

              pages: [
                PageViewModel(
                  title: "Welcome To Islmi App",
                  body: "",
                  image: Image.asset(AppAssets.intro1, height: 415, width: 398),
                  decoration: pageDecoration,
                ),
                PageViewModel(
                  title: "Welcome To Islami",
                  body: "We Are Very Excited To Have You In Our Community",
                  image: Image.asset(AppAssets.intro2, height: 415, width: 398),
                  decoration: pageDecoration,
                ),
                PageViewModel(
                  title: "Reading the Quran",
                  body: "Read, and your Lord is the Most Generous",
                  image: Image.asset(AppAssets.intro3, height: 415, width: 398),
                  decoration: pageDecoration,
                ),
                PageViewModel(
                  title: "Bearish",
                  body: "Praise the name of your Lord, the Most High",
                  image: Image.asset(AppAssets.intro4, height: 415, width: 398),
                  decoration: pageDecoration,
                ),
                PageViewModel(
                  title: "Holy Quran Radio",
                  body:
                      "You can listen to the Holy Quran Radio through the application for free and easily",
                  image: Image.asset(AppAssets.intro5, height: 415, width: 398),
                  decoration: pageDecoration,
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
