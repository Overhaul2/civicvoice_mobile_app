import 'package:civic_voice/data/models/consultation_option_model.dart';
import 'package:flutter/material.dart';

class DynamicVoteResult extends StatelessWidget {
  final List<ConsultationOption> options;

  const DynamicVoteResult({
    super.key,
    required this.options,
  });

  @override
  Widget build(BuildContext context) {

    final int totalVotes = options.fold(
      0,
      (sum, item) => sum + item.voteCount,
    );

    if (options.isEmpty) {
      return const Center(
        child: Text("Aucune donnée"),
      );
    }

    return Column(
      children: options.map((option) {

        double percentage = 0;

        if (totalVotes > 0) {
          percentage = option.voteCount / totalVotes;
        }

        return Container(
          margin: const EdgeInsets.only(bottom: 18),

          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [

              /// LABEL + %
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [

                  Expanded(
                    child: Text(
                      option.label,
                      style: const TextStyle(
                        fontWeight: FontWeight.w600,
                      ),
                    ),
                  ),

                  Text(
                    "${(percentage * 100).toStringAsFixed(1)}%",
                    style: const TextStyle(
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                ],
              ),

              const SizedBox(height: 8),

              /// BAR
              ClipRRect(
                borderRadius: BorderRadius.circular(12),

                child: LinearProgressIndicator(
                  value: percentage,
                  minHeight: 14,
                ),
              ),

              const SizedBox(height: 6),

              /// VOTES
              Text(
                "${option.voteCount} votes",
                style: TextStyle(
                  color: Colors.grey[700],
                  fontSize: 12,
                ),
              ),
            ],
          ),
        );

      }).toList(),
    );
  }
}