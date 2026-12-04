import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:number_inc_dec/number_inc_dec.dart';
import 'package:pas_kelas_11/controllers/cart_provider_controller.dart';
import 'package:pas_kelas_11/controllers/list_makanan_controller.dart';

class CartPage extends StatelessWidget {
  CartPage({super.key});

  final makananController = Get.put(ListMakananController());
  final cartController = Get.put(CartProviderController());

  String rupiah(double value) {
    final s = value.round().toString();
    final formatted = s.replaceAllMapped(
      RegExp(r'\B(?=(\d{3})+(?!\d))'),
      (m) => '.',
    );
    return 'Rp $formatted';
  }

  Widget _row(String label, String value, {bool bold = false}) {
    final style = TextStyle(
      fontSize: bold ? 18 : 15,
      fontWeight: bold ? FontWeight.bold : FontWeight.normal,
    );
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 2),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Text(label, style: style),
          Text(value, style: style),
        ],
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Container(
        margin: const EdgeInsets.all(10),
        child: Column(
          children: [
            Expanded(
              child: ListView.builder(
                itemCount: makananController.listMakanan.length,
                itemBuilder: (context, index) {
                  final makanan = makananController.listMakanan[index];
                  return Card(
                    child: Column(
                      children: [
                        Text(makanan.namaMakanan),
                        Text(makanan.hargaMakanan),
                        NumberInputPrefabbed.roundedButtons(
                          controller: cartController.quantityControllerFor(
                            makanan,
                          ),
                          min: 0,
                          buttonArrangement: ButtonArrangement.incRightDecLeft,
                        ),
                      ],
                    ),
                  );
                },
              ),
            ),
            Obx(
              () => Card(
                child: Padding(
                  padding: const EdgeInsets.all(12),
                  child: Column(
                    children: [
                      _row('Subtotal', rupiah(cartController.subtotal.value)),
                      _row('PPN 5%', rupiah(cartController.pajak.value)),
                      _row(
                        'Harga Akhir',
                        rupiah(cartController.hargaAkhir.value),
                        bold: true,
                      ),
                    ],
                  ),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
