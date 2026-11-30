import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:pas_kelas_11/controllers/transaksi_controller.dart';

class TransaksiPage extends StatelessWidget {
  TransaksiPage({super.key});
  final controller = Get.put(TransaksiController());
  @override
  Widget build(BuildContext context) {
    final modelMakanan = controller.makananModel;
    return Scaffold(
      appBar: AppBar(title: Text("Transaksi")),
      body: Padding(
        padding: EdgeInsets.all(16),
        child: Column(
          children: [
            Text(
              modelMakanan.namaMakanan,
              style: const TextStyle(fontSize: 24, fontWeight: FontWeight.bold),
            ),
            const SizedBox(height: 4),
            Text(
              controller.rupiah(controller.harga.toDouble()),
              style: const TextStyle(fontSize: 16),
            ),
            TextField(
              controller: controller.txtJumlah,
              keyboardType: TextInputType.number,
              decoration: InputDecoration(
                labelText: "Jumlah dibeli",
                border: OutlineInputBorder(),
              ),
            ),
            SizedBox(
              width: double.infinity,
              child: ElevatedButton(
                onPressed: controller.bayar,
                child: Text("Bayar"),
              ),
            ),
            SizedBox(height: 16),
            Obx(
              () => controller.sudahDihitung.value
                  ? Card(
                      child: Padding(
                        padding: EdgeInsets.all(16),
                        child: Column(
                          children: [
                            _baris(
                              "Subtotal",
                              controller.rupiah(controller.subtotal.value),
                            ),
                            _baris(
                              "PPN 5%",
                              controller.rupiah(controller.ppn.value),
                            ),
                            Divider(),
                            _baris(
                              "Total Bayar",
                              controller.rupiah(controller.total.value),
                            ),
                          ],
                        ),
                      ),
                    )
                  : SizedBox(),
            ),
          ],
        ),
      ),
    );
  }

  Widget _baris(String label, String nilai) {
    final style = TextStyle(fontSize: 16);
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: [
        Text(label, style: style),
        Text(nilai, style: style),
      ],
    );
  }
}
