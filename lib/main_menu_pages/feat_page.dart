import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:pas_kelas_11/controllers/feat_page_controller.dart';

class FeatPage extends StatelessWidget {
  FeatPage({super.key});

  final controller = Get.put(FeatPageController());

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text("Feat Page")),
      body: Obx(
        () => controller.isLoading.value
            ? const Center(child: CircularProgressIndicator())
            : ListView.builder(
                padding: const EdgeInsets.all(10),
                itemCount: controller.teamModel.length,
                itemBuilder: (context, index) {
                  final team = controller.teamModel[index];
                  return Card(
                    child: ListTile(
                      leading: Image.network(
                        team.strBadge,
                        width: 50,
                        height: 50,
                        errorBuilder: (context, error, stackTrace) =>
                            const Icon(Icons.badge, size: 40),
                      ),
                      title: Text(team.strTeam),
                      subtitle: Text(team.strStadium),
                    ),
                  );
                },
              ),
      ),
    );
  }
}
