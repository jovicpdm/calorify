import 'package:flutter/material.dart';

class Primarybutton extends StatelessWidget {
  const Primarybutton({super.key, required this.text, required this.onPressed});

  final String text;
  final VoidCallback onPressed;

  @override
  Widget build(BuildContext context) {
    return ElevatedButton(
      style: ElevatedButton.styleFrom(
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(16),
          side: BorderSide(color: Colors.blue.shade800, width: 2),
        ),
        // backgroundColor: Color(0xFF4CAF50),
        padding: EdgeInsets.symmetric(horizontal: 32, vertical: 8),
      ),
      onPressed: onPressed,
      child: Text(
        text,
        style: TextStyle(
          color: Colors.blue.shade800,
          fontWeight: FontWeight.bold,
        ),
      ),
    );
  }
}
