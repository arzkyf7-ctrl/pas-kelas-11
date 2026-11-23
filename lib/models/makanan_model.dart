class MakananModel {
  String namaMakanan;
  String hargaMakanan;
  String deskripsiMakanan;
  String gambarMakanan;

  MakananModel({
    required this.namaMakanan,
    required this.hargaMakanan,
    this.deskripsiMakanan = "",
    this.gambarMakanan = "",
  });
}
