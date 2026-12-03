import 'package:get/get.dart';
import 'package:get_storage/get_storage.dart';

class MainController extends GetxController {
  final currentIndex = 0.obs;
  final storage = GetStorage();

  @override
  void onInit() {
    super.onInit();
    if (storage.read('username') == null) {
      storage.write('username', 'Fenti Ariyani');
      storage.write('email', '');
    }
  }

  void changePage(int index) {
    currentIndex.value = index;
  }
}