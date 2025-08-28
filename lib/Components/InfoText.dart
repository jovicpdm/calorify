import 'package:flutter/material.dart';

class Infotext extends StatelessWidget {
  Infotext({Key? key, required this.text, this.color}) : super(key: key);
  String text;
  Color? color;

  @override
  Widget build(BuildContext context) {
    return Text(
      textAlign: TextAlign.center,
      text,
      style: TextStyle(
        fontWeight: FontWeight.bold,
        fontSize: 16,
        color: color == null ? Colors.orange.shade700 : color,
      ),
    );
  }
}
