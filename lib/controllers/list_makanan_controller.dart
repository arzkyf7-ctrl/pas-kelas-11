import 'package:get/get.dart';
import 'package:pas_kelas_11/models/makanan_model.dart';

class ListMakananController extends GetxController {
  List<MakananModel> listMakanan = [
    MakananModel(
      namaMakanan: "Nasi Goreng Spesial",
      hargaMakanan: "25.000",
      deskripsiMakanan: "Nasi goreng bumbu rempah dengan telur mata sapi, ayam suwir, dan kerupuk.",
      gambarMakanan: "https://thumb.wikimedia.org/wikipedia/commons/thumb/4/46/Nasi_Goreng_Kampung.jpg/330px-Nasi_Goreng_Kampung.jpg",
    ),
    MakananModel(
      namaMakanan: "Ayam Bakar Madu",
      hargaMakanan: "30.000",
      deskripsiMakanan: "Ayam bakar olesan madu murni lengkap dengan sambal terasi dan lalapan.",
      gambarMakanan: "https://encrypted-tbn0.gstatic.com/images?q=tbn:ANd9GcRiM8Sb9dIMnapy4q0qIO-pNQQmnvg6dEizmvLHPeXOt7G7A1aqTAj0Vj4I&s=10",
    ),
    MakananModel(
      namaMakanan: "Sate Ayam Madura",
      hargaMakanan: "28.000",
      deskripsiMakanan: "10 tusuk sate ayam daging pilihan dengan siraman bumbu kacang kental.",
      gambarMakanan: "https://upload.wikimedia.org/wikipedia/commons/a/ad/Sate_Ponorogo.jpg",
    ),
    MakananModel(
      namaMakanan: "Mie Ayam Bakso",
      hargaMakanan: "20.000",
      deskripsiMakanan: "Mie kenyal dengan topping ayam kecap, sawi hijau, dan 2 butir bakso sapi.",
      gambarMakanan: "https://thumb.wikimedia.org/wikipedia/commons/thumb/1/16/Mie_Ayam_Pangsit_Goreng.jpg/330px-Mie_Ayam_Pangsit_Goreng.jpg",
    ),
    MakananModel(
      namaMakanan: "Es Teh Manis Jumbo",
      hargaMakanan: "8.000",
      deskripsiMakanan:
          "Minuman teh melati segar dengan gula asli dan es batu kristal.",
      gambarMakanan: "https://d1vbn70lmn1nqe.cloudfront.net/prod/wp-content/uploads/2021/06/15093247/Ketahui-Fakta-Es-Teh-Manis.jpg",
    ),
  ];
}
