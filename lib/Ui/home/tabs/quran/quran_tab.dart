import 'package:flutter/material.dart';
import 'package:islami/Ui/home/tabs/quran/most_recently.dart';
import 'package:islami/Ui/home/tabs/quran/sura_widget.dart';
import 'package:islami/Utils/app_assets.dart';
import 'package:islami/Utils/app_colors.dart';
import 'package:islami/Utils/app_routes.dart';
import 'package:islami/Utils/app_styles.dart';
import 'package:islami/model/quran_resources.dart';

class QuranTab extends StatefulWidget {
  QuranTab({super.key});

  @override
  State<QuranTab> createState() => _QuranTabState();
}

class _QuranTabState extends State<QuranTab> {
  List<int> filterList = List.generate(114, (index) => index);

  @override
  Widget build(BuildContext context) {
    var width = MediaQuery.of(context).size.width;
    var height = MediaQuery.of(context).size.height;
    return Padding(
      padding: EdgeInsets.symmetric(horizontal: width * 0.04),
      child: Column(
        spacing: height * 0.02,
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          TextField(
            cursorColor: AppColors.primaryColor,
            style: AppStyles.bold16White,
            onChanged: (text) {
              searchBySuraName(text);
            },
            decoration: InputDecoration(
              enabledBorder: builtTextFieldDecoration(),
              focusedBorder: builtTextFieldDecoration(),
              prefixIcon: Image.asset(AppAssets.iconSearch),
              hintText: 'Sura Name',
              hintStyle: AppStyles.bold16White,
            ),
          ),
          MostRecently(),
          Text("Suras List", style: AppStyles.bold16White),
          Expanded(
            child: filterList.isEmpty
                ? Center(
                    child: Text(
                      "No Sura Name Found",
                      style: AppStyles.bold20primary,
                    ),
                  )
                : ListView.separated(
                    itemBuilder: (context, index) {
                      return InkWell(
                        onTap: () {
                          Navigator.of(context).pushNamed(
                            AppRoutes.suraDetailsRouteName,
                            arguments: filterList[index],
                          );
                        },
                        child: SuraWidget(index: filterList[index]),
                      );
                    },
                    separatorBuilder: (context, index) {
                      return Divider(
                        color: AppColors.WhiteColor,
                        thickness: 2,
                        height: height * 0.03,
                        indent: width * 0.06,
                        endIndent: width * 0.06,
                      );
                    },
                    itemCount: filterList.length,
                  ),
          ),
        ],
      ),
    );
  }

  OutlineInputBorder builtTextFieldDecoration() {
    return OutlineInputBorder(
      borderRadius: BorderRadius.circular(16),
      borderSide: BorderSide(color: AppColors.primaryColor, width: 2),
    );
  }

  void searchBySuraName(String text) {
    List<int> searchList = [];
    for (int i = 0; i < QuranResources.englishQuranSuraList.length; i++) {
      if (QuranResources.englishQuranSuraList[i].toLowerCase().contains(
        text.toLowerCase(),
      )) {
        searchList.add(i);
      }
      if (QuranResources.arabicAuranSuraList[i].contains(text)) {
        searchList.add(i);
      }
    }
    filterList = searchList;
    setState(() {});
  }
}
