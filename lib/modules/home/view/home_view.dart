import 'package:civic_voice/core/utils/app_color.dart';
import 'package:civic_voice/core/utils/app_drawer.dart';
import 'package:civic_voice/core/utils/card_consultation.dart';
import 'package:get/get.dart';
import 'package:flutter/material.dart';
import '../controller/homme_controller.dart';

class HomeView extends GetView<Homecontroller> {
  const HomeView({super.key});
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Obx(
          () => controller.isSearching.value
              ? TextField(
                  autofocus: true,
                  style: const TextStyle(color: MyAppColors.TextBlack),
                  decoration: const InputDecoration(
                    hintText: "Rechercher une consultation...",
                    border: InputBorder.none,
                  ),
                  onChanged: (value) => controller.filterConsultations(value),
                )
              : const Text("Civic Voice"),
        ),
        actions: [
          Obx(
            () => IconButton(
              icon: Icon(
                controller.isSearching.value ? Icons.close : Icons.search,
              ),
              onPressed: () {
                controller.isSearching.value = !controller.isSearching.value;
                if (!controller.isSearching.value) {
                  controller.filterConsultations(
                    "",
                  ); // Réinitialise si on ferme
                }
              },
            ),
          ),
        ],
      ),
      // Dans votre build ou via GetView<MyDrawerController>
      drawer: const MyAppDrawer(),
      body: Obx(() {
        // 1. Afficher un loader si c'est le premier chargement
        if (controller.isLoading.value && controller.allConsultations.isEmpty) {
          return const Center(child: CircularProgressIndicator());
        }

        // 2. Gestion du rafraîchissement
        return RefreshIndicator(
          onRefresh: () => controller.fetchConsultations(),
          child: controller.filteredConsultations.isEmpty
              ? _buildEmptyState() // Si aucun résultat (recherche ou vide)
              : ListView.builder(
                  // physics important pour pouvoir tirer même si la liste est petite
                  physics: const AlwaysScrollableScrollPhysics(),
                  padding: const EdgeInsets.symmetric(vertical: 10),
                  itemCount: controller.filteredConsultations.length,
                  itemBuilder: (context, index) {
                    return ConsultationCard(
                      consultation: controller.filteredConsultations[index],
                    );
                  },
                ),
        );
      }),
    );
  }

  // Widget affiché quand la liste est vide (permet de tirer pour recharger quand même)
  Widget _buildEmptyState() {
    return ListView(
      physics: const AlwaysScrollableScrollPhysics(),
      children: [
        SizedBox(height: Get.height * 0.3),
        const Center(
          child: Column(
            children: [
              Icon(Icons.search_off, size: 60, color: MyAppColors.Grey),
              Text(
                "Aucune consultation disponible",
                style: TextStyle(color: MyAppColors.Grey),
              ),
              Text("Tirez vers le bas pour rafraîchir"),
            ],
          ),
        ),
      ],
    );
  }
}
