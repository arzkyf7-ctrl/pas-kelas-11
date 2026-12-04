import 'package:pas_kelas_11/controllers/list_makanan_controller.dart';

class CartItemModel {
  final ListMakananController makananController;
  int quantity;

  CartItemModel({required this.makananController, this.quantity = 1});
}
