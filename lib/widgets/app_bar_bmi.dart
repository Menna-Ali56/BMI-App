import 'package:flutter/material.dart';

class AppBarwidget extends StatelessWidget implements PreferredSizeWidget {
  const AppBarwidget({super.key});

  @override
  Widget build(BuildContext context) {
    return AppBar(
      centerTitle: true,
      elevation: 10,
      shadowColor: Colors.black,
      backgroundColor: Color(0xff24263B),
      title: Text(
        'BMI Calculator',
        style: TextStyle(
          color: Color(0xffFFFFFF),
          fontSize: 20,
          fontWeight: FontWeight.w500,
        ),
      ),
      iconTheme: IconThemeData(color: Color(0xffFFFFFF)),
    );
  }

  @override
  Size get preferredSize => Size(double.infinity, 60);
}
