import 'package:civic_voice/core/utils/app_color.dart';
import 'package:civic_voice/core/utils/app_loader.dart';
import 'package:civic_voice/data/models/user.login.model.dart';
import 'package:civic_voice/data/providers/auth_provider.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:get_storage/get_storage.dart';

class LoginController extends GetxController {
  final AuthProvider _authProvider = Get.find<AuthProvider>();
  //la validation du formulaire
  final loginFormKey = GlobalKey<FormState>();
  final box = GetStorage();

  final emailOrPhoneController = TextEditingController();
  final passwordController = TextEditingController();

  var isLoading = false.obs;
  var isFormValid = false.obs;
  //validation du formulaire
  void validateForm() {
    isFormValid(loginFormKey.currentState?.validate() ?? false);
  }

  // validort pour email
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
        AppLoader.show();
        isLoading(true);

        // Création du modèle
        final loginData = LoginModel(
          identifier: emailOrPhoneController.text.trim(),
          password: passwordController.text,
        );
        final response = await _authProvider.login(loginData);

        AppLoader.hide();

        if (response.status.isOk) {
          box.write('isLoggedIn', true);
          box.write('userData', response.body['user']);
          box.write('token', response.body['accessToken']);
          box.write('Refrestoken', response.body['refressToken']);

          Get.snackbar(
            "Succès",
            "Ravi de vous revoir !",
            snackPosition: SnackPosition.TOP,
            backgroundColor: Colors.green,
            colorText: Colors.white,
          );
          Get.offAllNamed("/otp");
        } else {
          // --- GESTION DES ERREURS SERVEUR ---
          String message = _handleHttpError(response);

          Get.snackbar(
            "Échec de connexion",
            message,
            snackPosition: SnackPosition.TOP,
            backgroundColor: MyAppColors.Error,
            colorText: Colors.white,
            icon: const Icon(Icons.error_outline, color: Colors.white),
          );
        }
      } catch (e) {
        AppLoader.hide();
        print(":::::::::::::::::::::Login Error: $e");
        Get.snackbar(
          "Erreur Réseau",
          "Impossible de joindre le serveur. Vérifiez votre connexion.",
          backgroundColor: Colors.orange,
          colorText: Colors.white,
        );
      } finally {
        isLoading(false);
      }
    }
  }

  String _handleHttpError(Response response) {
    switch (response.statusCode) {
      case 400:
        return "Données invalides. Vérifiez les champs.";
      case 401:
        return "Email ou mot de passe incorrect.";
      case 403:
        return "Compte bloqué ou non autorisé.";
      case 404:
        return "Le serveur est introuvable.";
      case 500:
        return "Erreur interne du serveur. Réessayez plus tard.";
      default:
        // Si ton backend envoie un message personnalisé dans le body :
        return response.body?['message'] ??
            "Une erreur inattendue est survenue (${response.statusCode})";
    }
  }

  @override
  void onClose() {
    emailOrPhoneController.dispose();
    passwordController.dispose();
    super.onClose();
  }
}
