import 'package:bmi/screens/home_screen.dart';
import 'package:bmi/screens/result_screen.dart';
import 'package:flutter/material.dart';

void main() {
  runApp(BmiApp());
}

class BmiApp extends StatelessWidget {
  const BmiApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'BMI Calculator',
      debugShowCheckedModeBanner: false,
      initialRoute: 'HomeScreen',
      routes: {
        'HomeScreen':(context) => HomeScreen(),
        'ResultScreen': (context) => ResultScreen(),
      },
    );
  }
}
