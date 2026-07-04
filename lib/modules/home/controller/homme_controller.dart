import 'package:civic_voice/core/utils/app_color.dart';
import 'package:civic_voice/core/utils/app_loader.dart';
import 'package:civic_voice/data/models/consultation_model.dart';
import 'package:civic_voice/data/providers/consult.provider.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:get_storage/get_storage.dart';

class Homecontroller extends GetxController {
  final ConsultProvider _provider = Get.find<ConsultProvider>();
  final box = GetStorage();
  var allConsultations = <Consultation>[].obs;
  var filteredConsultations = <Consultation>[].obs;
  var isLoading = false.obs;
  var isSearching = false.obs;

  @override
  void onInit() {
    super.onInit();
    fetchConsultations();
    loadLocalConsultations();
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

    // Suppression stockage local
    await box.erase();

    
    // Supprimer controllers GetX inutiles
    Get.deleteAll(force: true);
    AppLoader.hide();
    // Navigation
    Get.offAllNamed('/login');

  }
  catch (e) {
    AppLoader.hide();
    debugPrint(
      "Erreur logout: $e",
    );
    Get.snackbar(
      'Erreur',
      'Une erreur est survenue lors de la déconnexion',
    );
  }

  }

  void loadLocalConsultations() {
    try {
      var cachedData = box.read('consultations_cache');
      if (cachedData != null && cachedData is List) {
        List<Consultation> stored = cachedData
            .map((json) => Consultation.fromJson(json))
            .toList();
        allConsultations.assignAll(stored);
        filteredConsultations.assignAll(stored);
      }
    } catch (e) {
      // print("Erreur chargement cache: $e");
    }
  }

  Future<void> fetchConsultations() async {
    try {
      isLoading(true);
      final response = await _provider.getAllConsults();

      if (response.status.isOk) {
        if (response.body != null && response.body is List) {
          // Sauvegarder dans le cache local
          box.write('consultations_cache', response.body);
          // Transformation manuelle du JSON en Liste d'objets Consultation
          List<Consultation> consultations = (response.body as List)
              .map((json) => Consultation.fromJson(json))
              .toList();

          allConsultations.assignAll(consultations);
          filteredConsultations.assignAll(consultations);
        }
      } else {
        // _showErrorSnackbar(response.statusCode, response.statusText);
        Get.snackbar("Erreur", "Verifier votre connexion internet puis réessayez");
      }
    } catch (e) {
      // C'est ici qu'on gère le "No route to host" ou "Timeout"
      print("Erreur Home: $e");
      Get.snackbar(
        "Erreur de connexion",
        "Serveur introuvable. Vérifiez votre adresse IP (${_provider.httpClient.baseUrl})",
        backgroundColor: MyAppColors.Accent,
        colorText: MyAppColors.TextWhite,
      );
    } finally {
      isLoading(false);
    }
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
