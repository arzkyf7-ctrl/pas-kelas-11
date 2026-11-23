import 'package:get/get.dart';
import 'package:pas_kelas_11/models/team_model.dart';
import 'package:http/http.dart' as http;

class FeatPageController extends GetxController {
  var isLoading = false.obs;
  var teamModel = Rxn<PremierLeagueModel>();

  void show() async {
    try {
      isLoading.value = true;
      final url = Uri.parse(
        "https://www.thesportsdb.com/api/v1/json/123/search_all_teams.php?l=English%20Premier%20League",
      );
      //final response = await http.get(url)
    } catch (e) {
      Get.snackbar("Gagal", e.toString());
    }
  }
}
