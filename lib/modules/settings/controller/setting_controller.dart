
import 'package:flutter/material.dart';
import 'package:get/get.dart';

class SettingController extends GetxController {
  @override
  void onInit() {
    super.onInit();
  }



  // On initialise avec le mode actuel de l'app
  var isDarkMode = Get.isDarkMode.obs;

  void toggleTheme(bool value) {
    isDarkMode.value = value;
    
    // Change le thème instantanément
    Get.changeTheme(
      value ? ThemeData.dark(useMaterial3: true) : ThemeData.light(useMaterial3: true),
    );
  }
}