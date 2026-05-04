import 'package:civic_voice/core/utils/app_loader.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';

class LoginController extends GetxController {
  //la validation du formulaire
  final loginFormKey = GlobalKey<FormState>();

  final emailOrPhoneController = TextEditingController();
  final passwordController = TextEditingController();

  var isLoading = false.obs;
  var isFormValid = false.obs;

  void validateForm() {
    isFormValid(loginFormKey.currentState?.validate() ?? false);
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
      return null; // C've un numéro valide
    } else {
      return 'Entrez un email valide ou un numéro à 8 chiffres';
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

  void login() async {
    if (loginFormKey.currentState!.validate()) {
      try {
        AppLoader.show(); // Affiche la card
      
      await Future.delayed(const Duration(seconds: 2));
      
      AppLoader.hide(); // Cache la card
        Get.offAllNamed("/otp");
      } catch (error) {
        isLoading(false);
        Get.snackbar("Erreur", "Identifiants incorrects");
        Get.offAllNamed("/otp");
      } finally {
        isLoading(false);
      }
    }
  }

  @override
  void onClose() {
    emailOrPhoneController.dispose();
    passwordController.dispose();
    super.onClose();
  }
}
