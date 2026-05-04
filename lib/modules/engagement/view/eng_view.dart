import 'package:civic_voice/data/models/eng_model.dart';
import 'package:civic_voice/modules/engagement/controller/Eng_controller.dart';
import 'package:get/get.dart';
import 'package:flutter/material.dart';

class EngView extends GetView<EngController> {
  const EngView({super.key});
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text("Suivi des Engagements")),
      body: Obx(
        () => ListView.builder(
          padding: const EdgeInsets.all(16),
          itemCount: controller.engagements.length,
          itemBuilder: (context, index) {
            final item = controller.engagements[index];
            return _buildEngagementCard(item);
          },
        ),
      ),
    );
  }

  Widget _buildEngagementCard(Engagement engagement) {
    return Card(
      margin: const EdgeInsets.only(bottom: 16),
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
      child: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Expanded(
                  child: Text(
                    engagement.title,
                    style: const TextStyle(
                      fontSize: 18,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                ),
                _statusBadge(engagement.status),
              ],
            ),
            const SizedBox(height: 10),
            Text(
              engagement.description,
              style: TextStyle(color: Colors.grey[700]),
            ),
            const SizedBox(height: 20),

            // Barre de progression
            Row(
              children: [
                Expanded(
                  child: LinearProgressIndicator(
                    value: engagement.progress,
                    backgroundColor: Colors.grey[200],
                    color: const Color(0xFF1A4789), // Ton bleu identité
                    minHeight: 8,
                  ),
                ),
                const SizedBox(width: 10),
                Text("${(engagement.progress * 100).toInt()}%"),
              ],
            ),
          ],
        ),
      ),
    );
  }

  Widget _statusBadge(EngagementStatus status) {
    Color color;
    String label;
    switch (status) {
      case EngagementStatus.TERMINE:
        color = Colors.green;
        label = "Terminé";
        break;
      case EngagementStatus.EN_COURS:
        color = Colors.orange;
        label = "En cours";
        break;
      case EngagementStatus.EN_ATTENTE:
        color = Colors.blueGrey;
        label = "En attente";
        break;
    }
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
      decoration: BoxDecoration(
        color: color.withOpacity(0.1),
        borderRadius: BorderRadius.circular(8),
      ),
      child: Text(
        label,
        style: TextStyle(
          color: color,
          fontSize: 12,
          fontWeight: FontWeight.bold,
        ),
      ),
    );
  }
}
