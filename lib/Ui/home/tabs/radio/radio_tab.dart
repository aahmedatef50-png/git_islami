import 'package:flutter/material.dart';
import 'package:islami/Ui/home/tabs/radio/custom_button.dart';
import 'package:islami/Ui/home/tabs/radio/widgets/radio_list.dart';
import 'package:islami/Ui/home/tabs/radio/widgets/reciters_list.dart';

class RadioTab extends StatefulWidget {
  RadioTab({super.key});

  @override
  State<RadioTab> createState() => _RadioTabState();
}

class _RadioTabState extends State<RadioTab> {
  int selectedIndex = 0;

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 20),
      child: Column(
        children: [
          Row(
            children: [
              CustomButton(
                text: "Radio",
                isSelected: selectedIndex == 0,
                onTap: () {
                  setState(() {
                    selectedIndex = 0;
                  });
                },
              ),
              CustomButton(
                text: "Reciters",
                isSelected: selectedIndex == 1,
                onTap: () {
                  setState(() {
                    selectedIndex = 1;
                  });
                },
              ),
            ],
          ),
          Expanded(child: selectedIndex == 0 ? RadioList() : RecitersList()),
        ],
      ),
    );
  }
}
