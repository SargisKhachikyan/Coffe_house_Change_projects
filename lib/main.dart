import 'package:coffe_house_project/common/constants/app_constants.dart';
import 'package:coffe_house_project/presentation/main_screen_folder/coffee_house_main_screen.dart';
import 'package:flutter/material.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      home: MyHomePage(
        coffees: AppConstants.coffees,
      ),
    );
  }
}
