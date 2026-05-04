
import 'package:get/get.dart';

class ProfileController extends GetxController{



  // Données simulées basées sur ton profil
  var userName = "Ali Sidibé".obs;
  var userEmail = "ali.sidibe@example.ml".obs;
  var userRole = "Citoyen / Entrepreneur".obs;

  void logout() {
    // Logique de déconnexion
    Get.offAllNamed("/login");
    Get.snackbar(
      "Déconnexion", 
      "Vous avez été déconnecté avec succès",
      snackPosition: SnackPosition.BOTTOM
    );
  }
}