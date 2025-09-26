class Visite {
  final String id;
  final DateTime dateVisite;
  final String heureArrivee;
  final String heureDepart;
  final String statut;
  final String nomVisiteur;
  final String direction;
  final String personneAVisiter;
  final String motif;

  Visite({
    required this.id,
    required this.dateVisite,
    required this.heureArrivee,
    required this.heureDepart,
    required this.statut,
    required this.nomVisiteur,
    required this.direction,
    required this.personneAVisiter,
    required this.motif,
  });

  factory Visite.fromMap(Map<String, dynamic> data) => Visite(
    id: data['id'],
    dateVisite: DateTime.parse(data['dateVisite']),
    heureArrivee: data['heureArrivee'],
    heureDepart: data['heureDepart'],
    statut: data['statut'],
    nomVisiteur: data['nomVisiteur'] ?? '',
    direction: data['direction'] ?? '',
    personneAVisiter: data['personneAVisiter'] ?? '',
    motif: data['motif'] ?? '',
  );

  Map<String, dynamic> toMap() => {
    'id': id,
    'dateVisite': dateVisite.toIso8601String(),
    'heureArrivee': heureArrivee,
    'heureDepart': heureDepart,
    'statut': statut,
    'nomVisiteur': nomVisiteur,
    'direction': direction,
    'personneAVisiter': personneAVisiter,
    'motif': motif,
  };
} 