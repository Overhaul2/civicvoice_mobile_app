enum EngagementStatus { EN_ATTENTE, EN_COURS, TERMINE }

class Engagement {
  final String id;
  final String title;
  final String description;
  final double progress;
  final EngagementStatus status;

  final String? consultationId;
  final String? hashEngagement;
  final String? txHash;
  final String? metadataURI;

  final String? authorId;
  final String? authorEmail;

  final DateTime createdAt;
  final DateTime updatedAt;

  Engagement({
    required this.id,
    required this.title,
    required this.description,
    required this.progress,
    required this.status,
    required this.createdAt,
    required this.updatedAt,

    this.consultationId,
    this.hashEngagement,
    this.txHash,
    this.metadataURI,

    this.authorId,
    this.authorEmail,
  });

  factory Engagement.fromJson(Map<String, dynamic> json) {
    return Engagement(
      id: json['id']?.toString() ?? '',

      title: json['title'] ?? '',

      description: json['description'] ?? '',

      // Valeur par défaut si absente du backend
      progress: (json['progress'] ?? 0).toDouble(),

      status: _parseStatus(json['status']),

      consultationId: json['consultationId'],

      hashEngagement: json['hashEngagement'],

      txHash: json['txHash'],

      metadataURI: json['metadataURI'],

      // author
      authorId: json['author'] != null
          ? json['author']['id']
          : null,

      authorEmail: json['author'] != null
          ? json['author']['email']
          : null,

      // createdAt
      createdAt: json['createdAt'] != null
          ? DateTime.parse(json['createdAt'])
          : DateTime.now(),

      // updatedAt fallback vers createdAt
      updatedAt: json['updatedAt'] != null
          ? DateTime.parse(json['updatedAt'])
          : json['createdAt'] != null
              ? DateTime.parse(json['createdAt'])
              : DateTime.now(),
    );
  }

  static EngagementStatus _parseStatus(String? status) {
    switch (status) {
      case 'EN_COURS':
        return EngagementStatus.EN_COURS;

      case 'TERMINE':
        return EngagementStatus.TERMINE;

      case 'EN_ATTENTE':
      default:
        return EngagementStatus.EN_ATTENTE;
    }
  }

  Map<String, dynamic> toJson() {
    return {
      'id': id,

      'title': title,

      'description': description,

      'progress': progress,

      'status': status.name,

      'consultationId': consultationId,

      'hashEngagement': hashEngagement,

      'txHash': txHash,

      'metadataURI': metadataURI,

      'author': {
        'id': authorId,
        'email': authorEmail,
      },

      'createdAt': createdAt.toIso8601String(),

      'updatedAt': updatedAt.toIso8601String(),
    };
  }
}