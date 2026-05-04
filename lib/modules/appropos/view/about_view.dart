import 'package:civic_voice/modules/appropos/controller/about_controller.dart';
import 'package:get/get.dart';
import 'package:flutter/material.dart';

class AboutView extends GetView<AboutController> {
  const AboutView({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text("À propos")),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(20),
        child: Column(
          children: [
            // LOGO OU ICONE
            const Center(
              child: Icon(
                Icons.how_to_vote,
                size: 80,
                color: Color(0xFF1A4789),
              ),
            ),
            const SizedBox(height: 16),
            Text(
              controller.appName,
              style: const TextStyle(fontSize: 24, fontWeight: FontWeight.bold),
            ),
            Text(
              "Version ${controller.version}",
              style: const TextStyle(color: Colors.grey),
            ),

            const SizedBox(height: 30),

            // MISSION
            _buildSection(
              "Notre Mission",
              "Civic Voice est une plateforme de consultation citoyenne numérique conçue pour permettre aux Maliens de s’exprimer entre les élections et de suivre les engagements des élus.",
            ),

            const SizedBox(height: 20),

            // VALEURS (Basé sur ton README)
            _buildSection(
              "Nos Valeurs",
              "• Transparence : Résultats immuables via technologie blockchain.\n"
                  "• Intégrité : Un citoyen, un vote.\n"
                  "• Redevabilité : Suivi public des promesses électorales.",
            ),

            const SizedBox(height: 30),

            // BOUTONS DE CONTACT / LIENS
            ListTile(
              leading: const Icon(Icons.language, color: Color(0xFF1A4789)),
              title: const Text("Site Web"),
              trailing: const Icon(Icons.open_in_new, size: 18),
              onTap: () => controller.launchURL("https://civicvoice.ml"),
            ),
            ListTile(
              leading: const Icon(Icons.email, color: Color(0xFF1A4789)),
              title: const Text("Contactez-nous"),
              onTap: () => controller.launchURL("mailto:support@civicvoice.ml"),
            ),

            const Divider(height: 40),

            const Text(
              "© 2026 Civic Voice - Tous droits réservés",
              style: TextStyle(fontSize: 12, color: Colors.grey),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildSection(String title, String content) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          title,
          style: const TextStyle(
            fontSize: 18,
            fontWeight: FontWeight.bold,
            color: Color(0xFF1A4789),
          ),
        ),
        const SizedBox(height: 8),
        Text(
          content,
          style: const TextStyle(fontSize: 15, height: 1.5),
          textAlign: TextAlign.justify,
        ),
      ],
    );
  }
}
