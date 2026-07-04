import 'package:civic_voice/core/utils/app_color.dart';
import 'package:civic_voice/core/utils/app_loader.dart';
import 'package:civic_voice/data/models/user.register.model.dart';
import 'package:civic_voice/data/providers/auth_provider.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';

class RegisterController extends GetxController {
  final AuthProvider _authProvider = Get.find<AuthProvider>();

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
    // Vérification du formulaire
    if (!registerFormKey.currentState!.validate()) return;

    try {
      isLoading(true);
      AppLoader.show();

      final userModel = UserRegisterModel(
        email: emailController.text.trim().toLowerCase(),
        password: passwordController.text,
        phoneNumber: emailController.text.trim(),
        idCardNumber: ninaController.text.trim().toUpperCase(),
      );

      final response = await _authProvider.register(userModel);
      AppLoader.hide();
      // Gestion de la réponse
      if (response.status.isOk) {
        Get.snackbar(
          "Succès",
          "Votre compte a été créé avec succès !",
          backgroundColor: MyAppColors.Success,
          colorText: MyAppColors.TextWhite,
        );
         // Petite attente UX
      await Future.delayed(
        const Duration(milliseconds: 500),
      );

      Get.offAllNamed("/login");
      } else {
        _showErrorSnackbar(response);
      }
    } catch (error) {
      // Erreur technique (ex: Coupure internet, Timeout)
      // print("Erreur critique Register: $error");
      Get.snackbar(
        "Erreur Réseau",
        "Impossible de joindre le serveur. Vérifiez votre connexion.",
        backgroundColor: Colors.orange,
        colorText: Colors.white,
      );
    } finally {
      AppLoader.hide();
      isLoading(false);
    }
  }

  // Fonction utilitaire pour éviter de polluer la méthode principale
  void _showErrorSnackbar(Response response) {
    String message =
        response.body?['message'] ??
        "Échec de l'inscription (${response.statusCode})";

    Get.snackbar(
      "Erreur",
      message,
      backgroundColor: MyAppColors.Error,
      colorText: MyAppColors.TextWhite,
      snackPosition: SnackPosition.TOP,
      icon: const Icon(Icons.warning, color: Colors.white),
    );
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
