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
                  style: const TextStyle(color: Colors.black),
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
      if (controller.filteredConsultations.isEmpty) {
        return const Center(child: Text("Aucune consultation trouvée"));
      }
      return ListView.builder(
        itemCount: controller.filteredConsultations.length,
        itemBuilder: (context, index) {
          final item = controller.filteredConsultations[index];
          return ConsultationCard(consultation: item); 
          // Note : Adapte les champs dans ConsultationCard (ex: item.voteCount au lieu de participants)
        },
      );
    }),
    );
  }
}
