import 'package:civic_voice/core/utils/app_color.dart';
import 'package:civic_voice/data/models/consultation_model.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';

class ConsultationCard extends StatelessWidget {
  final Consultation consultation;

  const ConsultationCard({super.key, required this.consultation});

  @override
  Widget build(BuildContext context) {
    bool isClosed = consultation.status == ConsultationStatus.FERMEE;

    return Card(
      margin: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
      elevation: 1.5,
      shadowColor: MyAppColors.TextBlack.withOpacity(0.1),
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
      color: MyAppColors.White,
      child: Padding(
        padding: const EdgeInsets.all(16), // Augmenté pour donner de l'air
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // EN-TÊTE : STATUT BADGE
            Padding(
                padding: const EdgeInsets.symmetric(horizontal: 4, vertical: 8),
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    // Badge Statut
                    Container(
                      padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 6),
                      decoration: BoxDecoration(
                        color: isClosed 
                            ? MyAppColors.Grey.withOpacity(0.15) 
                            : MyAppColors.Secondary.withOpacity(0.15),
                        borderRadius: BorderRadius.circular(20),
                      ),
                      child: Row(
                        children: [
                          Icon(
                            isClosed ? Icons.lock_outline : Icons.wb_twilight_rounded,
                            size: 14,
                            color: isClosed ? MyAppColors.Grey : MyAppColors.Secondary,
                          ),
                          const SizedBox(width: 4),
                          Text(
                            isClosed ? "Terminée" : "En cours",
                            style: TextStyle(
                              color: isClosed ? MyAppColors.Grey : MyAppColors.Secondary,
                              fontSize: 12,
                              fontWeight: FontWeight.bold,
                            ),
                          ),
                        ],
                      ),
                    ),
                    
                    // Date de fin des votes (Haut à droite)
                    Row(
                      children: [
                        const Icon(
                          Icons.calendar_today_rounded, 
                          size: 14, 
                          color: MyAppColors.Accent,
                        ),
                        const SizedBox(width: 6),
                        Text(
                          // Remplacez par votre variable de date formatée (ex: consultation.endDate)
                          "Fin : ${consultation.endAt ?? 'Non définie'}", 
                          style: const TextStyle(
                            fontSize: 12,
                            fontWeight: FontWeight.w600,
                            color: MyAppColors.TextBlack,
                          ),
                        ),
                      ],
                    ),
                  ],
                ),
              ),

            
            const SizedBox(height: 10),

            // TITRE
            Text(
              consultation.title,
              style: const TextStyle(
                fontSize: 18, 
                fontWeight: FontWeight.bold,
                color: MyAppColors.TextBlack,
                letterSpacing: -0.3,
              ),
            ),
            const SizedBox(height: 8),

            // DESCRIPTION ET IMAGE
            Row(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Expanded(
                  child: Text(
                    consultation.description,
                    maxLines: 3, // 3 lignes suffisent pour un aperçu fluide
                    overflow: TextOverflow.ellipsis,
                    style: TextStyle(
                      color: MyAppColors.TextBlack.withOpacity(0.7), 
                      fontSize: 14,
                      height: 1.4,
                    ),
                  ),
                ),
                if (consultation.imageUrl != null) ...[
                  const SizedBox(width: 16),
                  ClipRRect(
                    borderRadius: BorderRadius.circular(12),
                    child: Image.network(
                      consultation.imageUrl!,
                      width: 85,
                      height: 85,
                      fit: BoxFit.cover,
                      errorBuilder: (context, error, stackTrace) => Container(
                        width: 85,
                        height: 85,
                        color: MyAppColors.Background,
                        child: const Icon(Icons.image_not_supported, color: MyAppColors.Grey),
                      ),
                    ),
                  ),
                ],
              ],
            ),
            const SizedBox(height: 16),
            
            const Divider(height: 1, color: Color(0xFFEEEEEE)),
            const SizedBox(height: 12),

            // FOOTER : COMPTEUR DE VOTES + BOUTON ACTION
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                // Section Vote avec Icône
                Row(
                  children: [
                    Container(
                      padding: const EdgeInsets.all(8),
                      decoration: BoxDecoration(
                        color: MyAppColors.Primary.withOpacity(0.08),
                        shape: BoxShape.circle,
                      ),
                      child: const Icon(
                        Icons.how_to_vote_rounded, // Icône de vote citoyen très explicite
                        size: 18,
                        color: MyAppColors.Primary,
                      ),
                    ),
                    const SizedBox(width: 8),
                    Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          "${consultation.totalVotes}",
                          style: const TextStyle(
                            fontWeight: FontWeight.bold,
                            fontSize: 15,
                            color: MyAppColors.TextBlack,
                          ),
                        ),
                        Text(
                          "Participants ont voté",
                          style: TextStyle(
                            fontSize: 11,
                            color: MyAppColors.Grey,
                          ),
                        ),
                      ],
                    ),
                  ],
                ),
                
                // Bouton d'action
                ElevatedButton(
                  style: ElevatedButton.styleFrom(
                    backgroundColor: isClosed ? MyAppColors.Grey : MyAppColors.Primary,
                    foregroundColor: MyAppColors.TextWhite,
                    elevation: 0,
                    padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 12),
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(10),
                    ),
                  ),
                  onPressed: isClosed
                      ? null
                      : () {
                          Get.toNamed('/vote', arguments: consultation);
                        },
                  child: Text(
                    isClosed ? "Clôturé" : "Voter",
                    style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 14),
                  ),
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }
}