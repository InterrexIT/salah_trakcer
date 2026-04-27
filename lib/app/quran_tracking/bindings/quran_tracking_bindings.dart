import 'package:get/get.dart';
import 'package:salah_tracker/app/quran_tracking/controllers/quran_tracking_controller.dart';

class QuranTrackingBindings extends Bindings {
  @override
  void dependencies() {
    Get.lazyPut<QuranTrackingController>(
      () => QuranTrackingController(),
    );
  }
}
