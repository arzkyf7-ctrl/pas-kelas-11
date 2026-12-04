import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:pas_kelas_11/controllers/list_makanan_controller.dart';
import 'package:pas_kelas_11/models/makanan_model.dart';

class CartProviderController extends GetxController {
  static const double ppnRate = 0.05;
  final Map<String, TextEditingController> _qtyControllers = {};
  final subtotal = 0.0.obs;
  final pajak = 0.0.obs;
  final hargaAkhir = 0.0.obs;

  TextEditingController quantityControllerFor(MakananModel makanan) {
    return _qtyControllers.putIfAbsent(makanan.namaMakanan, () {
      final c = TextEditingController(text: '0');
      c.addListener(hitung);
      return c;
    });
  }

  double _parseHarga(String harga) {
    final digits = harga.replaceAll(RegExp(r'[^0-9]'), '');
    return double.tryParse(digits) ?? 0;
  }

  void hitung() {
    final makananController = Get.find<ListMakananController>();

    double sub = 0;
    for (final makanan in makananController.listMakanan) {
      final qty =
          int.tryParse(_qtyControllers[makanan.namaMakanan]?.text ?? '0') ?? 0;
      sub += qty * _parseHarga(makanan.hargaMakanan);
    }
    subtotal.value = sub;
    pajak.value = sub * ppnRate;
    hargaAkhir.value = sub + pajak.value;
  }

  @override
  void onClose() {
    for (final c in _qtyControllers.values) {
      c.dispose();
    }
    super.onClose();
  }
}
