import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:pas_kelas_11/models/login_page_model.dart';
import 'package:http/http.dart' as http;
import 'package:pas_kelas_11/routes.dart';
import 'package:shared_preferences/shared_preferences.dart';

class LoginPageController extends GetxController {
  TextEditingController inputTextUsername = TextEditingController();
  TextEditingController inputTextPassword = TextEditingController();
  var isLoading = false.obs;
  var loginModel = Rxn<LoginModel>();

  void login() async {
    if (inputTextUsername.text.toString().isEmpty ||
        inputTextPassword.text.toString().isEmpty) {
      Get.snackbar("Error", "Nama pengguna dan kata sandi harus terisi!");
    } else {
      try {
        isLoading.value = true;
        final url = Uri.parse("https://mediadwi.com/api/latihan/login");
        final response = await http.post(
          url,
          body: {
            "username": inputTextUsername.text,
            "password": inputTextPassword.text,
          },
        );
        isLoading.value = false;
        if (response.statusCode == 200) {
          loginModel.value = loginModelFromJson(response.body);
          if (loginModel.value?.status == true) {
            String token = loginModel.value!.token.toString();
            final prefs = await SharedPreferences.getInstance();
            await prefs.setString('token', token);

            Get.snackbar("Berhasil", loginModel.value!.message.toString());
            Get.offNamed(Routes.mainMenuPage);
          } else {
            Get.snackbar("Gagal", loginModel.value!.message.toString());
          }
        } else {
          Get.snackbar("Gagal", "Cek koneksi internet");
        }
      } catch (e) {
        Get.snackbar("Gagal", e.toString());
      }
    }
  }
}
