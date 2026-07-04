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
      body: Obx(() {
        // Optionnel : Afficher un loader central lors du tout premier chargement
        if (controller.isLoading.value && controller.engagements.isEmpty) {
          return const Center(child: CircularProgressIndicator());
        }

        return RefreshIndicator(
          onRefresh: () =>
              controller.fetchEngagements(), // Appelle ta fonction Future
          displacement: 40, // Distance de la flèche par rapport au haut
          color: const Color(0xFF1A4789), // Ton bleu identité
          child: controller.engagements.isEmpty
              ? _buildEmptyState()
              : ListView.builder(
                  padding: const EdgeInsets.all(16),
                  // CRUCIAL : Permet de tirer même si la liste ne remplit pas l'écran
                  physics: const AlwaysScrollableScrollPhysics(),
                  itemCount: controller.engagements.length,
                  itemBuilder: (context, index) {
                    final item = controller.engagements[index];
                    return _buildEngagementCard(item);
                  },
                ),
        );
      }),
    );
  }

  // Widget affiché quand la liste est vide
  Widget _buildEmptyState() {
    return ListView(
      // On utilise un ListView pour que le RefreshIndicator fonctionne
      physics: const AlwaysScrollableScrollPhysics(),
      children: [
        SizedBox(height: Get.height * 0.3),
        const Center(
          child: Column(
            children: [
              Icon(
                Icons.assignment_late_outlined,
                size: 60,
                color: Colors.grey,
              ),
              SizedBox(height: 16),
              Text(
                "Aucun engagement pour le moment",
                style: TextStyle(color: Colors.grey, fontSize: 16),
              ),
              Text("Tirez vers le bas pour actualiser"),
            ],
          ),
        ),
      ],
    );
  }

  Widget _buildEngagementCard(Engagement engagement) {
    return GestureDetector(
      onTap: () {
        Get.toNamed("/engagement-detail", arguments: engagement);
      },
      child: Card(
        elevation: 2,
        margin: const EdgeInsets.only(bottom: 16),
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(18)),
        child: Padding(
          padding: const EdgeInsets.all(16),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              /// HEADER
              Row(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Expanded(
                    child: Text(
                      engagement.title,
                      style: const TextStyle(
                        fontSize: 18,
                        fontWeight: FontWeight.w700,
                      ),
                    ),
                  ),

                  const SizedBox(width: 12),

                  _statusBadge(engagement.status),
                ],
              ),

              const SizedBox(height: 12),

              /// DESCRIPTION
              Text(
                engagement.description,
                maxLines: 3,
                overflow: TextOverflow.ellipsis,
                style: TextStyle(color: Colors.grey[700], height: 1.5),
              ),

              const SizedBox(height: 16),

              /// PROGRESSION
              Row(
                children: [
                  Expanded(
                    child: ClipRRect(
                      borderRadius: BorderRadius.circular(10),
                      child: LinearProgressIndicator(
                        value: engagement.progress,
                        minHeight: 8,
                        backgroundColor: Colors.grey[200],
                        color: const Color(0xFF1A4789),
                      ),
                    ),
                  ),

                  const SizedBox(width: 10),

                  Text(
                    "${(engagement.progress * 100).toInt()}%",
                    style: const TextStyle(fontWeight: FontWeight.bold),
                  ),
                ],
              ),

              const SizedBox(height: 18),

              /// INFOS
              Wrap(
                spacing: 10,
                runSpacing: 10,
                children: [
                  _infoChip(
                    Icons.person_outline,
                    engagement.authorEmail ?? "Inconnu",
                  ),

                  _infoChip(
                    Icons.calendar_today_outlined,
                    "${engagement.createdAt.day}/${engagement.createdAt.month}/${engagement.createdAt.year}",
                  ),

                  if (engagement.txHash != null)
                    _infoChip(
                      Icons.token_outlined,
                      "${engagement.txHash!.substring(0, 10)}...",
                    ),
                ],
              ),

              const SizedBox(height: 18),

              /// ACTION
              Align(
                alignment: Alignment.centerRight,
                child: TextButton.icon(
                  onPressed: () {
                    Get.toNamed("/engagement-detail", arguments: engagement);
                  },
                  icon: const Icon(Icons.visibility_outlined),
                  label: const Text("Voir les détails"),
                ),
              ),
            ],
          ),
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

  Widget _infoChip(IconData icon, String text) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 8),
      decoration: BoxDecoration(
        color: Colors.grey.shade100,
        borderRadius: BorderRadius.circular(12),
      ),
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          Icon(icon, size: 16, color: Colors.grey[700]),

          const SizedBox(width: 6),

          Text(text, style: TextStyle(fontSize: 12, color: Colors.grey[800])),
        ],
      ),
    );
  }
}
