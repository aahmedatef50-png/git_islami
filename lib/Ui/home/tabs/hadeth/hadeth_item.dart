import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:islami/Ui/home/tabs/hadeth/hadeth_text_widget.dart';
import 'package:islami/Utils/app_assets.dart';
import 'package:islami/Utils/app_colors.dart';
import 'package:islami/Utils/app_styles.dart';
import 'package:islami/model/hadeth.dart';

class HadethItem extends StatefulWidget {
  final int index;

  HadethItem({super.key, required this.index});

  @override
  State<HadethItem> createState() => _HadethItemState();
}

class _HadethItemState extends State<HadethItem> {
  Hadeth? hadeth;

  @override
  Widget build(BuildContext context) {
    var height = MediaQuery.of(context).size.height;
    var width = MediaQuery.of(context).size.width;
    if (hadeth == null) {
      loadHadethFile();
    }
    return Container(
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(24),
        color: AppColors.primaryColor,
        image: DecorationImage(
          image: AssetImage(AppAssets.HadithCardBackGround),
        ),
      ),
      margin: EdgeInsets.only(bottom: height * 0.02),

      child: hadeth == null
          ? Center(
              child: CircularProgressIndicator(color: AppColors.blackCBgolor),
            )
          : Column(
              children: [
                Padding(
                  padding: EdgeInsets.symmetric(
                    horizontal: width * 0.02,
                    vertical: height * 0.01,
                  ),
                  child: Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      Image.asset(AppAssets.leftCorner, width: width * 0.16),
                      Expanded(
                        child: HadethTextWidget(
                          text: hadeth?.title ?? '',
                          textStyle: AppStyles.bold24bleck,
                        ),
                      ),
                      Image.asset(AppAssets.rightCorner, width: width * 0.16),
                    ],
                  ),
                ),
                Expanded(
                  child: HadethTextWidget(
                    text: hadeth?.content ?? '',
                    textStyle: AppStyles.bold16black,
                  ),
                ),
                Image.asset(AppAssets.iconBottom),
              ],
            ),
    );
  }

  void loadHadethFile() async {
    String hadethContent = await rootBundle.loadString(
      'assets/files/hadeth/h${widget.index}.txt',
    );
    int hadethfileindex = hadethContent.indexOf('\n');
    String title = hadethContent.substring(0, hadethfileindex);
    String content = hadethContent.substring(hadethfileindex + 1);
    hadeth = Hadeth(title: title, content: content);
    Future.delayed(Duration(seconds: 1));
    setState(() {});
  }
}
