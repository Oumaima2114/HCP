import 'package:flutter/material.dart';
import '../widgets/app_drawer.dart';
import '../data.dart';
import '../models/visiteur.dart';

class DashboardScreen extends StatefulWidget {
  @override
  State<DashboardScreen> createState() => _DashboardScreenState();
}

class _DashboardScreenState extends State<DashboardScreen> {
  // We hold the list of visitors in the state to be able to update it.
  late List<Visiteur> _visiteurs;

  @override
  void initState() {
    super.initState();
    // Initialize the state with a mutable copy of the global data.
    _visiteurs = List<Visiteur>.from(visiteurs);
  }

  void _handleScanResult(String visitorId) {
    setState(() {
      final index = _visiteurs.indexWhere((v) => v.id == visitorId);

      if (index != -1) {
        final visitor = _visiteurs[index];
        String newStatus;
        String message;

        // Logic for check-in and check-out
        if (visitor.statut == 'Accepté' || visitor.statut == 'En attente') {
          newStatus = 'Arrivé';
          message = 'Arrivée de ${visitor.nom} ${visitor.prenom} enregistrée.';
        } else if (visitor.statut == 'Arrivé') {
          newStatus = 'Parti';
          message = 'Départ de ${visitor.nom} ${visitor.prenom} enregistré.';
        } else {
          message = '${visitor.nom} ${visitor.prenom} a déjà quitté les lieux ou a un statut invalide.';
          newStatus = visitor.statut; // Keep current status
        }
        
        // We assume the Visiteur model has a 'copyWith' method to create an updated copy.
        _visiteurs[index] = visitor.copyWith(statut: newStatus);

        // Show a confirmation message
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(
            content: Text(message),
            backgroundColor: Colors.green,
            behavior: SnackBarBehavior.floating,
          ),
        );
      } else {
        // Visitor not found
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(
            content: Text('Visiteur non trouvé (ID: $visitorId)'),
            backgroundColor: Colors.red,
            behavior: SnackBarBehavior.floating,
          ),
        );
      }
    });
  }
  
  @override
  Widget build(BuildContext context) {
    final String role = ModalRoute.of(context)?.settings.arguments as String? ?? 'agent';
    return Scaffold(
      appBar: AppBar(
        backgroundColor: Colors.transparent,
        elevation: 0,
        title: Text(
          'Tableau de bord',
          style: TextStyle(
            color: Colors.white,
            fontWeight: FontWeight.bold,
            shadows: [
              Shadow(
                color: Colors.black.withOpacity(0.3),
                blurRadius: 5,
                offset: Offset(2, 2),
              ),
            ],
          ),
        ),
        iconTheme: IconThemeData(color: Colors.white),
        flexibleSpace: Container(
          decoration: BoxDecoration(
            gradient: LinearGradient(
              begin: Alignment.topLeft,
              end: Alignment.bottomRight,
              colors: [
                Color(0xFFFF8C00),
                Color(0xFF7B174B),
              ],
            ),
          ),
        ),
      ),
      drawer: AppDrawer(role: role, onScanCompleted: _handleScanResult),
      body: Container(
        decoration: BoxDecoration(
          gradient: LinearGradient(
            begin: Alignment.topCenter,
            end: Alignment.bottomCenter,
            colors: [
              Color(0xFFFF8C00).withOpacity(0.1),
              Color(0xFF7B174B).withOpacity(0.1),
            ],
          ),
        ),
        child: SingleChildScrollView(
          child: Padding(
            padding: const EdgeInsets.all(24.0),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                // En-tête avec titre principal
                Container(
                  width: double.infinity,
                  padding: EdgeInsets.all(20),
                  decoration: BoxDecoration(
                    gradient: LinearGradient(
                      begin: Alignment.topLeft,
                      end: Alignment.bottomRight,
                      colors: [
                        Color(0xFFFF8C00).withOpacity(0.9),
                        Color(0xFF7B174B).withOpacity(0.9),
                      ],
                    ),
                    borderRadius: BorderRadius.circular(20),
                    boxShadow: [
                      BoxShadow(
                        color: Colors.black.withOpacity(0.2),
                        blurRadius: 10,
                        offset: Offset(0, 5),
                      ),
                    ],
                  ),
                  child: Column(
                    children: [
                      Icon(
                        Icons.dashboard,
                        size: 48,
                        color: Colors.white,
                      ),
                      SizedBox(height: 8),
                      Text(
                        'Bienvenue sur votre tableau de bord',
                        style: TextStyle(
                          color: Colors.white,
                          fontSize: 20,
                          fontWeight: FontWeight.bold,
                        ),
                        textAlign: TextAlign.center,
                      ),
                    ],
                  ),
                ),
                SizedBox(height: 30),
                
                // Cartes de statistiques
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                  children: [
                    GestureDetector(
                      onTap: () => Navigator.pushNamed(context, '/visiteurs'),
                      child: _StatCard(
                        icon: Icons.people,
                        label: 'Visiteurs du jour',
                        value: _visiteurs.length.toString(),
                        color: Colors.white,
                        bgColor: Color(0xFFFF8C00),
                      ),
                    ),
                    GestureDetector(
                      onTap: () => Navigator.pushNamed(context, '/visites'),
                      child: _StatCard(
                        icon: Icons.event_available,
                        label: 'Visites planifiées',
                        value: visites.where((v) => v.statut == 'En cours').length.toString(),
                        color: Colors.white,
                        bgColor: Color(0xFF7B174B),
                      ),
                    ),
                  ],
                ),
                SizedBox(height: 30),
                
                // Section Statistiques
                _SectionCard(
                  title: '📊 Statistiques détaillées',
                  icon: Icons.analytics,
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      _StatRow(
                        icon: Icons.people_outline,
                        label: 'Visiteurs cette semaine',
                        value: _visiteurs.length.toString(),
                        color: Color(0xFFFF8C00),
                      ),
                      SizedBox(height: 12),
                      _StatRow(
                        icon: Icons.business,
                        label: 'Employés consultés',
                        value: employes.length.toString(),
                        color: Color(0xFF7B174B),
                      ),
                      SizedBox(height: 12),
                      _StatRow(
                        icon: Icons.schedule,
                        label: 'Rendez-vous en attente',
                        value: visites.where((v) => v.statut == 'En attente').length.toString(),
                        color: Colors.orange,
                      ),
                    ],
                  ),
                ),
                
                if (role == 'admin' || role == 'agent') ...[
                  SizedBox(height: 30),
                  _SectionCard(
                    title: '🧑‍💼 Visiteurs récents',
                    icon: Icons.recent_actors,
                    child: Column(
                      children: _visiteurs.take(5).map((v) => _VisiteurCard(
                        nom: v.nom,
                        service: v.email,
                        heure: '09H45',
                        statut: v.statut,
                      )).toList(),
                    ),
                  ),
                ],
                
                if (role == 'admin') ...[
                  SizedBox(height: 30),
                  _SectionCard(
                    title: '⚙️ Gestion du système',
                    icon: Icons.admin_panel_settings,
                    child: Column(
                      children: [
                        _ActionButton(
                          icon: Icons.people,
                          label: 'Gérer les employés',
                          onPressed: () => Navigator.pushNamed(context, '/employes'),
                          color: Color(0xFFFF8C00),
                        ),
                        SizedBox(height: 12),
                        _ActionButton(
                          icon: Icons.person_add,
                          label: 'Gérer les utilisateurs',
                          onPressed: () => Navigator.pushNamed(context, '/utilisateurs'),
                          color: Color(0xFF7B174B),
                        ),
                      ],
                    ),
                  ),
                ],
                
                if (role == 'employe') ...[
                  SizedBox(height: 30),
                  _SectionCard(
                    title: '🔔 Notifications',
                    icon: Icons.notifications,
                    child: Column(
                      children: notifications.map((n) => _NotificationCard(
                        contenu: n.contenu,
                        date: n.dateEnvoi.toString(),
                      )).toList(),
                    ),
                  ),
                ],
              ],
            ),
          ),
        ),
      ),
    );
  }
}

class _StatCard extends StatelessWidget {
  final IconData icon;
  final String label;
  final String value;
  final Color color;
  final Color bgColor;
  
  const _StatCard({
    required this.icon,
    required this.label,
    required this.value,
    required this.color,
    required this.bgColor,
  });
  
  @override
  Widget build(BuildContext context) {
    return Container(
      width: 160,
      height: 140,
      decoration: BoxDecoration(
        gradient: LinearGradient(
          begin: Alignment.topLeft,
          end: Alignment.bottomRight,
          colors: [bgColor, bgColor.withOpacity(0.8)],
        ),
        borderRadius: BorderRadius.circular(20),
        boxShadow: [
          BoxShadow(
            color: bgColor.withOpacity(0.3),
            blurRadius: 10,
            offset: Offset(0, 5),
          ),
        ],
      ),
      child: Material(
        color: Colors.transparent,
        child: InkWell(
          onTap: () {
            // L'effet de clic sera géré par le GestureDetector parent
          },
          borderRadius: BorderRadius.circular(20),
          child: Padding(
            padding: EdgeInsets.all(16),
            child: Column(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                Icon(icon, color: color, size: 32),
                SizedBox(height: 8),
                Text(
                  label,
                  style: TextStyle(
                    color: color,
                    fontWeight: FontWeight.bold,
                    fontSize: 12,
                  ),
                  textAlign: TextAlign.center,
                ),
                SizedBox(height: 4),
                Text(
                  value,
                  style: TextStyle(
                    fontSize: 24,
                    color: color,
                    fontWeight: FontWeight.bold,
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}

class _SectionCard extends StatelessWidget {
  final String title;
  final IconData icon;
  final Widget child;
  
  const _SectionCard({
    required this.title,
    required this.icon,
    required this.child,
  });
  
  @override
  Widget build(BuildContext context) {
    return Container(
      width: double.infinity,
      padding: EdgeInsets.all(20),
      decoration: BoxDecoration(
        color: Colors.white.withOpacity(0.95),
        borderRadius: BorderRadius.circular(20),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withOpacity(0.1),
            blurRadius: 10,
            offset: Offset(0, 5),
          ),
        ],
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              Icon(icon, color: Color(0xFFFF8C00), size: 24),
              SizedBox(width: 8),
              Text(
                title,
                style: TextStyle(
                  color: Color(0xFF7B174B),
                  fontWeight: FontWeight.bold,
                  fontSize: 18,
                ),
              ),
            ],
          ),
          SizedBox(height: 16),
          child,
        ],
      ),
    );
  }
}

class _StatRow extends StatelessWidget {
  final IconData icon;
  final String label;
  final String value;
  final Color color;
  
  const _StatRow({
    required this.icon,
    required this.label,
    required this.value,
    required this.color,
  });
  
  @override
  Widget build(BuildContext context) {
    return Container(
      padding: EdgeInsets.all(12),
      decoration: BoxDecoration(
        color: color.withOpacity(0.1),
        borderRadius: BorderRadius.circular(12),
        border: Border.all(color: color.withOpacity(0.3)),
      ),
      child: Row(
        children: [
          Icon(icon, color: color, size: 20),
          SizedBox(width: 12),
          Expanded(
            child: Text(
              label,
              style: TextStyle(
                color: Color(0xFF7B174B),
                fontWeight: FontWeight.w500,
              ),
            ),
          ),
          Text(
            value,
            style: TextStyle(
              color: color,
              fontWeight: FontWeight.bold,
              fontSize: 16,
            ),
          ),
        ],
      ),
    );
  }
}

class _VisiteurCard extends StatelessWidget {
  final String nom;
  final String service;
  final String heure;
  final String statut;
  
  const _VisiteurCard({
    required this.nom,
    required this.service,
    required this.heure,
    required this.statut,
  });
  
  @override
  Widget build(BuildContext context) {
    return Container(
      margin: EdgeInsets.only(bottom: 8),
      padding: EdgeInsets.all(12),
      decoration: BoxDecoration(
        gradient: LinearGradient(
          begin: Alignment.topLeft,
          end: Alignment.bottomRight,
          colors: [
            Color(0xFFFF8C00).withOpacity(0.1),
            Color(0xFF7B174B).withOpacity(0.1),
          ],
        ),
        borderRadius: BorderRadius.circular(12),
        border: Border.all(color: Color(0xFFFF8C00).withOpacity(0.3)),
      ),
      child: Row(
        children: [
          CircleAvatar(
            backgroundColor: Color(0xFFFF8C00),
            child: Icon(Icons.person, color: Colors.white, size: 20),
          ),
          SizedBox(width: 12),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  nom,
                  style: TextStyle(
                    color: Color(0xFF7B174B),
                    fontWeight: FontWeight.bold,
                  ),
                ),
                Text(
                  service,
                  style: TextStyle(
                    color: Color(0xFF7B174B).withOpacity(0.7),
                    fontSize: 12,
                  ),
                ),
              ],
            ),
          ),
          Column(
            crossAxisAlignment: CrossAxisAlignment.end,
            children: [
              Text(
                heure,
                style: TextStyle(
                  color: Color(0xFF7B174B),
                  fontWeight: FontWeight.w500,
                ),
              ),
              Container(
                padding: EdgeInsets.symmetric(horizontal: 8, vertical: 4),
                decoration: BoxDecoration(
                  color: Colors.green.withOpacity(0.2),
                  borderRadius: BorderRadius.circular(8),
                ),
                child: Text(
                  statut,
                  style: TextStyle(
                    color: Colors.green,
                    fontSize: 10,
                    fontWeight: FontWeight.bold,
                  ),
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }
}

class _ActionButton extends StatelessWidget {
  final IconData icon;
  final String label;
  final VoidCallback onPressed;
  final Color color;
  
  const _ActionButton({
    required this.icon,
    required this.label,
    required this.onPressed,
    required this.color,
  });
  
  @override
  Widget build(BuildContext context) {
    return Container(
      width: double.infinity,
      child: ElevatedButton.icon(
        onPressed: onPressed,
        icon: Icon(icon, color: Colors.white),
        label: Text(
          label,
          style: TextStyle(
            color: Colors.white,
            fontWeight: FontWeight.bold,
          ),
        ),
        style: ElevatedButton.styleFrom(
          backgroundColor: color,
          padding: EdgeInsets.symmetric(vertical: 16),
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(12),
          ),
          elevation: 4,
          shadowColor: color.withOpacity(0.3),
        ),
      ),
    );
  }
}

class _NotificationCard extends StatelessWidget {
  final String contenu;
  final String date;
  
  const _NotificationCard({
    required this.contenu,
    required this.date,
  });
  
  @override
  Widget build(BuildContext context) {
    return Container(
      margin: EdgeInsets.only(bottom: 8),
      padding: EdgeInsets.all(12),
      decoration: BoxDecoration(
        color: Color(0xFFFF8C00).withOpacity(0.1),
        borderRadius: BorderRadius.circular(12),
        border: Border.all(color: Color(0xFFFF8C00).withOpacity(0.3)),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            contenu,
            style: TextStyle(
              color: Color(0xFF7B174B),
              fontWeight: FontWeight.w500,
            ),
          ),
          SizedBox(height: 4),
          Text(
            date,
            style: TextStyle(
              color: Color(0xFF7B174B).withOpacity(0.6),
              fontSize: 12,
            ),
          ),
        ],
      ),
    );
  }
} 