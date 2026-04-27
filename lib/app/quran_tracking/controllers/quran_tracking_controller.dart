import 'package:get/get.dart';
import 'package:intl/intl.dart';

class QuranTrackingController extends GetxController {
  //TODO: Implement OnboardController

  final count = 0.obs;
  @override
  void onInit() {
    super.onInit();
  }

  @override
  void onReady() {
    super.onReady();
  }

  @override
  void onClose() {
    super.onClose();
  }

  void increment() => count.value++;

  DateTime currentWeekStart = DateTime.now();
  int pagesThisWeek = 17;
  @override
  void onTnit() {
    super.onInit();
    currentWeekStart = _findFirstDayOfWeek(DateTime.now());
    update();
  }

  DateTime _findFirstDayOfWeek(DateTime date) {
    int currentDayOfWeek = date.weekday;

    int daysToSubtract =
        currentDayOfWeek == DateTime.sunday ? 0 : currentDayOfWeek;
    return date.subtract(Duration(days: daysToSubtract)).copyWith(
          hour: 0,
          minute: 0,
          second: 0,
          millisecond: 0,
          microsecond: 0,
        );
  }

  String get weekDateRange {
    DateTime start = currentWeekStart;
    DateTime end = start.add(const Duration(days: 6));

    String formattedStart = DateFormat('MMMM dd').format(start).toUpperCase();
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

  List<Map<String, dynamic>> weekDays = [
    {'dayname': 'Sunday', 'page': '1'},
    {'dayname': 'Monday', 'page': '5'},
    {'dayname': 'Tuesday', 'page': "7"},
    {'dayname': 'Wednesday', "page": "5"},
    {'dayname': 'Thursday', "page": "2"},
    {'dayname': 'friday', "page": "1"},
    {'dayname': 'Saturday', "page": "0"},
  ];

  void incrementPage(int index) {
    weekDays[index]['page']++;
    update();
  }

  void decrementPage(int index) {
    if (weekDays[index]['page'] > 0) {
      weekDays[index]['page']--;
      update();
    }
  }
}
