import 'package:civic_voice/core/utils/app_loader.dart';
import 'package:get/get.dart';

class VoteController extends GetxController {
  var selectedOptionId = "".obs;

  void selectOption(String id) {
    selectedOptionId.value = id;
  }

  void submitVote(String consultationId) async {
    try {
      if (selectedOptionId.value.isEmpty) {
        Get.snackbar(
          "Erreur",
          "Veuillez choisir une option avant de voter",
          snackPosition: SnackPosition.TOP,
        );
        return;
      }
      AppLoader.show();

      await Future.delayed(const Duration(seconds: 2));

      AppLoader.hide();

      Get.back();
      Get.snackbar("Succès", "Votre vote a été pris en compte !");
    } catch (e) {
      Get.snackbar(
        "Erreur",
        "Une erreur est survenue lors de l'enregistrement de votre vote",
      );
    }
  }
}
