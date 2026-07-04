import 'package:civic_voice/data/models/consultation_option_model.dart';

enum ConsultationStatus { OUVERTE, FERMEE, ARCHIVEE }

class Consultation {
  final String id;
  final String title;
  final String? imageUrl;

  // Peut être supprimé si votre backend ne renvoie pas
  // un voteCount global au niveau consultation
  final int voteCount;

  final String description;
  final ConsultationStatus status;

  final DateTime startAt;
  final DateTime endAt;
  final DateTime createdAt;

  final String? creatorId;
  final String? creatorEmail;

  final List<ConsultationOption> options;

  // TOTAL DES VOTES DE TOUTES LES OPTIONS
  int get totalVotes {
    return options.fold(
      0,
      (sum, option) => sum + option.voteCount,
    );
  }

  Consultation({
    required this.id,
    required this.title,
    this.imageUrl,
    this.voteCount = 0,
    required this.description,
    required this.status,
    required this.startAt,
    required this.endAt,
    required this.createdAt,
    required this.options,
    this.creatorId,
    this.creatorEmail,
  });

  factory Consultation.fromJson(Map<String, dynamic> json) {
    return Consultation(
      id: json['id'].toString(),

      title: json['title'] ?? '',

      imageUrl: json['imageUrl'],

      description: json['description'] ?? '',

      voteCount: json['voteCount'] ?? 0,

      status: _parseStatus(json['status']),

      startAt: json['startAt'] != null
          ? DateTime.parse(json['startAt'])
          : DateTime.now(),

      endAt: json['endAt'] != null
          ? DateTime.parse(json['endAt'])
          : DateTime.now(),

      createdAt: json['createdAt'] != null
          ? DateTime.parse(json['createdAt'])
          : DateTime.now(),

      creatorId: json['creator']?['id'],

      creatorEmail: json['creator']?['email'],

      options: json['options'] != null
          ? (json['options'] as List)
              .map((e) => ConsultationOption.fromJson(e))
              .toList()
          : [],
    );
  }

  static ConsultationStatus _parseStatus(String? status) {
    switch (status) {
      case 'FERMEE':
        return ConsultationStatus.FERMEE;

      case 'ARCHIVEE':
        return ConsultationStatus.ARCHIVEE;

      case 'OUVERTE':
      default:
        return ConsultationStatus.OUVERTE;
    }
  }

  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'title': title,
      'imageUrl': imageUrl,
      'voteCount': voteCount,
      'description': description,
      'status': status.name,
      'startAt': startAt.toIso8601String(),
      'endAt': endAt.toIso8601String(),
      'createdAt': createdAt.toIso8601String(),
      'creator': {
        'id': creatorId,
        'email': creatorEmail,
      },
      'options': options.map((e) => e.toJson()).toList(),
    };
  }
}