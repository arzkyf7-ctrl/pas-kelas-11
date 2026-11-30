import 'package:flutter/material.dart';
import 'package:get/get.dart';

class MakananDetailController extends GetxController {
  late String namaMakanan = "";
  late String harga = "";
  late String deskripsi = "";
  late String gambar = "";
  TextEditingController txtJumlah = TextEditingController();

  @override
  void onInit() {
    super.onInit();
    final arguments = Get.arguments;
    if (arguments is Map) {
      namaMakanan = arguments['namaMakanan'] ?? '';
      harga = arguments['harga'] ?? '';
      deskripsi = arguments['deskripsi'] ?? '';
      gambar = arguments['gambar'] ?? '';
    }
    update();
  }
}
