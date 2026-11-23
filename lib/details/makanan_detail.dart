import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:pas_kelas_11/controllers/makanan_detail_controller.dart';

class MakananDetail extends StatelessWidget {
  MakananDetail({super.key});

  final controller = Get.put(MakananDetailController());

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Container(
        margin: EdgeInsets.all(10),
        child: Column(
          children: [
            Image.network(controller.gambar),
            SizedBox(height: 10),
            Text(
              controller.namaMakanan,
              style: TextStyle(fontSize: 22, fontWeight: FontWeight.bold),
            ),
            SizedBox(height: 10),
            Text(controller.harga, style: TextStyle(fontSize: 16)),
            SizedBox(height: 10),
            Text(controller.deskripsi, style: TextStyle(fontSize: 16)),
            TextField(
              keyboardType: TextInputType.number,
              decoration: InputDecoration(
                hint: Text("Masukkan jumlah yang ingin dipesan"),
                border: OutlineInputBorder(),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
