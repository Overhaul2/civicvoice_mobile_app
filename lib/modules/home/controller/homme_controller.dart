import 'package:civic_voice/core/utils/app_loader.dart';
import 'package:civic_voice/data/models/consultation_model.dart';
import 'package:get/get.dart';

class Homecontroller extends GetxController {
  @override
  void onInit() {
    super.onInit();
    loadMockData();
  }

  // Index pour suivre la destination sélectionnée
  var selectedIndex = 0.obs;

  void changePage(int index) async {
    selectedIndex.value = index;
    Get.back();

    switch (index) {
      case 0:
        break;
      case 1:
        await Get.toNamed('/eng');
        selectedIndex.value = 0;
        break;
      case 2:
        await Get.toNamed('/profile');
        selectedIndex.value = 0;
        break;
      case 3:
        await Get.toNamed('/settings');
        selectedIndex.value = 0;
        break;
      case 4:
        await Get.toNamed('/about');
        selectedIndex.value = 0;
        break;
      case 5:
        await Get.toNamed('/support');
        selectedIndex.value = 0;
        break;
      case 6:
        // Logique de partage (ex: package share_plus)
        selectedIndex.value = 0;
        break;
      case 7:
        logout();
        break;
    }
  }

  void logout() async {
    try {
      AppLoader.show();

      await Future.delayed(const Duration(seconds: 2));

      AppLoader.hide();
      Get.offAllNamed('/login');
    } catch (e) {
      Get.snackbar('Erreur', 'Une erreur est survenue lors de la déconnexion');
    }
  }

  // Liste complète venant du "backend"
  var allConsultations = <Consultation>[].obs;
  // Liste affichée (filtrée par la recherche)
  var filteredConsultations = <Consultation>[].obs;

  var isSearching = false.obs;

  void loadMockData() {
    List<Consultation> serverData = [
      Consultation(
        id: "1",
        title: "Nouveau forage à Sébénikoro",
        description: "Installation d'un forage solaire...",
        voteCount: 1245,
        imageUrl: "assets/images/forage.jpg",
        createdAt: DateTime.now(),
      ),
      Consultation(
        id: "2",
        title: "Ecole fondamentale à Sénou",
        description: "Construction de 3 nouvelles salles...",
        voteCount: 850,
        imageUrl: "assets/images/ecole.jpg",
        createdAt: DateTime.now(),
      ),
    ];
    allConsultations.assignAll(serverData);
    filteredConsultations.assignAll(serverData);
  }

  // Logique de recherche
  void filterConsultations(String query) {
    if (query.isEmpty) {
      filteredConsultations.assignAll(allConsultations);
    } else {
      filteredConsultations.assignAll(
        allConsultations
            .where((c) => c.title.toLowerCase().contains(query.toLowerCase()))
            .toList(),
      );
    }
  }
}
