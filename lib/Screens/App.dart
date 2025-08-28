import 'package:calorify/Screens/Home.dart';
import 'package:calorify/Screens/Welcome.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:hive_flutter/hive_flutter.dart';
import 'package:hive/hive.dart';

class App extends StatefulWidget {
  const App({super.key});

  @override
  State<App> createState() => _AppState();
}

class _AppState extends State<App> {
  @override
  Widget build(BuildContext context) {
    final boxUser = Hive.box("user");

    Widget? _screen = Home();

    setState(() {
      if (boxUser.isEmpty == true) {
        _screen = Welcome();
      }
    });

    return MaterialApp(
        debugShowCheckedModeBanner: false,
        title: "Calorify",
        theme: ThemeData(
          canvasColor: Colors.black,
          scaffoldBackgroundColor: Colors.black,
          appBarTheme: AppBarTheme(
            backgroundColor: Colors.black,
            elevation: 0,
            systemOverlayStyle: SystemUiOverlayStyle(
              statusBarColor: Colors.black,
              statusBarIconBrightness: Brightness.light,
            )
          )
        ),
        home: _screen
    );
  }
}
