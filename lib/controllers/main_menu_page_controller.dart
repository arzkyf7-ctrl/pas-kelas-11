import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:pas_kelas_11/menu/feat_page.dart';
import 'package:pas_kelas_11/menu/home_page.dart';
import 'package:pas_kelas_11/menu/profile_page.dart';
import 'package:pas_kelas_11/models/main_menu_page_model.dart';

class MainMenuPageControllerX extends GetxController {
  var selectedIndex = 0.obs;

  final List<MainMenuPageModel> menuItems = [
    MainMenuPageModel(title: 'Home', icon: Icons.home),
    MainMenuPageModel(title: 'Profile', icon: Icons.person),
    MainMenuPageModel(title: 'Feat', icon: Icons.sports_football),
  ];

  final List<Widget> pages = [HomePage(), FeatPage(), ProfilePage()];

  void changePage(int index) {
    selectedIndex.value = index;
    Get.back();
  }
}
