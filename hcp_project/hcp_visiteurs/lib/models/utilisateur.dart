class Utilisateur {
  final String id;
  final String nomUtilisateur;
  final String motDePasse;
  final String role;
  final String email;

  Utilisateur({
    required this.id,
    required this.nomUtilisateur,
    required this.motDePasse,
    required this.role,
    required this.email,
  });

  factory Utilisateur.fromMap(Map<String, dynamic> data) => Utilisateur(
    id: data['id'],
    nomUtilisateur: data['nomUtilisateur'],
    motDePasse: data['motDePasse'],
    role: data['role'],
    email: data['email'],
  );

  Map<String, dynamic> toMap() => {
    'id': id,
    'nomUtilisateur': nomUtilisateur,
    'motDePasse': motDePasse,
    'role': role,
    'email': email,
  };
} 