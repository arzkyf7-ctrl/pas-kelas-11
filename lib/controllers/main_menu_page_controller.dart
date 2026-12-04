import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:pas_kelas_11/main_menu_pages/cart_page.dart';
import 'package:pas_kelas_11/main_menu_pages/feat_page.dart';
import 'package:pas_kelas_11/main_menu_pages/home_page.dart';
import 'package:pas_kelas_11/main_menu_pages/profile_page.dart';
import 'package:pas_kelas_11/models/main_menu_page_model.dart';

class MainMenuPageControllerX extends GetxController {
  var selectedIndex = 0.obs;

  final List<MainMenuPageModel> menuItems = [
    MainMenuPageModel(title: 'Home', icon: Icons.home),
    MainMenuPageModel(title: 'Profile', icon: Icons.account_box),
    MainMenuPageModel(title: 'Feat', icon: Icons.sports_soccer),
    MainMenuPageModel(title: 'Cart', icon: Icons.shopping_cart),
  ];

  final List<Widget> pages = [
    HomePage(),
    ProfilePage(),
    FeatPage(),
    CartPage(),
  ];

  void changePage(int index) {
    selectedIndex.value = index;
    Get.back();
  }
}
