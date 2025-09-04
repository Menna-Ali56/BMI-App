import 'dart:developer';

import 'package:flutter/material.dart';

class MatrialButtonWidget extends StatelessWidget {
  MatrialButtonWidget({super.key, required this.title, required this.onPressed});
  String title;
  void Function()? onPressed;

  @override
  Widget build(BuildContext context) {
    return MaterialButton(
      onPressed: onPressed,
      color: Color(0xffE83D67),
      height: 100,
      child: Text(
        title,
        style: TextStyle(
          fontSize: 32,
          fontWeight: FontWeight.w500,
          color: Color(0xffFFFFFF),
        ),
      ),
    );
  }
}
