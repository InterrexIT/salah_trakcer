import 'package:flutter/rendering.dart';
import 'package:get/get.dart';
import 'package:intl/intl.dart';

class SalatTrackController extends GetxController {
  final count = 0.obs;

  DateTime currentWeekStart = DateTime.now();

  @override
  void onInit() {
    super.onInit();

    currentWeekStart = _findFirstDayOfWeek(DateTime.now());
    update();
  }

  void increment() => count.value++;

  List<Map<String, dynamic>> salatData = [
    {
      'name': 'Fajar',
      'time': "05:19",
      'types': [
        {'label': "Sunnat", 'isChecked': true},
        {'label': "Farz", 'isChecked': true},
      ]
    },
    {
      'name': 'Duhr',
      'time': '12:45',
      'types': [
        {'label': 'Sunnat', 'isChecked': true},
        {'label': "Farz", 'isChecked': true},
        {'label': "Sunnat", 'isChecked': true},
        {'label': "Nafal", 'isChecked': true},
      ]
    },
    {
      'name': 'Asar',
      'time': '03:26',
      'types': [
        {'label': "Sunnat", 'isChecked': true},
        {'label': "Farz", 'isChecked': true},
      ]
    },
    {
      'name': 'Magrib',
      'time': '05:21',
      'types': [
        {'label': "Farz", 'isChecked': true},
        {'label': "Sunnat", 'isChecked': true},
        {'label': "Nafal", 'isChecked': true},
      ]
    },
    {
      'name': 'Isha',
      'time': '07:08',
      'types': [
        {'label': "Sunnat", 'isChecked': true},
        {'label': "Farz", 'isChecked': true},
        {'label': "Sunnat", 'isChecked': true},
        {'label': "Nafal", 'isChecked': true},
        {'label': "Witr", 'isChecked': true},
      ]
    },
  ];

  void toggleStatus(int salatIndex, int typeIndex) {
    salatData[salatIndex]['types'][typeIndex]['isChecked'] =
        !salatData[salatIndex]['types'][typeIndex]['isChecked'];
    update();
  }

  DateTime _findFirstDayOfWeek(DateTime date) {
    int currentDayOfWeek = date.weekday;
    int daysToSubtract = currentDayOfWeek % 7;

    DateTime start = date.subtract(Duration(days: daysToSubtract));
    return DateTime(start.year, start.month, start.day);
  }

  String get weekDateRange {
    DateTime end = currentWeekStart.add(const Duration(days: 6));
    String formattedStart =
        DateFormat('MMMM dd').format(currentWeekStart).toUpperCase();
    String formattedEnd = DateFormat('MMMM dd').format(end).toUpperCase();
    return "$formattedStart - $formattedEnd";
  }

  void previousWeek() {
    currentWeekStart = currentWeekStart.subtract(const Duration(days: 7));
    update();
  }

  void nextWeek() {
    currentWeekStart = currentWeekStart.add(const Duration(days: 7));
    update();
  }

  final List<Map<String, dynamic>> weeklyStats = [
    {
      'day': 'Wednesday',
      'point': '130',
      'prayerPoints': [20, 30, 30, 20, 30]
    },
    {
      'day': 'Thursday',
      'point': '120',
      'prayerPoints': [30, 20, 20, 30, 20]
    },
    {
      'day': 'Friday',
      'point': '90',
      'prayerPoints': [10, 30, 10, 20, 20]
    },
    {
      'day': 'Saturday',
      'point': '110',
      'prayerPoints': [20, 10, 30, 20, 30]
    },
  ];

  final Map<String, int> pointRules = {
    "First Rakah": 30,
    "Masbook": 20,
    "jammah": 10,
    "Missed": -10,
  };

  void showInfoDialog() {}
}
