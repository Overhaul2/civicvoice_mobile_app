import 'package:civic_voice/core/utils/app_color.dart';
import 'package:flutter/material.dart';
import 'package:civic_voice/modules/settings/controller/setting_controller.dart';
import 'package:get/get.dart';

class SettingView extends GetView<SettingController> {
  const SettingView({super.key});
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text("Paramètres")),
      body: ListView(
        children: [
          Obx(
            () => ListTile(
              leading: Icon(
                controller.isDarkMode.value
                    ? Icons.dark_mode
                    : Icons.light_mode,
                color: controller.isDarkMode.value ? MyAppColors.Secondary : MyAppColors.Primary,
              ),
              title: const Text("Mode Sombre"),
              subtitle: Text(
                controller.isDarkMode.value ? "Activé" : "Désactivé",
              ),
              trailing: Switch(
                value: controller.isDarkMode.value,
                onChanged: (value) => controller.toggleTheme(value),
              ),
            ),
          ),
          const Divider(),
          ListTile(
            leading: const Icon(Icons.language),
            title: const Text("Langue"),
            onTap: () {
              // Logique pour changer la langue
            },
          ),
        ],
      ),
    );
  }
}
