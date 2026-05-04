import 'package:civic_voice/modules/profile/controller/profile_controller.dart';
import 'package:get/get.dart';
import 'package:flutter/material.dart';

class ProfileVie extends GetView<ProfileController> {
  const ProfileVie({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text("Mon Profil"),
        actions: [
          IconButton(
            icon: const Icon(Icons.logout),
            onPressed: () => controller.logout(),
          ),
        ],
      ),
      body: SingleChildScrollView(
        child: Column(
          children: [
            const SizedBox(height: 20),
            // Avatar et Infos de base
            const CircleAvatar(
              radius: 50,
              backgroundColor: Color(0xFF1A4789),
              child: Icon(Icons.person, size: 50, color: Colors.white),
            ),
            const SizedBox(height: 10),
            Obx(
              () => Text(
                controller.userName.value,
                style: const TextStyle(
                  fontSize: 22,
                  fontWeight: FontWeight.bold,
                ),
              ),
            ),
            Obx(
              () => Text(
                controller.userRole.value,
                style: const TextStyle(color: Colors.grey),
              ),
            ),

            const SizedBox(height: 30),

            // Liste des options
            _buildProfileTile(
              icon: Icons.email,
              title: "Email",
              subtitle: controller.userEmail.value,
              onTap: () {},
            ),
            _buildProfileTile(
              icon: Icons.history,
              title: "Mes votes récents",
              subtitle: "Consulter l'historique de vos participations",
              onTap: () => Get.toNamed("/history"),
            ),
            _buildProfileTile(
              icon: Icons.security,
              title: "Sécurité & Confidentialité",
              subtitle: "Gérer votre mot de passe et vos données",
              onTap: () {},
            ),
            _buildProfileTile(
              icon: Icons.settings,
              title: "Paramètres de l'application",
              subtitle: "Thème, notifications et langue",
              onTap: () => Get.toNamed("/settings"),
            ),

            const Divider(height: 40),

            // Zone de danger
            ListTile(
              leading: const Icon(Icons.delete_forever, color: Colors.red),
              title: const Text(
                "Supprimer mon compte",
                style: TextStyle(color: Colors.red),
              ),
              onTap: () {
                // Ajouter un dialogue de confirmation ici
              },
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildProfileTile({
    required IconData icon,
    required String title,
    required String subtitle,
    required VoidCallback onTap,
  }) {
    return ListTile(
      leading: Container(
        padding: const EdgeInsets.all(8),
        decoration: BoxDecoration(
          color: const Color(0xFF1A4789).withOpacity(0.1),
          borderRadius: BorderRadius.circular(8),
        ),
        child: Icon(icon, color: const Color(0xFF1A4789)),
      ),
      title: Text(title, style: const TextStyle(fontWeight: FontWeight.w600)),
      subtitle: Text(subtitle),
      trailing: const Icon(Icons.chevron_right, size: 18),
      onTap: onTap,
    );
  }
}
