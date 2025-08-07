import 'package:flutter/material.dart';
import '../Utils/Theme.dart';

class SmallCaption extends StatelessWidget {
  SmallCaption({Key? key, required this.text, this.color}) : super(key: key);
  String text;
  Color? color;

  @override
  Widget build(BuildContext context) {
    return Text(
      text,
      textAlign: TextAlign.center,
      style: TextStyle(
        fontSize: 10,
        color: color == null ? AppColors.darkGray : color,
      ),
    );
  }
}
