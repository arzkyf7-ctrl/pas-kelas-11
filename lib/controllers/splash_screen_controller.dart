import 'package:get/get.dart';
import 'package:pas_kelas_11/routes.dart';
import 'package:shared_preferences/shared_preferences.dart';

class SplashScreenController extends GetxController {
  @override
  void onInit() {
    super.onInit();
    cekToken();
  }

  void cekToken() async {
    await Future.delayed(const Duration(seconds: 2));
    try {
      final prefs = await SharedPreferences.getInstance();
      String? token = prefs.getString('token');

      if (token != null && token.isNotEmpty) {
        Get.offAllNamed(Routes.mainMenuPage);
      } else {
        Get.offAllNamed(Routes.login);
      }
    } catch (e) {
      // TODO
      Get.snackbar("Error", "Cek token: $e");
      Get.offAllNamed(Routes.login);
    }
  }
}
