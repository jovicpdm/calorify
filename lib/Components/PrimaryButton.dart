import 'package:flutter/material.dart';

import '../Utils/Theme.dart';

class Primarybutton extends StatelessWidget {
  const Primarybutton({super.key, required this.text, required this.onPressed});
  final String text;
  final VoidCallback onPressed;

  @override
  Widget build(BuildContext context) {
    return ElevatedButton(
      style: ElevatedButton.styleFrom(
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(20)),
        backgroundColor: Color(0xFF4CAF50),
        padding: EdgeInsets.symmetric(horizontal: 32, vertical: 16),
      ),
      onPressed: onPressed,
      child: Text(
        text,
        style: TextStyle(color: AppColors.white, fontWeight: FontWeight.bold),
      ),
    );
  }
}
