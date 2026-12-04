import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:pas_kelas_11/controllers/cart_provider_controller.dart';
import 'package:pas_kelas_11/utils/format_rupiah.dart';
import 'package:pas_kelas_11/widgets/summary_row.dart';

class CheckoutPage extends StatelessWidget {
  CheckoutPage({super.key});

  final cartController = Get.find<CartProviderController>();

  @override
  Widget build(BuildContext context) {
    final items = cartController.itemDipesan;
    return Scaffold(
      body: Padding(
        padding: EdgeInsets.all(10),
        child: Column(
          children: [
            Expanded(
              child: ListView.separated(
                itemCount: items.length,
                separatorBuilder: (_, __) => const Divider(),
                itemBuilder: (context, index) {
                  final item = items[index];
                  return ListTile(
                    title: Text(item.makanan.namaMakanan),
                    subtitle: Text(
                      '${item.qty} × ${formatRupiah(item.subtotal)}',
                    ),
                    trailing: Text(formatRupiah(item.subtotal)),
                  );
                },
              ),
            ),
            Card(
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
            SizedBox(height: 8),
            SizedBox(
              width: double.infinity,
              child: ElevatedButton(
                onPressed: () {
                  cartController.reset();
                  Get.back();
                  Get.snackbar(
                    'Berhasil',
                    'Pesanan dikonfirmasi',
                    snackPosition: SnackPosition.BOTTOM,
                  );
                },
                child: Text('Konfirmasi Pesanan'),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
