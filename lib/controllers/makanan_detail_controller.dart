import 'package:flutter/material.dart';
import 'package:get/get.dart';

class MakananDetailController extends GetxController {
  late String namaMakanan = "";
  late String harga = "";
  late String deskripsi = "";
  late String gambar = "";
  var subtotal = 0.0.obs;
  var kenaPajak = 0.0.obs;
  var totalBayar = 0.0.obs;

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

  void bayarMakanan(double harga, double jumlah, double ppn) {
    subtotal.value = harga * jumlah;
    kenaPajak.value = subtotal * 0.05;
  }
}
