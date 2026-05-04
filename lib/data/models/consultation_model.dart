enum ConsultationStatus { OUVERTE, FERMEE, ARCHIVEE }

class Consultation {
  final String id;
  final String title;
  final String? imageUrl;
  final int voteCount;
  final String description;
  final ConsultationStatus status;
  final DateTime createdAt;

  Consultation({
    required this.id,
    required this.title,
    this.imageUrl,
    this.voteCount = 0,
    required this.description,
    this.status = ConsultationStatus.OUVERTE,
    required this.createdAt,
  });
}