import 'dart:math';

import 'package:bmi/data/model/bmi_calculate.dart';

import 'package:bmi/widgets/app_bar_bmi.dart';
import 'package:bmi/widgets/matrial_button_widget.dart';
import 'package:flutter/material.dart';

class ResultScreen extends StatelessWidget {
  const ResultScreen({super.key});

  @override
  Widget build(BuildContext context) {
    var args = ModalRoute.of(context)!.settings.arguments as BMICalculator;
    double calculateBMI = args.weight / pow((args.height / 100), 2);
    return Scaffold(
      backgroundColor: Color(0xff1C2135),
      appBar: AppBarwidget(),
      body: Column(
        spacing: 10,
        children: [
          SizedBox(height: 20),
          Text(
            "Your Result",
            style: TextStyle(
              fontSize: 40,
              fontWeight: FontWeight.bold,
              color: Color(0xffFFFFFF),
            ),
          ),
          Expanded(
            child: Container(
              decoration: BoxDecoration(
                color: Color(0xff333244),
                borderRadius: BorderRadius.circular(12),
              ),
              padding: EdgeInsets.symmetric(horizontal: 55),
              margin: EdgeInsets.symmetric(horizontal: 16, vertical: 10),
              child: Column(
                mainAxisAlignment: MainAxisAlignment.spaceAround,
                children: [
                  Text(
                    args.resultBmi,
                    style: TextStyle(
                      fontSize: 20,
                      fontWeight: FontWeight.bold,
                      color: args.categoryColor,
                    ),
                  ),
                  Text(
                    args.calculateBMI.floor().toString(),
                    style: TextStyle(
                      fontSize: 64,
                      fontWeight: FontWeight.bold,
                      color: Color(0xffFFFFFF),
                    ),
                  ),
                  Text(
                    args.healthAdvice,
                    style: TextStyle(
                      fontSize: 16,
                      fontWeight: FontWeight.w400,
                      color: Color(0xff8B8C9E),
                    ),
                    textAlign: TextAlign.center,
                  ),
                ],
              ),
            ),
          ),
        ],
      ),
      bottomNavigationBar: MatrialButtonWidget(
        title: "Re-Calculate",
        onPressed: () {
          Navigator.pop(context);
        },
      ),
    );
  }
}
