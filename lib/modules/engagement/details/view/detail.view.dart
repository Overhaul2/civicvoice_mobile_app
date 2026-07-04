
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:civic_voice/data/models/eng_model.dart';

class EngagementDetailView extends StatelessWidget {
  const EngagementDetailView({super.key});

  @override
  Widget build(BuildContext context) {
    final Engagement engagement = Get.arguments;

    return Scaffold(
      appBar: AppBar(
        title: const Text("Détails Engagement"),
      ),

      body: SingleChildScrollView(
        padding: const EdgeInsets.all(20),

        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [

            Text(
              engagement.title,
              style: const TextStyle(
                fontSize: 24,
                fontWeight: FontWeight.bold,
              ),
            ),

            const SizedBox(height: 16),

            Row(
              children: [
                Icon(Icons.person_outline, size: 18),
                const SizedBox(width: 8),
                Text(engagement.authorEmail ?? "Inconnu"),
              ],
            ),

            const SizedBox(height: 10),

            Row(
              children: [
                Icon(Icons.calendar_today_outlined, size: 18),
                const SizedBox(width: 8),
                Text(
                  "${engagement.createdAt.day}/${engagement.createdAt.month}/${engagement.createdAt.year}",
                ),
              ],
            ),

            const SizedBox(height: 20),

            const Text(
              "Description",
              style: TextStyle(
                fontSize: 18,
                fontWeight: FontWeight.w600,
              ),
            ),

            const SizedBox(height: 10),

            Text(
              engagement.description,
              style: const TextStyle(
                height: 1.6,
                fontSize: 15,
              ),
            ),

            const SizedBox(height: 30),

            const Text(
              "Progression",
              style: TextStyle(
                fontSize: 18,
                fontWeight: FontWeight.w600,
              ),
            ),

            const SizedBox(height: 12),

            LinearProgressIndicator(
              value: engagement.progress,
              minHeight: 10,
            ),

            const SizedBox(height: 10),

            Text(
              "${(engagement.progress * 100).toInt()}%",
            ),

            const SizedBox(height: 30),

            // _detailTile(
            //   "Consultation ID",
            //   engagement.consultationId ?? "-",
            // ),

            _detailTile(
              "Hash Engagement",
              engagement.hashEngagement ?? "-",
            ),

            _detailTile(
              "Transaction Hash",
              engagement.txHash ?? "-",
            ),

            _detailTile(
              "Metadata URI",
              engagement.metadataURI ?? "-",
            ),
          ],
        ),
      ),
    );
  }

  Widget _detailTile(String title, String value) {
    return Container(
      margin: const EdgeInsets.only(bottom: 16),
      padding: const EdgeInsets.all(14),
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(14),
        color: Colors.grey.shade100,
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [

          Text(
            title,
            style: const TextStyle(
              fontWeight: FontWeight.bold,
            ),
          ),

          const SizedBox(height: 8),

          SelectableText(value),
        ],
      ),
    );
  }
}