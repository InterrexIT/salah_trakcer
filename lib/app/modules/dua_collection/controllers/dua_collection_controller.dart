import 'package:get/get.dart';

class DuaCollectionController extends GetxController {
  //TODO: Implement DuaCollectionController

  final count = 0.obs;

  final List<String> duaList = [
    'Ayat al kursi ',
    'Three Quls',
    'Protect Yourself From Anxiety',
    'Sayyid al-istighfar',
    'Attain Well Being In the World',
    'Protect Yourself From Four Evil',
    'Entrust All Your Matters To Allah',
    'Fullfill Your Your Oligation',
    'Renew Your Faith',
  ];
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
}
