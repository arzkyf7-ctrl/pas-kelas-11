import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:number_inc_dec/number_inc_dec.dart';
import 'package:pas_kelas_11/controllers/cart_provider_controller.dart';
import 'package:pas_kelas_11/controllers/list_makanan_controller.dart';
import 'package:pas_kelas_11/routes.dart';
import 'package:pas_kelas_11/utils/format_rupiah.dart';
import 'package:pas_kelas_11/widgets/summary_row.dart';

class CartPage extends StatelessWidget {
  CartPage({super.key});

  final makananController = Get.put(ListMakananController(), permanent: true);
  final cartController = Get.put(CartProviderController(), permanent: true);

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
                      SummaryRow(
                        label: 'Subtotal',
                        value: formatRupiah(cartController.subtotal.value),
                      ),
                      SummaryRow(
                        label: 'Diskon 10%',
                        value: '- ${formatRupiah(cartController.diskon.value)}',
                      ),
                      SummaryRow(
                        label: 'PPN 5%',
                        value: formatRupiah(cartController.pajak.value),
                      ),
                      SummaryRow(
                        label: 'Harga Akhir',
                        value: formatRupiah(cartController.hargaAkhir.value),
                      ),
                    ],
                  ),
                ),
              ),
            ),
            SizedBox(height: 8),
            Obx(
              () => SizedBox(
                width: double.infinity,
                child: ElevatedButton(
                  onPressed: cartController.hargaAkhir.value > 0
                      ? () => Get.toNamed(Routes.checkoutPage)
                      : null,
                  child: Text('Checkout'),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
