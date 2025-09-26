class Employe {
  final String id;
  final String nom;
  final String prenom;
  final String service;
  final String email;

  Employe({
    required this.id,
    required this.nom,
    required this.prenom,
    required this.service,
    required this.email,
  });

  factory Employe.fromMap(Map<String, dynamic> data) => Employe(
    id: data['id'],
    nom: data['nom'],
    prenom: data['prenom'],
    service: data['service'],
    email: data['email'],
  );

  Map<String, dynamic> toMap() => {
    'id': id,
    'nom': nom,
    'prenom': prenom,
    'service': service,
    'email': email,
  };
} 