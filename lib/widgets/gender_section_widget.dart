import 'package:flutter/material.dart';

class GenderSectionWidgets extends StatelessWidget {
  GenderSectionWidgets({
    super.key,
    required this.title,
    required this.image,

    required this.isSelected,
    required this.onTap,
  });
  String title;
  String image;
  void Function()? onTap;
  bool isSelected;
  @override
  Widget build(BuildContext context) {
    return Expanded(
      child: GestureDetector(
        onTap: onTap,
        child: Container(
          decoration: BoxDecoration(
            color: isSelected ? Color(0xff24263B) : Color(0xff333244),
            borderRadius: BorderRadius.circular(12),
          ),

          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            spacing: 19,
            children: [
              Image.asset(image),
              Text(
                title,
                style: TextStyle(
                  color: Color(0xff8B8C9E),
                  fontSize: 20,
                  fontWeight: FontWeight.w400,
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
