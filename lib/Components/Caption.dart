import 'package:flutter/material.dart';
import '../Utils/Theme.dart';

class Caption extends StatelessWidget {
  Caption({Key? key, required this.text}) : super(key: key);
  String text;

  @override
  Widget build(BuildContext context) {
    return Text(
      text,
      textAlign: TextAlign.center,
      style: TextStyle(fontSize: 14, color: AppColors.darkGray),
    );
  }
}
