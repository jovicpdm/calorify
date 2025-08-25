import 'package:calorify/Components/Caption.dart';
import 'package:calorify/Components/PrimaryButton.dart';
import 'package:calorify/Screens/NewUser.dart';
import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';

class Welcome extends StatefulWidget {
  const Welcome({super.key});

  @override
  State<Welcome> createState() => _WelcomeState();
}

class _WelcomeState extends State<Welcome> {

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text("Bem vindo")),
      body: Container(
        alignment: Alignment.center,
        padding: EdgeInsets.all(24),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            Column(
              children: [
                SvgPicture.asset(
                  'assets/undraw_fitness-tracker.svg',
                  height: 420,
                ),
                Row(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    Text(
                      "olá, eu sou o ",
                      style: TextStyle(fontSize: 24, color: Colors.blue.shade900),
                    ),
                    Text(
                      "Calorify",
                      style: TextStyle(
                        fontSize: 24,
                        color: Colors.blue.shade800,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                  ],
                ),
                Caption(
                  text: "te ajudarei a monitorar suas calorias do dia a dia",
                ),
              ],
            ),
            Primarybutton(
              text: "Vamos começar",
              onPressed: () {
                Navigator.of(context).push(
                  MaterialPageRoute(builder: (context) => const NewUser()),
                );
              },
            ),
          ],
        ),
      ),
    );
  }
}
