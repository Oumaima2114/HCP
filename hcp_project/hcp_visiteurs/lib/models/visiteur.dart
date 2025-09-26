class Visiteur {
  final String id;
  final String nom;
  final String prenom;
  final String cin;
  final String email;
  final String telephone;
  final String statut;
  final String? motif;

  Visiteur({
    required this.id,
    required this.nom,
    required this.prenom,
    required this.cin,
    required this.email,
    required this.telephone,
    required this.statut,
    this.motif,
  });

  factory Visiteur.fromMap(Map<String, dynamic> data) => Visiteur(
    id: data['id'],
    nom: data['nom'],
    prenom: data['prenom'],
    cin: data['cin'],
    email: data['email'],
    telephone: data['telephone'],
    statut: data['statut'] ?? 'En attente',
    motif: data['motif'],
  );

  Map<String, dynamic> toMap() => {
    'id': id,
    'nom': nom,
    'prenom': prenom,
    'cin': cin,
    'email': email,
    'telephone': telephone,
    'statut': statut,
    if (motif != null) 'motif': motif,
  };

  Visiteur copyWith({
    String? id,
    String? nom,
    String? prenom,
    String? cin,
    String? email,
    String? telephone,
    String? statut,
    String? motif,
  }) {
    return Visiteur(
      id: id ?? this.id,
      nom: nom ?? this.nom,
      prenom: prenom ?? this.prenom,
      cin: cin ?? this.cin,
      email: email ?? this.email,
      telephone: telephone ?? this.telephone,
      statut: statut ?? this.statut,
      motif: motif ?? this.motif,
    );
  }
} 