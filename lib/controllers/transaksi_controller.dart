import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:pas_kelas_11/models/makanan_model.dart';

class TransaksiController extends GetxController {
  final MakananModel makananModel = Get.arguments as MakananModel;
  final txtJumlah = TextEditingController();

  var subtotal = 0.0.obs;
  var ppn = 0.0.obs;
  var total = 0.0.obs;
  var sudahDihitung = false.obs;

  int get harga =>
      int.tryParse(
        makananModel.hargaMakanan.toString().replaceAll(RegExp(r'[^0-9]'), ''),
      ) ??
      0;

  void bayar() {
    final jumlah = int.tryParse(txtJumlah.text) ?? 0;
    if (jumlah <= 0) {
      Get.snackbar("Error", "Jumlah tidak boleh 0");
    }
    subtotal.value = harga * jumlah.toDouble();
    ppn.value = subtotal.value * 0.05;
    total.value = subtotal.value + ppn.value;
    sudahDihitung.value = true;
  }

  String rupiah(double angka) =>
      "Rp ${angka.round().toString().replaceAllMapped(RegExp(r'\B(?=(\d{3})+(?!\d))'), (m) => '.')}";
}
