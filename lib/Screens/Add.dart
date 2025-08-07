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
      body: Container(
        padding: EdgeInsets.all(24),
        child: Column(
          children: [
            TextField(
              controller: titleController,
              decoration: InputDecoration(
                border: OutlineInputBorder(),
                hintText: "Nome",
              ),
            ),
            TextField(
              controller: caloriesController,
              decoration: InputDecoration(
                border: OutlineInputBorder(),
                hintText: "Calorias ",
              ),
            ),
            ElevatedButton(
              onPressed: () {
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

                box.add(item);
                Navigator.pop(context);
              },
              child: Text("Finalizar"),
            ),
          ],
        ),
      ),
    );
  }
}
