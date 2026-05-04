import 'package:civic_voice/data/models/consultation_model.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';

class ConsultationCard extends StatelessWidget {
  final Consultation consultation;

  const ConsultationCard({super.key, required this.consultation});

  @override
  Widget build(BuildContext context) {
    // On vérifie si la consultation est fermée pour griser le bouton
    bool isClosed = consultation.status == ConsultationStatus.FERMEE;

    return Card(
      margin: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
      elevation: 2,
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
      child: Padding(
        padding: const EdgeInsets.all(12),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // TITRE
            Text(
              consultation.title,
              style: const TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
            ),
            const SizedBox(height: 8),

            // DESCRIPTION ET IMAGE
            Row(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Expanded(
                  child: Text(
                    consultation.description,
                    maxLines: 4,
                    overflow: TextOverflow.ellipsis,
                    style: TextStyle(color: Colors.grey[700], fontSize: 14),
                  ),
                ),
                if (consultation.imageUrl != null) ...[
                  const SizedBox(width: 12),
                  ClipRRect(
                    borderRadius: BorderRadius.circular(8),
                    child: Image.asset(
                      consultation.imageUrl!,
                      width: 90,
                      height: 90,
                      fit: BoxFit.cover,
                      // Gestion d'erreur si l'URL de l'image est morte
                      errorBuilder: (context, error, stackTrace) => Container(
                        width: 90,
                        height: 90,
                        color: Colors.grey[200],
                        child: const Icon(Icons.image_not_supported),
                      ),
                    ),
                  ),
                ],
              ],
            ),
            const SizedBox(height: 16),

            // FOOTER : INFOS VOTES + BOUTON
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      isClosed ? "Consultation terminée" : "Statut: En cours",
                      style: TextStyle(
                        color: isClosed ? Colors.grey : Colors.green,
                        fontSize: 12,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                    const SizedBox(height: 4),
                    Text(
                      "${consultation.voteCount} citoyens ont voté",
                      style: const TextStyle(
                        fontWeight: FontWeight.w600,
                        fontSize: 13,
                      ),
                    ),
                  ],
                ),
                ElevatedButton(
                  style: ElevatedButton.styleFrom(
                    backgroundColor: isClosed
                        ? Colors.grey
                        : const Color(0xFF1A4789),
                    foregroundColor: Colors.white,
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(8),
                    ),
                  ),
                  onPressed: isClosed
                      ? null
                      : () {
                          Get.toNamed('/vote', arguments: consultation);
                        },
                  child: Text(isClosed ? "Clôturé" : "Voter"),
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }
}
