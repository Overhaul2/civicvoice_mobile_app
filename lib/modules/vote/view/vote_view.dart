import 'package:civic_voice/core/utils/vote_resultat.dart';
import 'package:civic_voice/data/models/consultation_model.dart';
import 'package:civic_voice/modules/vote/controller/vote_controller.dart';
import 'package:get/get.dart';
import 'package:flutter/material.dart';

class VoteView extends GetWidget<VoteController> {
  const VoteView({super.key});
  @override
  Widget build(BuildContext context) {
    final Consultation consultation = Get.arguments;
    return Scaffold(
      appBar: AppBar(title: const Text("Voter")),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // Rappel du titre et image
            if (consultation.imageUrl != null)
              ClipRRect(
                borderRadius: BorderRadius.circular(12),
                child: Image.asset(
                  consultation.imageUrl!,
                  width: double.infinity,
                  height: 200,
                  fit: BoxFit.cover,
                ),
              ),
            const SizedBox(height: 20),
            Text(
              consultation.title,
              style: const TextStyle(fontSize: 22, fontWeight: FontWeight.bold),
            ),
            const SizedBox(height: 10),
            Text(
              consultation.description,
              style: TextStyle(color: Colors.grey[800], fontSize: 16),
            ),
            const Padding(
              padding: EdgeInsets.symmetric(vertical: 20),
              child: Divider(),
            ),

            const SizedBox(height: 20),
            const Center(
              child: Text(
                "Résultats actuels",
                style: TextStyle(
                  fontSize: 16,
                  fontWeight: FontWeight.bold,
                  color: Colors.blueGrey,
                ),
              ),
            ),
            VoteResultChart(),
            const Padding(
              padding: EdgeInsets.symmetric(horizontal: 40),
              child: Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  _buildLegend(Colors.green, "Pour"),
                  _buildLegend(Colors.red, "Contre"),
                  _buildLegend(Colors.grey, "Neutre"),
                ],
              ),
            ),

            const Divider(height: 40),

            const Text(
              "Faites votre choix :",
              style: TextStyle(fontSize: 18, fontWeight: FontWeight.w600),
            ),
            const SizedBox(height: 10),
            // Simulation des options (en attendant le backend)
            ...["OUI, je soutiens", "NON, je m'oppose", "Neutre"]
                .map(
                  (option) => Obx(
                    () => RadioListTile<String>(
                      title: Text(option),
                      value: option, // Plus tard, utiliser option.id du backend
                      groupValue: controller.selectedOptionId.value,
                      onChanged: (val) => controller.selectOption(val!),
                      activeColor: const Color(0xFF1A4789),
                    ),
                  ),
                )
                .toList(),
            const SizedBox(height: 30),
            SizedBox(
              width: double.infinity,
              height: 50,
              child: ElevatedButton(
                style: ElevatedButton.styleFrom(
                  backgroundColor: const Color(0xFF1A4789),
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(10),
                  ),
                ),
                onPressed: () => controller.submitVote(consultation.id),
                child: const Text(
                  "Confirmer mon vote",
                  style: TextStyle(color: Colors.white, fontSize: 18),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class _buildLegend extends StatelessWidget {
  final Color color;
  final String text;
  const _buildLegend(this.color, this.text);

  @override
  Widget build(BuildContext context) {
    return Row(
      children: [
        Container(width: 16, height: 16, color: color),
        const SizedBox(width: 8),
        Text(text),
      ],
    );
  }
}
