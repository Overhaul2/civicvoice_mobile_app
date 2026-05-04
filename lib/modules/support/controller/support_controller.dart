
import 'package:civic_voice/core/utils/app_color.dart';
import 'package:get/get.dart';
import 'package:flutter/material.dart';
class SupportController extends GetxController{



final formKey = GlobalKey<FormState>();
  
  // Contrôleurs de texte
  final emailController = TextEditingController();
  final subjectController = TextEditingController();
  final messageController = TextEditingController();

  var isLoading = false.obs;

  void sendMessage() async {
    if (formKey.currentState!.validate()) {
      isLoading.value = true;
      
      // Simulation d'un appel API (Express.js)
      await Future.delayed(const Duration(seconds: 2));
      
      isLoading.value = false;
      
      Get.back(); // Retourner à la page précédente
      Get.snackbar(
        "Message envoyé",
        "Merci Ali, notre équipe vous répondra dans les plus brefs délais.",
        snackPosition: SnackPosition.BOTTOM,
        backgroundColor: MyAppColors.Secondary,
        colorText: MyAppColors.White,
      );
    }
  }

  @override
  void onClose() {
    emailController.dispose();
    subjectController.dispose();
    messageController.dispose();
    super.onClose();
  }
  
}