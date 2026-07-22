import 'package:flutter/material.dart';
import 'package:islami/Ui/home/tabs/hadeth/hadeth_tab.dart';
import 'package:islami/Ui/home/tabs/quran/quran_tab.dart';
import 'package:islami/Ui/home/tabs/radio/radio_tab.dart';
import 'package:islami/Ui/home/tabs/sebha/sebha_tab.dart';
import 'package:islami/Ui/home/tabs/time/time_tab.dart';
import 'package:islami/Utils/app_assets.dart';
import 'package:islami/Utils/app_colors.dart';

class HomeScreen extends StatefulWidget {
  HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  int selectedIndex = 0;
  List<Widget> tabslist = [
    QuranTab(),
    HadethTab(),
    SebhaTab(),
    RadioTab(),
    TimeTab(),
  ];
  List<String> backgroundImages = [
    AppAssets.QuranBg,
    AppAssets.HadethBg,
    AppAssets.SebhaBg,
    AppAssets.RadioBg,
    AppAssets.TimeBg,

  ];

  @override
  Widget build(BuildContext context) {
    var height = MediaQuery
        .of(context)
        .size
        .height;

    return Stack(
      children: [
        Image.asset(
          backgroundImages[selectedIndex],
          width: double.infinity,
          height: double.infinity,
          fit: BoxFit.fill,
        ),
        Scaffold(
          body: SafeArea(
            child: Column(
              spacing: height * 0.01,
              children: [
                Image.asset(AppAssets.logo),
                Expanded(child: tabslist[selectedIndex])
              ],
            ),
          ),
          backgroundColor: AppColors.transparentColor,
          bottomNavigationBar: Theme(
            data: Theme.of(
              context,
            ).copyWith(canvasColor: AppColors.primaryColor),
            child: BottomNavigationBar(
              selectedItemColor: AppColors.WhiteColor,
              currentIndex: selectedIndex,
              unselectedItemColor: AppColors.blackColor,
              onTap: (index) {
                selectedIndex = index;
                setState(() {});
              },
              items: [
                builtBottomNavBarItem(
                  icon: AppAssets.iconQuran,
                  lable: "Quran",
                  index: 0,
                ),
                builtBottomNavBarItem(
                  icon: AppAssets.iconHadeth,
                  lable: "Hadeth",
                  index: 1,
                ),
                builtBottomNavBarItem(
                  icon: AppAssets.iconSebha,
                  lable: "Sebha",
                  index: 2,
                ),
                builtBottomNavBarItem(
                  icon: AppAssets.iconRadio,
                  lable: "Radio",
                  index: 3,
                ),
                builtBottomNavBarItem(
                  icon: AppAssets.iconTime,
                  lable: "Time",
                  index: 4,
                ),
              ],
            ),
          ),
        ),
      ],
    );
  }

  BottomNavigationBarItem builtBottomNavBarItem({
    required String icon,
    required String lable,
    required int index,
  }) {
    return BottomNavigationBarItem(
      icon: selectedIndex == index
          ? Container(
              padding: EdgeInsets.symmetric(horizontal: 20, vertical: 6),
              decoration: BoxDecoration(
                color: AppColors.blackCBgolor,
                borderRadius: BorderRadius.circular(66),
              ),
              child: ImageIcon(AssetImage(icon)),
            )
          : ImageIcon(AssetImage(icon)),
      label: lable,
    );
  }
}
