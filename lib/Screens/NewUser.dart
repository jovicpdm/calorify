import 'package:calorify/Components/Caption.dart';
import 'package:calorify/Components/InputText.dart';
import 'package:calorify/Components/PrimaryButton.dart';
import 'package:calorify/Screens/Home.dart';
import 'package:calorify/Utils/Theme.dart';
import 'package:flutter/material.dart';
import 'package:hive_flutter/hive_flutter.dart';
import 'package:hive/hive.dart';

import 'Welcome.dart';

class NewUser extends StatefulWidget {
  const NewUser({super.key});

  @override
  State<NewUser> createState() => _NewUserState();
}

class _NewUserState extends State<NewUser> {
  final boxUser = Hive.box("user");

  final heightController = TextEditingController();
  final weightController = TextEditingController();
  final ageController = TextEditingController();

  String? _objective = "deficit";

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text(
          "Novo usuário",
          style: TextStyle(
            fontWeight: FontWeight.bold,
            color: AppColors.primaryGreen,
          ),
        ),
      ),
      body: LayoutBuilder(
        builder: (context, constraints) {
          return SingleChildScrollView(
            physics: ScrollPhysics(),
            child: ConstrainedBox(
              constraints: BoxConstraints(minHeight: constraints.maxHeight),
              child: Padding(
                padding: EdgeInsets.all(24),
                child: IntrinsicHeight(
                  child: Column(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      Column(
                        children: [
                          Caption(
                            text:
                                "para calcular seu gasto calórico padrão, me dê as seguintes informações suas",
                          ),
                          SizedBox(height: 24),
                          InputText(
                            textInputType: TextInputType.number,
                            controller: heightController,
                            hintText: "sua altura (cm)",
                          ),
                          SizedBox(height: 16),
                          InputText(
                            textInputType: TextInputType.number,
                            controller: weightController,
                            hintText: "seu peso (kg)",
                          ),
                          SizedBox(height: 16),
                          InputText(
                            textInputType: TextInputType.number,
                            controller: ageController,
                            hintText: "sua idade",
                          ),
                          SizedBox(height: 16),
                          Caption(text: "qual seu objetivo?"),
                          RadioTheme(
                            data: RadioThemeData(
                              fillColor: MaterialStateProperty.all(
                                AppColors.primaryGreen,
                              ),
                            ),
                            child: Column(
                              children: [
                                RadioMenuButton(
                                  value: "maintain",
                                  groupValue: _objective,
                                  onChanged: (selectedObjective) {
                                    setState(() {
                                      _objective = selectedObjective!;
                                    });
                                  },
                                  child: Text("manter peso"),
                                ),
                                RadioMenuButton(
                                  value: "surplus",
                                  groupValue: _objective,
                                  onChanged: (selectedObjective) {
                                    setState(() {
                                      _objective = selectedObjective!;
                                    });
                                  },
                                  child: Text("ganhar peso"),
                                ),
                                RadioMenuButton(
                                  value: "deficit",
                                  groupValue: _objective,
                                  onChanged: (selectedObjective) {
                                    setState(() {
                                      _objective = selectedObjective!;
                                    });
                                  },
                                  child: Text("perder peso"),
                                ),
                              ],
                            ),
                          ),
                        ],
                      ),
                      Primarybutton(
                        text: "Concluir",
                        onPressed: () {
                          if (heightController.text.isNotEmpty &&
                              weightController.text.isNotEmpty &&
                              ageController.text.isNotEmpty) {
                            double height = double.parse(heightController.text);
                            double weight = double.parse(weightController.text);
                            int age = int.parse(ageController.text);
                            double tmb =
                                (10 * weight) + (6.25 * height) - (5 * age) + 5;

                            final user = {
                              "height": height,
                              "weight": weight,
                              "age": age,
                              "tmb": tmb,
                              "objective": _objective,
                            };
                            boxUser.add(user).whenComplete(() {
                              ScaffoldMessenger.of(context).showSnackBar(
                                SnackBar(
                                  backgroundColor: Colors.green,
                                  content: Text(
                                    "Usuário cadastrado com sucesso, bem vindo ",
                                    style: TextStyle(color: Colors.white),
                                  ),
                                ),
                              );
                              Navigator.pushAndRemoveUntil(
                                context,
                                MaterialPageRoute(builder: (context) => Home()),
                                (route) => false,
                              );
                            });
                          } else {
                            ScaffoldMessenger.of(context).showSnackBar(
                              SnackBar(
                                backgroundColor: Colors.red,
                                content: Text(
                                  "Preencha todos os campos para prosseguir",
                                  style: TextStyle(color: Colors.white),
                                ),
                              ),
                            );
                          }
                        },
                      ),
                    ],
                  ),
                ),
              ),
            ),
          );
        },
      ),
    );
  }
}
