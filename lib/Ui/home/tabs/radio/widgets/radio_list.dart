import 'package:flutter/material.dart';
import 'package:islami/Ui/home/tabs/radio/radio_data.dart';
import 'package:islami/Ui/home/tabs/radio/widgets/radio_item.dart';

class RadioList extends StatelessWidget {
  const RadioList({super.key});

  @override
  Widget build(BuildContext context) {
    return ListView.builder(
      itemCount: radios.length,
      itemBuilder: (BuildContext context, int index) {
        return Padding(
          padding: const EdgeInsets.symmetric(vertical: 8),
          child: RadioItem(
            text: radios[index].title,
            icon: Icons.play_arrow,
            image: radios[index].image,
            icon1: Icons.volume_up,
          ),
        );
      },
    );
  }
}
