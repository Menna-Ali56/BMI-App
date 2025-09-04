import 'package:flutter/material.dart';

class WeightAndEgeWidget extends StatelessWidget {
  WeightAndEgeWidget({
    super.key,
    required this.title,
    required this.value,
    this.onPressedAdd,
    this.onPressedRemove,
    required this.bn1,
    required this.bn2,
  });
  String title;
  int value;
  void Function()? onPressedAdd;
  void Function()? onPressedRemove;
  String bn1;
  String bn2;
  @override
  Widget build(BuildContext context) {
    return Expanded(
      child: Container(
        decoration: BoxDecoration(
          color: Color(0xff24263B),
          borderRadius: BorderRadius.circular(12),
        ),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.spaceEvenly,
          children: [
            Text(
              title,
              style: TextStyle(
                fontSize: 20,
                fontWeight: FontWeight.w500,
                color: Color(0xff8B8C9E),
              ),
            ),
            Text(
              value.toString(),
              style: TextStyle(
                fontSize: 40,
                fontWeight: FontWeight.bold,
                color: Color(0xffFFFFFF),
              ),
            ),
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceAround,
              children: [
                FloatingActionButton(
                  heroTag: bn1,
                  onPressed: onPressedRemove,
                  shape: CircleBorder(),
                  backgroundColor: Color(0xff8B8C9E),
                  child: Icon(Icons.remove, size: 40),
                ),
                FloatingActionButton(
                  heroTag: bn2,
                  onPressed: onPressedAdd,
                  shape: CircleBorder(),
                  backgroundColor: Color(0xff8B8C9E),
                  child: Icon(Icons.add),
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }
}
