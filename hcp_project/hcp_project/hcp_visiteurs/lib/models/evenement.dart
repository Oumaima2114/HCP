class Evenement {
  final String id;
  final String titre;
  final String description;
  final DateTime dateEvenement;
  final String lieu;
  final String type;
  final List<String> visiteursIds;

  Evenement({
    required this.id,
    required this.titre,
    required this.description,
    required this.dateEvenement,
    required this.lieu,
    required this.type,
    this.visiteursIds = const [],
  });

  factory Evenement.fromMap(Map<String, dynamic> data) => Evenement(
    id: data['id'],
    titre: data['titre'],
    description: data['description'],
    dateEvenement: DateTime.parse(data['dateEvenement']),
    lieu: data['lieu'] ?? '',
    type: data['type'] ?? 'Séminaire',
    visiteursIds: data['visiteursIds'] != null ? List<String>.from(data['visiteursIds']) : [],
  );

  Map<String, dynamic> toMap() => {
    'id': id,
    'titre': titre,
    'description': description,
    'dateEvenement': dateEvenement.toIso8601String(),
    'lieu': lieu,
    'type': type,
    'visiteursIds': visiteursIds,
  };
} 