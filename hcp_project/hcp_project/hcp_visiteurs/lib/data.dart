import 'models/visiteur.dart';
import 'models/employe.dart';
import 'models/visite.dart';
import 'models/utilisateur.dart';
import 'models/notification.dart';
import 'models/evenement.dart';

// Utilisateurs (admin, agent, employé)
List<Utilisateur> utilisateurs = [
  Utilisateur(id: '1', nomUtilisateur: 'admin', motDePasse: 'admin', role: 'admin', email: 'admin@hcp.com'),
  Utilisateur(id: '2', nomUtilisateur: 'agent', motDePasse: 'agent', role: 'agent', email: 'agent@hcp.com'),
  Utilisateur(id: '3', nomUtilisateur: 'employe', motDePasse: 'employe', role: 'employe', email: 'employe@hcp.com'),
];

// Employés
List<Employe> employes = [
  Employe(id: '1', nom: 'Benali', prenom: 'Sara', service: 'RH', email: 'sara@email.com'),
  Employe(id: '2', nom: 'El Amrani', prenom: 'Ali', service: 'IT', email: 'ali@email.com'),
];

// Visiteurs
List<Visiteur> visiteurs = [
  Visiteur(id: '1', nom: 'Dupont', prenom: 'Jean', cin: 'AA123', email: 'jean@email.com', telephone: '0600000000', statut: 'En attente'),
  Visiteur(id: '2', nom: 'Martin', prenom: 'Claire', cin: 'BB456', email: 'claire@email.com', telephone: '0600000001', statut: 'En attente'),
];

// Visites
List<Visite> visites = [
  Visite(
    id: '1', 
    dateVisite: DateTime.now(), 
    heureArrivee: '09:00', 
    heureDepart: '', 
    statut: 'En cours',
    nomVisiteur: 'Jean Dupont',
    direction: 'Direction IT',
    personneAVisiter: 'Ali El Amrani',
    motif: 'Réunion projet informatique',
  ),
  Visite(
    id: '2', 
    dateVisite: DateTime.now(), 
    heureArrivee: '10:00', 
    heureDepart: '11:00', 
    statut: 'Terminé',
    nomVisiteur: 'Claire Martin',
    direction: 'Direction RH',
    personneAVisiter: 'Sara Benali',
    motif: 'Entretien recrutement',
  ),
];

// Notifications
List<NotificationModel> notifications = [
  NotificationModel(id: '1', contenu: 'Un visiteur est arrivé', dateEnvoi: DateTime.now()),
];

// Événements
List<Evenement> evenements = [
  Evenement(
    id: '1', 
    titre: 'Séminaire annuel HCP', 
    description: 'Séminaire annuel sur les nouvelles technologies et innovations dans le secteur bancaire',
    dateEvenement: DateTime.now().add(Duration(days: 5)),
    lieu: 'Salle de conférence principale',
    type: 'Séminaire',
  ),
  Evenement(
    id: '2', 
    titre: 'Formation sécurité', 
    description: 'Formation sur les nouvelles procédures de sécurité et les bonnes pratiques',
    dateEvenement: DateTime.now().add(Duration(days: 10)),
    lieu: 'Salle de formation',
    type: 'Formation',
  ),
]; 