import 'package:calorify/Screens/Welcome.dart';
import 'package:calorify/Screens/App.dart';
import 'package:flutter/material.dart';
import 'package:hive/hive.dart';
import 'package:hive_flutter/hive_flutter.dart';

void main() async {
  await Hive.initFlutter();
  await Hive.openBox("user");
  await Hive.openBox("snack");
  await Hive.openBox("activity");
  await Hive.openBox("dailyCalories");


  runApp(const App());
}
