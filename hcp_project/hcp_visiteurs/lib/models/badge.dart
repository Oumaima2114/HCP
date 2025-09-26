class Badge {
  final String id;
  final String codeBarres;
  final DateTime dateImpression;

  Badge({
    required this.id,
    required this.codeBarres,
    required this.dateImpression,
  });

  factory Badge.fromMap(Map<String, dynamic> data) => Badge(
    id: data['id'],
    codeBarres: data['codeBarres'],
    dateImpression: DateTime.parse(data['dateImpression']),
  );

  Map<String, dynamic> toMap() => {
    'id': id,
    'codeBarres': codeBarres,
    'dateImpression': dateImpression.toIso8601String(),
  };
} 