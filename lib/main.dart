import 'package:flutter/material.dart';
import 'package:islami/Ui/home/home_screen.dart';
import 'package:islami/Ui/home/tabs/quran/details/sura_details.dart';
import 'package:islami/Ui/intro_screen.dart';
import 'package:islami/Utils/app_routes.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(debugShowCheckedModeBanner: false,
      initialRoute: AppRoutes.intro_screen,
      themeMode: ThemeMode.dark,
      routes: {
        AppRoutes.intro_screen: (context) => IntroScreen(),
        AppRoutes.home_screen: (context) => HomeScreen(),
        AppRoutes.suraDetailsRouteName: (context) => SuraDetails()
      },
    );
  }
}
