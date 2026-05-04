import 'dart:async';
import 'package:civic_voice/core/utils/app_loader.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';

class OtpController extends GetxController {
  final int otpLength = 4; // Longueur du code OTP
  var start = 60.obs; // Durée du timer
  var isResendEnabled = false.obs;
  Timer? _timer;

  final List<TextEditingController> otpControllers = List.generate(
    4,
    (index) => TextEditingController(),
  );
  final List<FocusNode> otpFocusNodes = List.generate(
    4,
    (index) => FocusNode(),
  );

  void startTimer() {
    start.value = 60;
    isResendEnabled.value = false;
    _timer?.cancel(); // Annule un timer précédent s'il existe

    _timer = Timer.periodic(const Duration(seconds: 1), (timer) {
      if (start.value == 0) {
        isResendEnabled.value = true;
        timer.cancel();
      } else {
        start.value--;
      }
    });
  }

  void resendOtp() {
    if (isResendEnabled.value) {
      // Simulation de l'envoi via ton backend Express.js
      print("OTP renvoyé !");
      startTimer(); // Relance le décompte
    }
  }

  void verifyOtp() async {
    try {
        AppLoader.show();
      
      await Future.delayed(const Duration(seconds: 2));
      
      AppLoader.hide(); 
        Get.snackbar(
          "Succès",
          "Connexion réussie",
          snackPosition: SnackPosition.BOTTOM,
          backgroundColor: Colors.green,
          colorText: Colors.white,
        );
        Get.offAllNamed("/homme");
    }catch(e){
      AppLoader.hide(); 
        Get.snackbar(
          "Erreur",
          "OTP incorrect, veuillez réessayer",
          snackPosition: SnackPosition.BOTTOM,
          backgroundColor: Colors.red,
          colorText: Colors.white,
        );
    }
  }

  // void verifyOtpj() {
  //   String enteredOtp = otpControllers
  //       .map((controller) => controller.text)
  //       .join();
  //   // if (enteredOtp.length == 4) {
  //   Get.snackbar(
  //     "Succès",
  //     "OTP vérifié avec succès",
  //     snackPosition: SnackPosition.BOTTOM,
  //     backgroundColor: Colors.green,
  //     colorText: Colors.white,
  //   );
  //   Get.offAllNamed("/homme");
  //   // }
  // }

  @override
  void onInit() {
    super.onInit();
    startTimer();
  }
  @override
  void onClose() {
    _timer?.cancel(); 
    super.onClose();
  }
}
