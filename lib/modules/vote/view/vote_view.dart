import 'package:civic_voice/core/utils/app_color.dart';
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

    WidgetsBinding.instance.addPostFrameCallback((_) {
      controller.checkInitialVoteStatus(consultation.id);
    });

    return Scaffold(
      backgroundColor: MyAppColors.Background,
      appBar: AppBar(
        title: const Text(
          "Vote Citoyen", 
          style: TextStyle(fontWeight: FontWeight.bold, color: MyAppColors.TextWhite),
        ),
        backgroundColor: MyAppColors.Primary,
        elevation: 0,
        leading: IconButton(
          icon: const Icon(Icons.arrow_back_ios_new, color: MyAppColors.TextWhite, size: 20),
          onPressed: () => Get.back(),
        ),
      ),
      body: Obx(() {
        if (controller.isLoading.value && !controller.hasVoted.value) {
          return const Center(
            child: CircularProgressIndicator(valueColor: AlwaysStoppedAnimation<Color>(MyAppColors.Primary)),
          );
        }

        return SingleChildScrollView(
          padding: const EdgeInsets.all(16),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              // BANNIÈRE IMAGE (SI EXISTANTE)
              if (consultation.imageUrl != null) ...[
                ClipRRect(
                  borderRadius: BorderRadius.circular(16),
                  child: Image.network(
                    consultation.imageUrl!,
                    width: double.infinity,
                    height: 180,
                    fit: BoxFit.cover,
                    errorBuilder: (context, error, stackTrace) => Container(
                      width: double.infinity,
                      height: 140,
                      color: MyAppColors.White,
                      child: const Icon(Icons.image_not_supported, color: MyAppColors.Grey),
                    ),
                  ),
                ),
                const SizedBox(height: 16),
              ],

              // EN-TÊTE : TITRE & DESCRIPTION
              Card(
                color: MyAppColors.White,
                elevation: 0,
                shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
                child: Padding(
                  padding: const EdgeInsets.all(16),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        consultation.title,
                        style: const TextStyle(
                          fontSize: 22,
                          fontWeight: FontWeight.bold,
                          color: MyAppColors.TextBlack,
                          letterSpacing: -0.5,
                        ),
                      ),
                      const SizedBox(height: 10),
                      Text(
                        consultation.description,
                        style: TextStyle(
                          color: MyAppColors.TextBlack.withOpacity(0.7), 
                          fontSize: 15,
                          height: 1.5
                        ),
                      ),
                    ],
                  ),
                ),
              ),
              const SizedBox(height: 20),

              // SECTION RÉSULTATS ACTUELS
              Card(
                color: MyAppColors.White,
                elevation: 0,
                shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
                child: Padding(
                  padding: const EdgeInsets.all(16),
                  child: Column(
                    children: [
                      Row(
                        mainAxisAlignment: MainAxisAlignment.center,
                        children: [
                          const Icon(Icons.bar_chart_rounded, color: MyAppColors.Primary, size: 20),
                          const SizedBox(width: 8),
                          Text(
                            "Tendances actuelles",
                            style: TextStyle(
                              fontSize: 15,
                              fontWeight: FontWeight.bold,
                              color: MyAppColors.TextBlack.withOpacity(0.6),
                            ),
                          ),
                        ],
                      ),
                      const SizedBox(height: 16),
                      DynamicVoteResult(options: consultation.options),
                    ],
                  ),
                ),
              ),
              const SizedBox(height: 24),

              // GESTION DYNAMIQUE SELON LE STATUT DU VOTE
              Obx(() {
                if (controller.hasVoted.value) {
                  // BANNIÈRE DE CONFIRMATION (DÉJÀ VOTÉ)
                  return Container(
                    width: double.infinity,
                    padding: const EdgeInsets.all(16),
                    decoration: BoxDecoration(
                      color: MyAppColors.Success.withOpacity(0.08),
                      borderRadius: BorderRadius.circular(12),
                      border: Border.all(color: MyAppColors.Success.withOpacity(0.3), width: 1.5),
                    ),
                    child: Row(
                      children: [
                        Container(
                          padding: const EdgeInsets.all(8),
                          decoration: const BoxDecoration(
                            color: MyAppColors.Success,
                            shape: BoxShape.circle,
                          ),
                          child: const Icon(Icons.check, color: MyAppColors.TextWhite, size: 18),
                        ),
                        const SizedBox(width: 14),
                        const Expanded(
                          child: Text(
                            "Votre vote a été enregistré avec succès sur la blockchain.",
                            style: TextStyle(
                              color: MyAppColors.TextBlack,
                              fontWeight: FontWeight.w600,
                              fontSize: 14,
                            ),
                          ),
                        ),
                      ],
                    ),
                  );
                } else {
                  // FORMULAIRE DE VOTE ACTIF
                  return Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      const Padding(
                        padding: EdgeInsets.only(left: 4, bottom: 12),
                        child: Text(
                          "Exprimez votre choix :",
                          style: TextStyle(
                            fontSize: 16, 
                            fontWeight: FontWeight.bold,
                            color: MyAppColors.TextBlack
                          ),
                        ),
                      ),
                      
                      // Liste des options stylisées
                      Column(
                        children: consultation.options.map((option) {
                          bool isSelected = controller.selectedOptionId.value == option.id;
                          return AnimatedContainer(
                            duration: const Duration(milliseconds: 200),
                            margin: const EdgeInsets.only(bottom: 12),
                            decoration: BoxDecoration(
                              color: MyAppColors.White,
                              borderRadius: BorderRadius.circular(12),
                              border: Border.all(
                                color: isSelected ? MyAppColors.Primary : Colors.transparent,
                                width: 2,
                              ),
                              boxShadow: [
                                BoxShadow(
                                  color: MyAppColors.TextBlack.withOpacity(isSelected ? 0.05 : 0.02),
                                  blurRadius: 6,
                                  offset: const Offset(0, 3),
                                )
                              ]
                            ),
                            child: RadioListTile<String>(
                              title: Text(
                                option.label,
                                style: TextStyle(
                                  fontWeight: isSelected ? FontWeight.bold : FontWeight.w500,
                                  color: MyAppColors.TextBlack,
                                ),
                              ),
                              value: option.id,
                              groupValue: controller.selectedOptionId.value,
                              onChanged: (val) {
                                controller.selectOption(val!);
                              },
                              activeColor: MyAppColors.Primary,
                              controlAffinity: ListTileControlAffinity.trailing, // Met le radio à droite pour un look plus moderne
                            ),
                          );
                        }).toList(),
                      ),
                      
                      const SizedBox(height: 20),
                      
                      // Bouton d'action
                      SizedBox(
                        width: double.infinity,
                        height: 52,
                        child: ElevatedButton(
                          style: ElevatedButton.styleFrom(
                            backgroundColor: MyAppColors.Primary,
                            foregroundColor: MyAppColors.TextWhite,
                            elevation: 0,
                            shape: RoundedRectangleBorder(
                              borderRadius: BorderRadius.circular(12),
                            ),
                          ),
                          onPressed: controller.selectedOptionId.value.isEmpty 
                              ? null // Désactivé tant qu'aucune option n'est cochée
                              : () => controller.submitVote(consultation.id),
                          child: const Row(
                            mainAxisAlignment: MainAxisAlignment.center,
                            children: [
                              Icon(Icons.gavel_rounded, size: 20), // Icône Vote/Justice/Civic
                              SizedBox(width: 10),
                              Text(
                                "Confirmer mon vote",
                                style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold),
                              ),
                            ],
                          ),
                        ),
                      ),
                    ],
                  );
                }
              }),
            ],
          ),
        );
      }),
    );
  }
}