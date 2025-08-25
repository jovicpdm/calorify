import 'package:calorify/Components/InputText.dart';
import 'package:calorify/Components/PrimaryButton.dart';
import 'package:flutter/material.dart';
import 'package:hive_flutter/hive_flutter.dart';
import 'package:hive/hive.dart';

class Add extends StatefulWidget {
  const Add({Key? key, required this.title}) : super(key: key);
  final String title;

  @override
  State<Add> createState() => _AddState();
}

class _AddState extends State<Add> {
  @override
  Widget build(BuildContext context) {
    final box = Hive.box(widget.title == "atividade" ? "activity" : "snack");

    final titleController = TextEditingController();
    final caloriesController = TextEditingController();

    return Scaffold(
      appBar: AppBar(title: Text("Adicionar " + widget.title)),
      body: LayoutBuilder(
        builder: (context, constraints) {
          return SingleChildScrollView(
            padding: EdgeInsets.all(24),
            child: ConstrainedBox(
              constraints: BoxConstraints(minHeight: constraints.maxHeight),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.end,
                mainAxisAlignment: MainAxisAlignment.start,
                children: [
                  Column(
                    children: [
                      InputText(
                        controller: titleController,
                        hintText: "nome da " + widget.title,
                      ),
                      SizedBox(height: 8),
                      InputText(
                        textInputType: TextInputType.number,
                        controller: caloriesController,
                        hintText: "calorias da " + widget.title,
                      ),
                    ],
                  ),
                  SizedBox(height: 24),
                  Primarybutton(
                    text: "adicionar",
                    onPressed: () {
                      if (titleController.text.isEmpty &&
                          caloriesController.text.isEmpty) {
                        ScaffoldMessenger.of(context).showSnackBar(
                          SnackBar(
                            content: Text(
                              "todos os campos devem ser preenchidas",
                            ),
                            backgroundColor: Colors.red,
                          ),
                        );
                      } else if (titleController.text.isEmpty) {
                        ScaffoldMessenger.of(context).showSnackBar(
                          SnackBar(
                            content: Text(
                              "não há nada no nome da " + widget.title,
                            ),
                            backgroundColor: Colors.red,
                          ),
                        );
                      } else if (caloriesController.text.isEmpty) {
                        ScaffoldMessenger.of(context).showSnackBar(
                          SnackBar(
                            content: Text(
                              "não há nada nas calorias da " + widget.title,
                            ),
                            backgroundColor: Colors.red,
                          ),
                        );
                      } else {
                        var newDate = DateTime.now();
                        var serializedDate = DateTime(
                          newDate.year,
                          newDate.month,
                          newDate.day,
                        );

                        final item = {
                          "title": titleController.text,
                          "calories": caloriesController.text,
                          "date": serializedDate,
                        };

                        box.add(item).whenComplete(() {
                          ScaffoldMessenger.of(context).showSnackBar(
                            SnackBar(
                              content: Text(
                                widget.title + " adicionado com sucesso",
                              ),
                              backgroundColor: Colors.green,
                            ),
                          );
                        });
                        Navigator.pop(context);
                      }
                      ;
                    },
                  ),
                ],
              ),
            ),
          );
        },
      ),
    );
  }
}
