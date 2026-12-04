import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:pas_kelas_11/controllers/list_makanan_controller.dart';
import 'package:pas_kelas_11/models/makanan_model.dart';

class CartItem {
  final MakananModel makanan;
  final int qty;
  final double harga;

  CartItem(this.makanan, this.qty, this.harga);
  double get subtotal => qty * harga;
}

class CartProviderController extends GetxController {
  static const double ppnRate = 0.05;
  static const double discountRate = 0.10;
  static const double minBelanjaDiskon = 100000;
  final makananController = Get.put(ListMakananController(), permanent: true);
  final Map<String, TextEditingController> _qtyControllers = {};
  final subtotal = 0.0.obs;
  final diskon = 0.0.obs;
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

  List<CartItem> get itemDipesan {
    final items = <CartItem>[];
    for (final makanan in makananController.listMakanan) {
      final qty =
          int.tryParse(_qtyControllers[makanan.namaMakanan]?.text ?? '0') ?? 0;
      if (qty > 0) {
        items.add(CartItem(makanan, qty, _parseHarga(makanan.hargaMakanan)));
      }
    }
    return items;
  }

  void hitung() {
    double sub = 0;
    for (final item in itemDipesan) {
      sub += item.subtotal;
    }
    final potongan = sub >= minBelanjaDiskon ? sub * discountRate : 0.0;
    //diskon 10% jika subtotal di atas 100.000
    final kenaPajak = sub - potongan;

    subtotal.value = sub;
    diskon.value = potongan;
    pajak.value = kenaPajak * ppnRate;
    hargaAkhir.value = kenaPajak + pajak.value;
  }

  void reset() {
    for (final c in _qtyControllers.values) {
      c.text = '0';
    }
    hitung();
  }

  @override
  void onClose() {
    for (final c in _qtyControllers.values) {
      c.dispose();
    }
    super.onClose();
  }
}
