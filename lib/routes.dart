import 'package:get/get.dart';
import 'package:pas_kelas_11/details/makanan_detail.dart';
import 'package:pas_kelas_11/menu/home_page.dart';
import 'package:pas_kelas_11/menu/profile_page.dart';
import 'package:pas_kelas_11/pages/login_page.dart';

class Routes {
  static const String login = '/login';
  static const String makananDetail = '/makananDetail';
  static const String homePage = '/homePage';
  static const String profilePage = '/profilePage';

  static final pages = [
    GetPage(name: login, page: () => LoginPage()),
    GetPage(name: makananDetail, page: () => MakananDetail()),
    GetPage(name: homePage, page: () => HomePage()),
    GetPage(name: profilePage, page: () => ProfilePage()),
  ];
}
