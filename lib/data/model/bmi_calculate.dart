import 'dart:math';

import 'package:flutter/material.dart';

class BMICalculator {
  String gender;
  double height;
  int weight;
  int age;
  BMICalculator({
    required this.gender,
    required this.height,
    required this.weight,
    required this.age,
  });
  double get calculateBMI => weight / pow((height / 100), 2);

  String get resultBmi {
    if (calculateBMI < 18.5) {
      return "Underweight";
    } else if (calculateBMI < 25) {
      return "Normal";
    } else if (calculateBMI < 30) {
      return "Overweight";
    } else {
      return "Obesity";
    }
  }

  Color get categoryColor {
    switch (resultBmi) {
      case 'Underweight':
        return const Color(0xFF3F51B5);
      case 'Normal':
        return const Color(0xFF4CAF50);
      case 'Overweight':
        return const Color(0xFFFF9800);
      case 'Obesity':
        return const Color(0xffFF5959);
      default:
        return const Color(0xFF9E9E9E);
    }
  }

  String get healthAdvice {
    switch (resultBmi) {
      case 'Underweight':
        return "You should eat more and consider strength training.";
      case 'Normal':
        return "Great job! Keep maintaining your weight.";
      case 'Overweight':
        return "Consider a balanced diet and regular exercise.";
      case 'Obesity':
        return "It's important to consult a healthcare provider.";
      default:
        return "Stay healthy!";
    }
  }
}
