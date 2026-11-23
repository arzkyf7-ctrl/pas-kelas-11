import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:pas_kelas_11/controllers/list_makanan_controller.dart';
import 'package:pas_kelas_11/routes.dart';

class HomePage extends StatelessWidget {
  HomePage({super.key});

  final controller = Get.put(ListMakananController());

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Padding(
            padding: EdgeInsets.all(10),
            child: Text("Daftar Makanan dan Minuman"),
          ),
          Container(
            height: 200,
            child: ListView.builder(
              scrollDirection: Axis.horizontal,
              itemCount: controller.listMakanan.length,
              itemBuilder: (context, index) {
                final makanan = controller.listMakanan[index];
                return InkWell(
                  onTap: () {
                    Get.toNamed(
                      Routes.makananDetail,
                      arguments: {
                        'nama': makanan.namaMakanan,
                        'harga': makanan.hargaMakanan,
                        'deskripsi': makanan.deskripsiMakanan,
                        'gambar': makanan.gambarMakanan,
                      },
                    );
                  },
                  child: Container(
                    width: 160,
                    margin: EdgeInsets.only(right: 10),
                    decoration: BoxDecoration(
                      borderRadius: BorderRadius.circular(10),
                    ),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,

                      children: [
                        ClipRRect(
                          borderRadius: BorderRadius.vertical(
                            top: Radius.circular(10),
                          ),
                          child: Image.network(
                            makanan.gambarMakanan,
                            height: 110,
                            width: double.infinity,
                            fit: BoxFit.cover,
                            errorBuilder: (context, error, stackTrace) {
                              return Placeholder();
                            },
                          ),
                        ),
                        Padding(
                          padding: EdgeInsets.all(8),
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Text(makanan.namaMakanan),
                              SizedBox(height: 4),
                              Text("Rp ${makanan.hargaMakanan}"),
                            ],
                          ),
                        ),
                      ],
                    ),
                  ),
                );
              },
            ),
          ),
        ],
      ),
    );
  }
}
