import 'package:calorify/Components/Caption.dart';
import 'package:calorify/Components/InfoText.dart';
import 'package:calorify/Components/SmallCaption.dart';
import 'package:calorify/Screens/App.dart';
import 'package:flutter/material.dart';
import 'package:flutter_speed_dial/flutter_speed_dial.dart';
import "package:hive/hive.dart";
import 'package:hive_flutter/hive_flutter.dart';

import '../Controller/Controller.dart';
import 'Add.dart';

class Home extends StatefulWidget {
  const Home({super.key});

  @override
  State<Home> createState() => _HomeState();
}

class _HomeState extends State<Home> {
  double dailyCalories = 0.0;
  double weekCalories = 0.0;
  double monthCalories = 0.0;
  double caloriesConsumed = 0.0;
  double caloriesRemaining = 0.0;

  @override
  void initState() {
    // TODO: implement initState
    super.initState();
    _update();
  }

  final boxUser = Hive.box("user");
  final boxRefeicao = Hive.box("snack");
  final boxAtividade = Hive.box("activity");

  @override
  Widget build(BuildContext context) {
    Controller _controller = Controller();

    List<dynamic> user = boxUser.values.toList();

    double showCalories = user[0]["tmb"] + dailyCalories;

    return Scaffold(
      backgroundColor: Colors.grey.shade200,
      appBar: AppBar(
        actions: [
          IconButton(
            onPressed: () {},
            icon: Icon(Icons.edit),
            color: Colors.blue,
          ),
        ],
        title: Text(
          "Calorify",
          style: TextStyle(
            color: Colors.blue,
            fontWeight: FontWeight.bold,
            fontSize: 24,
          ),
        ),
        backgroundColor: Colors.blue.shade50,
      ),
      body: SingleChildScrollView(
        primary: true,
        child: Container(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.center,
            children: [
              Container(
                padding: EdgeInsets.all(24),
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.start,
                  crossAxisAlignment: CrossAxisAlignment.center,
                  children: [
                    Text(
                      dailyCalories.toInt().toString() + " kcal",
                      style: TextStyle(
                        fontSize: 54,
                        fontWeight: FontWeight.bold,
                        color: Colors.blue
                      ),
                    ),
                  ],
                ),
              ),
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                children: [
                  Column(
                    children: [
                      SmallCaption(text: "consumo"),
                      Infotext(
                        text: caloriesConsumed.toInt().toString() + " kcal",
                      ),
                    ],
                  ),
                  Column(
                    children: [
                      SmallCaption(text: "gasto"),
                      Infotext(
                        text: caloriesRemaining.toInt().toString() + " kcal",
                      ),
                    ],
                  ),
                  Column(
                    children: [
                      SmallCaption(text: "taxa basal"),
                      Infotext(text: user[0]["tmb"].toString() + " kcal"),
                    ],
                  ),
                ],
              ),

              SizedBox(height: 48),
            ],
          ),
        ),
      ),
      floatingActionButton: SpeedDial(
        icon: Icons.add,
        activeIcon: Icons.close_rounded,
        backgroundColor: Colors.blue,
        foregroundColor: Colors.blue.shade50,
        overlayColor: Colors.blue,
        overlayOpacity: 0.1,
        children: [
          SpeedDialChild(
            child: Icon(Icons.food_bank_outlined, color: Colors.blue.shade50),
            backgroundColor: Colors.blue,
            labelStyle: TextStyle(
              color: Colors.blue.shade900,
            ),
            onTap: () {
              navigateToAdd("refeição");
            },
            label: "Refeição",
          ),
          SpeedDialChild(
            child: Icon(Icons.run_circle_outlined, color: Colors.blue.shade50),
            backgroundColor: Colors.blue,
            labelStyle: TextStyle(
              color: Colors.blue.shade900,
            ),
            onTap: () {
              navigateToAdd("atividade");
            },
            label: "Atividade",
          ),
        ],
      ),
    );
  }

  _update() async {
    setState(() {
      dailyCalories = Controller().getDeficitDiario(DateTime.now());
      weekCalories = Controller().getDeficitSemanal(DateTime.now());
      monthCalories = Controller().getDeficitMensal(DateTime.now());
      caloriesConsumed = Controller().getSnackCalories(DateTime.now());
      caloriesRemaining = Controller().getActivityCalories(DateTime.now());
    });
  }

  void navigateToAdd(item) {
    Route route = MaterialPageRoute(builder: (context) => Add(title: item));
    Navigator.push(context, route).then((_) {
      setState(() {
        dailyCalories = Controller().getDeficitDiario(DateTime.now());
      });
      setState(() {
        weekCalories = Controller().getDeficitSemanal(DateTime.now());
      });
      setState(() {
        monthCalories = Controller().getDeficitMensal(DateTime.now());
      });
      setState(() {
        caloriesRemaining = Controller().getActivityCalories(DateTime.now());
      });
      setState(() {
        caloriesConsumed = Controller().getSnackCalories(DateTime.now());
      });
    });
  }
}
