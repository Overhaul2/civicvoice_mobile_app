class ConsultationOption {
  final String id;
  final String label;
  final String consultationId;
  final int voteCount;

  ConsultationOption({
    required this.id,
    required this.label,
    required this.consultationId,
    required this.voteCount,
  });

  factory ConsultationOption.fromJson(Map<String, dynamic> json) {
    return ConsultationOption(
      id: json['id'] ?? '',
      label: json['label'] ?? '',
      consultationId: json['consultationId'] ?? '',
      voteCount: json['voteCount'] ?? 0,
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'label': label,
      'consultationId': consultationId,
      'voteCount': voteCount,
    };
  }
}