
enum EngagementStatus { EN_ATTENTE, EN_COURS, TERMINE }

class Engagement {
  final String id;
  final String title;
  final String description;
  final double progress; // Valeur entre 0.0 et 1.0
  final EngagementStatus status;
  final DateTime updatedAt;

  Engagement({
    required this.id,
    required this.title,
    required this.description,
    required this.progress,
    required this.status,
    required this.updatedAt,
  });
}