import 'package:get/get.dart';
import 'package:pas_kelas_11/models/team_model.dart';
import 'package:http/http.dart' as http;

class FeatPageController extends GetxController {
  var isLoading = false.obs;
  var teamModel = <Team>[].obs;

  @override
  void onInit() {
    super.onInit();
    fetchTeams();
  }

  Future<void> fetchTeams() async {
    isLoading.value = true;
    try {
      final response = await http.get(
        Uri.parse(
          "https://www.thesportsdb.com/api/v1/json/123/search_all_teams.php?l=English%20Premier%20League",
        ),
      );
      if (response.statusCode == 200) {
        teamModel.value = premierLeagueModelFromJson(response.body).teams;
      } else {
        Get.snackbar("Gagal", "Cek koneksi internet");
      }
    } catch (e) {
      Get.snackbar("Gagal", e.toString());
    }
    isLoading.value = false;
  }
}
