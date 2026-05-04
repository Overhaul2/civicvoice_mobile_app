import 'package:flutter/material.dart';
import 'package:get/get.dart';

class RegisterController extends GetxController {
  final registerFormKey = GlobalKey<FormState>();
  final emailController = TextEditingController();
  final ninaController = TextEditingController();
  final passwordController = TextEditingController();
  var isLoading = false.obs;
  var isFormValid = false.obs;  

  void validateForm() {
    isFormValid(registerFormKey.currentState?.validate() ?? false);
  }

  String? validateEmailOrPhone(String? value) {
    if (value == null || value.isEmpty) {
      return 'Ce champ est obligatoire';
    }

    // Regex pour l'Email
    final emailRegExp = RegExp(
      r"^[a-zA-Z0-9.a-zA-Z0-9.!#$%&'*+-/=?^_`{|}~]+@[a-zA-Z0-9]+\.[a-zA-Z]+",
    );

    // Regex pour le téléphone (exactement 8 chiffres)
    final phoneRegExp = RegExp(r'^\d{8}$');

    if (emailRegExp.hasMatch(value)) {
      return null; // C'est un email valide
    } else if (phoneRegExp.hasMatch(value)) {
      return null; // C'est un numéro valide
    } else {
      return 'Entrez un email valide ou un numéro à 8 chiffres';
    }
  }

void register() async {
    if (registerFormKey.currentState!.validate()) {
      try {
        Get.snackbar(
          "Succès",
          "Inscription réussie",
          snackPosition: SnackPosition.BOTTOM,
          backgroundColor: Colors.green,
          colorText: Colors.white,
        );
        Get.offAllNamed("/home");
      } catch (error) {
        isLoading(false);
        Get.snackbar(
          "Erreur",
          "Échec de l'inscription",
          snackPosition: SnackPosition.BOTTOM,
          backgroundColor: Colors.red,
          colorText: Colors.white,
        );
      }
    }
  } 
  // Validateur Mot de Passe (Maj, Min, Nombre, 8 caract.)
  String? validatePassword(String? value) {
    if (value == null || value.isEmpty) return 'Mot de passe obligatoire';

    // Regex : (?=.*[A-Z]) -> 1 Maj, (?=.*[a-z]) -> 1 min, (?=.*\d) -> 1 chiffre
    final passwordRegExp = RegExp(r'^(?=.*[A-Z])(?=.*[a-z])(?=.*\d).{8,}$');

    if (!passwordRegExp.hasMatch(value)) {
      return '8 carac. min (1 Maj, 1 min, 1 chiffre)';
    }
    return null;
  }

  // Validateur NINA (15 chiffres + 1 Majuscule à la fin)
  String? validateNINA(String? value) {
    if (value == null || value.isEmpty) return 'Numéro NINA obligatoire';

    // Regex : \d{15} -> 15 chiffres, [A-Z]$ -> finit par une lettre majuscule
    final ninaRegExp = RegExp(r'^\d{15}[A-Z]$');

    if (!ninaRegExp.hasMatch(value)) {
      return 'NINA invalide (15 chiffres suivis d\'une lettre MAJ)';
    }
    return null;
  }

  @override
  void onClose() {
    emailController.dispose();
    passwordController.dispose();
    ninaController.dispose();
    super.onClose();
  }
}
