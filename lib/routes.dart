import 'package:get/get.dart';
import 'package:pas_kelas_11/details/makanan_detail.dart';
import 'package:pas_kelas_11/main_menu_pages/cart_page.dart';
import 'package:pas_kelas_11/main_menu_pages/feat_page.dart';
import 'package:pas_kelas_11/main_menu_pages/home_page.dart';
import 'package:pas_kelas_11/main_menu_pages/profile_page.dart';
import 'package:pas_kelas_11/pages/checkout_page.dart';
import 'package:pas_kelas_11/pages/login_page.dart';
import 'package:pas_kelas_11/pages/main_menu_page.dart';
import 'package:pas_kelas_11/pages/splash_screen_page.dart';
import 'package:pas_kelas_11/pages/transaksi_page.dart';

class Routes {
  static const String splash = '/splash';
  static const String login = '/login';
  static const String makananDetail = '/makananDetail';
  static const String homePage = '/homePage';
  static const String profilePage = '/profilePage';
  static const String featPage = '/featPage';
  static const String mainMenuPage = '/mainMenuPage';
  static const String transaksiPage = '/transaksiPage';
  static const String cartPage = '/cartPage';
  static const String checkoutPage = '/checkoutPage';

  static final pages = [
    GetPage(name: splash, page: () => SplashScreenPage()),
    GetPage(name: login, page: () => LoginPage()),
    GetPage(name: makananDetail, page: () => MakananDetail()),
    GetPage(name: homePage, page: () => HomePage()),
    GetPage(name: profilePage, page: () => ProfilePage()),
    GetPage(name: featPage, page: () => FeatPage()),
    GetPage(name: mainMenuPage, page: () => MainMenuPage()),
    GetPage(name: transaksiPage, page: () => TransaksiPage()),
    GetPage(name: cartPage, page: () => CartPage()),
    GetPage(name: checkoutPage, page: () => CheckoutPage()),
  ];
}
