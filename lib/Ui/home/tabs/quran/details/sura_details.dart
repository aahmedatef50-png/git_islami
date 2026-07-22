import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:islami/Ui/home/tabs/quran/details/sura_item_widget.dart';
import 'package:islami/Utils/app_assets.dart';
import 'package:islami/Utils/app_colors.dart';
import 'package:islami/Utils/app_styles.dart';
import 'package:islami/model/quran_resources.dart';

class SuraDetails extends StatefulWidget {
  SuraDetails({super.key});

  @override
  State<SuraDetails> createState() => _SuraDetailsState();
}

class _SuraDetailsState extends State<SuraDetails> {
  List<String> Verses = [];

  @override
  Widget build(BuildContext context) {
    int index = ModalRoute.of(context)?.settings.arguments as int;
    var width = MediaQuery.of(context).size.width;
    var height = MediaQuery.of(context).size.height;
    if (Verses.isEmpty) {
      loadSuraFile(index);
    }
    return Scaffold(
      backgroundColor: AppColors.blackColor,
      appBar: AppBar(
        backgroundColor: AppColors.blackColor,
        title: Text(
          QuranResources.englishQuranSuraList[index],
          style: AppStyles.bold20primary,
        ),
        centerTitle: true,
        iconTheme: IconThemeData(color: AppColors.primaryColor),
      ),
      body: Column(
        spacing: height * 0.02,
        children: [
          Padding(
            padding: EdgeInsets.symmetric(horizontal: width * 0.04),
            child: Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Image.asset(AppAssets.iconleftCorner),
                Text(
                  QuranResources.arabicAuranSuraList[index],
                  style: AppStyles.bold24primary,
                ),
                Image.asset(AppAssets.iconrightCorner),
              ],
            ),
          ),

          Expanded(
            child: Padding(
              padding: EdgeInsets.symmetric(horizontal: width * 0.04),
              child: Verses.isEmpty
                  ? Center(
                      child: CircularProgressIndicator(
                        color: AppColors.primaryColor,
                      ),
                    )
                  : ListView.separated(
                      itemBuilder: (context, index) {
                        return SuraItemWidget(
                          content: Verses[index],
                          index: index,
                        );
                      },
                      separatorBuilder: (context, index) {
                        return SizedBox(height: height * 0.02);
                      },
                      itemCount: Verses.length,
                    ),
            ),
          ),
          SizedBox(height: height * 0.06),
          Image.asset(AppAssets.iconbottom),
        ],
      ),
    );
  }

  void loadSuraFile(int index) async {
    String fileContent = await rootBundle.loadString(
      'assets/files/quran/${index + 1}.txt',
    );
    List<String> lines = fileContent.split('\n');
    Verses = lines;
    await Future.delayed(Duration(seconds: 1));
    setState(() {});
  }
}
