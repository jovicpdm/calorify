import 'package:hive/hive.dart';
import 'package:hive_flutter/hive_flutter.dart';

class Controller {
  final boxSnack = Hive.box("snack");
  final boxActivity = Hive.box("activity");
  final boxDailyCalories = Hive.box("dailyCalories");
  final boxUser = Hive.box("user");

  double getSnackCalories(DateTime day) {
    double calories = 0.0;

    DateTime serializedDate = DateTime(day.year, day.month, day.day);
    final _snack =
        boxSnack.values
            .where((item) => item["date"] == serializedDate)
            .toList();

    for (var item in _snack) {
      calories += double.parse(item["calories"]);
    }

    return calories;
  }

  double getActivityCalories(DateTime day) {
    double calories = 0.0;

    DateTime serializedDate = DateTime(day.year, day.month, day.day);
    final _activity =
        boxActivity.values
            .where((item) => item["date"] == serializedDate)
            .toList();

    for (var item in _activity) {
      calories += double.parse(item["calories"]);
    }

    return calories;
  }

  double getDeficitDiario(DateTime day) {
    double totalCaloriesSnack = getSnackCalories(day);
    double totalCaloriesActivity = getActivityCalories(day);
    DateTime serializedDate = DateTime(day.year, day.month, day.day);

    final user = boxUser.values.toList();
    final tmb = user[0]["tmb"];

    double totalCalories = totalCaloriesSnack - totalCaloriesActivity - tmb;

    final dailyCaloriesObject = {
      "date": serializedDate,
      "calories": totalCalories,
    };

    var _dailyCalories = boxDailyCalories.values.toList();

    _dailyCalories.isEmpty
        ? boxDailyCalories.add(dailyCaloriesObject)
        : boxDailyCalories.putAt(0, dailyCaloriesObject);

    return totalCaloriesActivity == 0 && totalCaloriesSnack == 0
        ? 0
        : totalCalories;
  }

  double getDeficitSemanal(DateTime date) {
    double totalDeficit = 0.0;

    DateTime serializedDate = DateTime(date.year, date.month, date.day);

    DateTime startWeek = serializedDate.subtract(
      Duration(days: serializedDate.weekday),
    );

    for (int i = 0; i < 7; i++) {
      DateTime currentDate = startWeek.add(Duration(days: i));
      totalDeficit += getDeficitDiario(currentDate);
    }

    return totalDeficit;
  }

  double getDeficitMensal(DateTime date) {
    double totalDeficit = 0.0;

    DateTime serializedDate = DateTime(date.year, date.month, date.day);

    DateTime startMonth = DateTime(
      serializedDate.year,
      serializedDate.month,
      1,
    );

    DateTime endMonth = DateTime(
      serializedDate.year,
      serializedDate.month + 1,
      0,
    );

    for (int i = 0; i < endMonth.day; i++) {
      DateTime currentDate = startMonth.add(Duration(days: i));
      totalDeficit += getDeficitDiario(currentDate);
    }

    return totalDeficit;
  }
}
