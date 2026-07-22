import 'package:flutter/material.dart';
import 'package:islami/Ui/home/tabs/radio/radio_data.dart';
import 'package:islami/Ui/home/tabs/radio/widgets/radio_item.dart';

class RecitersList extends StatelessWidget {
  const RecitersList({super.key});

  @override
  Widget build(BuildContext context) {
    return ListView.builder(
      itemCount: recitlers.length,
      itemBuilder: (BuildContext context, int index) {
        return Padding(
          padding: const EdgeInsets.symmetric(vertical: 8),
          child: RadioItem(
            text: recitlers[index].title,
            icon: Icons.play_arrow,
            icon1: Icons.volume_up,
            image: recitlers[index].image,
          ),
        );
      },
    );
  }
}
