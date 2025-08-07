import 'package:calorify/Utils/Theme.dart';
import 'package:flutter/material.dart';

class InputText extends StatelessWidget {
  InputText({
    Key? key,
    required this.controller,
    required this.hintText,
    this.textInputType
  }) : super(key: key);
  TextEditingController controller;
  String hintText;
  TextInputType? textInputType;

  @override
  Widget build(BuildContext context) {
    return TextField(
      keyboardType: textInputType == null ? TextInputType.text : textInputType,
      cursorColor: AppColors.primaryGreen,
      controller: controller,
      decoration: InputDecoration(
        border: OutlineInputBorder(),
        hintText: hintText,
        enabledBorder: InputBorder.none,
        filled: true,
        fillColor: AppColors.lightGray,
        focusedBorder: InputBorder.none,
      ),
    );
  }
}
