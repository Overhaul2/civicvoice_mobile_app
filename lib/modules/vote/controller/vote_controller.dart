import 'package:civic_voice/core/utils/app_color.dart';
import 'package:civic_voice/data/providers/vote.provider.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:get_storage/get_storage.dart';

class VoteController extends GetxController {
  final VoteProvider _provider = Get.find<VoteProvider>();
  var hasVoted = false.obs;
  var selectedOptionId = ''.obs;
  var isLoading = false.obs;
  final box = GetStorage();

  Future<void> checkInitialVoteStatus(String consultationId) async {
  try {
    isLoading(true);

    // CHECK LOCAL FIRST (instantané)
    final local = box.read('voted_$consultationId');
    if (local == true) {
      hasVoted.value = true;
      return;
    }

    //  API fallback
    final response = await _provider.hasVoted(consultationId);

    if (response.status.isOk) {
      final result = response.body;

      final voted = result is Map
          ? result['hasVoted'] ?? false
          : result == true;

      hasVoted.value = voted;

      // sync cache
      if (voted) {
        box.write('voted_$consultationId', true);
      }
    }
  } finally {
    isLoading(false);
  }
}

  void selectOption(String id) {
    if (!hasVoted.value) { // On ne permet de changer la sélection que si on n'a pas encore voté
      selectedOptionId.value = id;
    }
  }


  Future<void> submitVote(String consultationId) async {
    if (selectedOptionId.value.isEmpty) {
      Get.snackbar("Erreur", "Veuillez sélectionner une option");
      return;
    }

    // AFFICHER LE POPUP DE CONFIRMATION
    Get.dialog(
      AlertDialog(
        title: const Text("Confirmer votre vote"),
        content: const Text("Êtes-vous sûr de vouloir valider ce choix ? Cette action est irréversible."),
        actions: [
          TextButton(
            onPressed: () => Get.back(), // Ferme le popup
            child: const Text("Annuler", style: TextStyle(color: Colors.red)),
          ),
          ElevatedButton(
            style: ElevatedButton.styleFrom(backgroundColor: const Color(0xFF1A4789)),
            onPressed: () {
              Get.back(); // Ferme le popup
              _executeVote(consultationId); // Exécute l'appel API
            },
            child: const Text("Confirmer", style: TextStyle(color: Colors.white)),
          ),
        ],
      ),
    );
  }

  // La logique d'envoi réelle
  Future<void> _executeVote(String consultationId) async {
    try {
      isLoading(true);
      final body = {
        "optionId": selectedOptionId.value,
        "consultationId": consultationId,
      };

      final response = await _provider.vote(body);

      if (response.status.isOk) {
        hasVoted.value = true; // ON MARQUE COMME VOTÉ
        Get.snackbar("Succès", "Vote enregistré avec succès", 
            backgroundColor: MyAppColors.Success, colorText: MyAppColors.TextWhite);
      } else {
        hasVoted.value = true; // Si l'erreur est "déjà voté", on bloque aussi l'UI
        Get.snackbar("Information", "Vous avez déjà voté pour cette consultation");
      }
    } catch (e) {
      Get.snackbar("Erreur", "Erreur lors de l'envoi");
    } finally {
      isLoading(false);
    }
  }
}

