import 'package:flutter/material.dart';
import 'package:bmi/data/model/bmi_calculate.dart';
import 'package:bmi/widgets/app_bar_bmi.dart';
import 'package:bmi/widgets/gender_section_widget.dart';
import 'package:bmi/widgets/matrial_button_widget.dart';
import 'package:bmi/widgets/weight_and_age_widget.dart';

class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  bool isMale = true;
  double height = 150;
  int weight = 60;
  int age = 21;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBarwidget(),
      backgroundColor: Color(0xff1C2135),
      body: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 10),
        child: Column(
          spacing: 10,
          children: [
            Expanded(
              child: Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                spacing: 10,
                children: [
                  GenderSectionWidgets(
                    title: 'Male',
                    image: 'assets/icons/male.png',
                    isSelected: isMale,
                    onTap: () {
                      setState(() {
                        isMale = true;
                      });
                    },
                  ),
                  GenderSectionWidgets(
                    title: 'Female',
                    image: 'assets/icons/female.png',
                    isSelected: !isMale,
                    onTap: () {
                      setState(() {
                        isMale = false;
                      });
                    },
                  ),
                ],
              ),
            ),
            Expanded(
              child: Container(
                decoration: BoxDecoration(
                  color: Color(0xff333244),
                  borderRadius: BorderRadius.circular(12),
                ),
                child: Column(
                  mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                  children: [
                    Text(
                      "Height",
                      style: TextStyle(
                        fontSize: 25,
                        fontWeight: FontWeight.w300,
                        color: Color(0xff8B8C9E),
                      ),
                    ),
                    RichText(
                      text: TextSpan(
                        text: height.round().toString(),
                        style: TextStyle(
                          fontSize: 40,
                          fontWeight: FontWeight.bold,
                          color: Color(0xffFFFFFF),
                        ),
                        children: [
                          TextSpan(
                            text: "cm",
                            style: TextStyle(
                              fontSize: 15,
                              fontWeight: FontWeight.w300,
                            ),
                          ),
                        ],
                      ),
                    ),
                    Slider(
                      value: height,
                      min: 80,
                      max: 220,
                      onChanged: (value) {
                        setState(() {
                          height = value;
                        });
                      },
                      activeColor: Color(0xffE83D67),
                      inactiveColor: Color(0xffFFFFFF),
                    ),
                  ],
                ),
              ),
            ),
            Expanded(
              child: Row(
                spacing: 10,
                children: [
                  WeightAndEgeWidget(
                    bn1: 'bn1',
                    bn2: 'bn2',
                    title: 'Weight',
                    value: weight,
                    onPressedAdd: () {
                      if (weight < 250) {
                        weight++;
                        setState(() {});
                      }
                    },
                    onPressedRemove: () {
                      if (weight > 5) {
                        weight--;
                        setState(() {});
                      }
                    },
                  ),
                  WeightAndEgeWidget(
                    bn1: 'bn1',
                    bn2: 'bn2',
                    title: 'Age',
                    value: age,
                    onPressedAdd: () {
                      if (age < 120) {
                        age++;
                        setState(() {});
                      }
                    },
                    onPressedRemove: () {
                      if (age > 1) {
                        age--;
                        setState(() {});
                      }
                    },
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
      bottomNavigationBar: MatrialButtonWidget(
        title: "Calculate",
        onPressed: () {
          Navigator.pushNamed(
            context,
            'ResultScreen',
            arguments: BMICalculator(
              gender: isMale ? "Male" : "Female",
              height: height,
              weight: weight,
              age: age,
            ),
          );
        },
      ),
    );
  }
}

