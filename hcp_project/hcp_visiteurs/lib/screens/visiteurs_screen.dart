import 'package:flutter/material.dart';
import '../models/visiteur.dart';
import '../widgets/app_drawer.dart';
import '../widgets/visiteur_tile.dart';
import '../data.dart';

class VisiteursScreen extends StatefulWidget {
  final String role;
  const VisiteursScreen({Key? key, this.role = 'agent'}) : super(key: key);
  @override
  State<VisiteursScreen> createState() => _VisiteursScreenState();
}

class _VisiteursScreenState extends State<VisiteursScreen> {
  void _ajouterVisiteur() async {
    final Visiteur? nv = await showDialog(
      context: context,
      builder: (context) => _VisiteurDialog(),
    );
    if (nv != null) {
      setState(() {
        visiteurs.add(nv);
      });
    }
  }

  void _modifierVisiteur(Visiteur v) async {
    final Visiteur? modif = await showDialog(
      context: context,
      builder: (context) => _VisiteurDialog(visiteur: v),
    );
    if (modif != null) {
      setState(() {
        final idx = visiteurs.indexWhere((vv) => vv.id == v.id);
        if (idx != -1) visiteurs[idx] = modif;
      });
    }
  }

  void _supprimerVisiteur(Visiteur v) async {
    // Afficher une boîte de dialogue de confirmation
    final confirmer = await showDialog<bool>(
      context: context,
      builder: (context) => AlertDialog(
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(20),
        ),
        title: Row(
          children: [
            Icon(Icons.warning, color: Colors.orange, size: 28),
            SizedBox(width: 8),
            Text('Confirmer la suppression'),
          ],
        ),
        content: Text(
          'Êtes-vous sûr de vouloir supprimer le visiteur "${v.nom} ${v.prenom}" ?\n\nCette action est irréversible.',
          style: TextStyle(fontSize: 16),
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(context, false),
            child: Text(
              'Annuler',
              style: TextStyle(color: Colors.grey[600]),
            ),
          ),
          ElevatedButton(
            onPressed: () => Navigator.pop(context, true),
            style: ElevatedButton.styleFrom(
              backgroundColor: Colors.red,
              foregroundColor: Colors.white,
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(10),
              ),
            ),
            child: Text('Supprimer'),
          ),
        ],
      ),
    );

    if (confirmer == true) {
      setState(() {
        visiteurs.removeWhere((vv) => vv.id == v.id);
      });
      
      // Afficher un message de succès
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          content: Row(
            children: [
              Icon(Icons.check_circle, color: Colors.white),
              SizedBox(width: 8),
              Text('Visiteur supprimé avec succès'),
            ],
          ),
          backgroundColor: Colors.green.withOpacity(0.8),
          behavior: SnackBarBehavior.floating,
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(10),
          ),
          duration: Duration(seconds: 3),
        ),
      );
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        backgroundColor: Colors.transparent,
        elevation: 0,
        title: Text(
          'Gestion des Visiteurs',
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
      drawer: AppDrawer(),
      backgroundColor: Color(0xFFF5F5F5),
      floatingActionButton: (widget.role == 'admin' || widget.role == 'agent')
          ? Container(
              decoration: BoxDecoration(
                gradient: LinearGradient(
                  begin: Alignment.topLeft,
                  end: Alignment.bottomRight,
                  colors: [
                    Color(0xFFFF8C00),
                    Color(0xFF7B174B),
                  ],
                ),
                borderRadius: BorderRadius.circular(30),
                boxShadow: [
                  BoxShadow(
                    color: Color(0xFFFF8C00).withOpacity(0.3),
                    blurRadius: 10,
                    offset: Offset(0, 5),
                  ),
                ],
              ),
              child: FloatingActionButton(
                onPressed: _ajouterVisiteur,
                backgroundColor: Colors.transparent,
                elevation: 0,
                child: Icon(Icons.add, color: Colors.white, size: 28),
              ),
            )
          : null,
      body: Column(
        children: [
          // En-tête avec statistiques
          Container(
            width: double.infinity,
            padding: EdgeInsets.all(20),
            decoration: BoxDecoration(
              gradient: LinearGradient(
                begin: Alignment.topLeft,
                end: Alignment.bottomRight,
                colors: [
                  Color(0xFFFF8C00).withOpacity(0.1),
                  Color(0xFF7B174B).withOpacity(0.1),
                ],
              ),
            ),
            child: Column(
              children: [
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                  children: [
                    _StatCard(
                      icon: Icons.people,
                      label: 'Total Visiteurs',
                      value: visiteurs.length.toString(),
                      color: Color(0xFFFF8C00),
                    ),
                    _StatCard(
                      icon: Icons.person_add,
                      label: 'Nouveaux',
                      value: (visiteurs.length * 0.3).round().toString(),
                      color: Color(0xFF7B174B),
                    ),
                  ],
                ),
              ],
            ),
          ),
          
          // Liste des visiteurs
          Expanded(
            child: visiteurs.isEmpty
                ? _EmptyState()
                : ListView.builder(
                    padding: EdgeInsets.symmetric(vertical: 8),
                    itemCount: visiteurs.length,
                    itemBuilder: (context, index) {
                      final v = visiteurs[index];
                      return Dismissible(
                        key: Key(v.id),
                        background: Container(
                          margin: EdgeInsets.symmetric(horizontal: 16, vertical: 8),
                          decoration: BoxDecoration(
                            color: Colors.red.withOpacity(0.1),
                            borderRadius: BorderRadius.circular(20),
                            border: Border.all(color: Colors.red.withOpacity(0.3)),
                          ),
                          child: Center(
                            child: Row(
                              mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                              children: [
                                Icon(Icons.delete, color: Colors.red, size: 30),
                                Text(
                                  'Glissez pour supprimer',
                                  style: TextStyle(color: Colors.red, fontWeight: FontWeight.bold),
                                ),
                              ],
                            ),
                          ),
                        ),
                        confirmDismiss: (d) async {
                          // Afficher la confirmation et retourner le résultat
                          final confirmer = await showDialog<bool>(
                            context: context,
                            builder: (context) => AlertDialog(
                              shape: RoundedRectangleBorder(
                                borderRadius: BorderRadius.circular(20),
                              ),
                              title: Row(
                                children: [
                                  Icon(Icons.warning, color: Colors.orange, size: 28),
                                  SizedBox(width: 8),
                                  Text('Confirmer la suppression'),
                                ],
                              ),
                              content: Text(
                                'Êtes-vous sûr de vouloir supprimer le visiteur "${v.nom} ${v.prenom}" ?\n\nCette action est irréversible.',
                                style: TextStyle(fontSize: 16),
                              ),
                              actions: [
                                TextButton(
                                  onPressed: () => Navigator.pop(context, false),
                                  child: Text(
                                    'Annuler',
                                    style: TextStyle(color: Colors.grey[600]),
                                  ),
                                ),
                                ElevatedButton(
                                  onPressed: () => Navigator.pop(context, true),
                                  style: ElevatedButton.styleFrom(
                                    backgroundColor: Colors.red,
                                    foregroundColor: Colors.white,
                                    shape: RoundedRectangleBorder(
                                      borderRadius: BorderRadius.circular(10),
                                    ),
                                  ),
                                  child: Text('Supprimer'),
                                ),
                              ],
                            ),
                          );
                          
                          if (confirmer == true) {
                            // Afficher un message de succès
                            ScaffoldMessenger.of(context).showSnackBar(
                              SnackBar(
                                content: Row(
                                  children: [
                                    Icon(Icons.check_circle, color: Colors.white),
                                    SizedBox(width: 8),
                                    Text('Visiteur supprimé avec succès'),
                                  ],
                                ),
                                backgroundColor: Colors.green.withOpacity(0.8),
                                behavior: SnackBarBehavior.floating,
                                shape: RoundedRectangleBorder(
                                  borderRadius: BorderRadius.circular(10),
                                ),
                                duration: Duration(seconds: 3),
                              ),
                            );
                          }
                          
                          return confirmer;
                        },
                        onDismissed: (d) {
                          setState(() {
                            visiteurs.removeWhere((vv) => vv.id == v.id);
                          });
                        },
                        child: GestureDetector(
                          onTap: () => _modifierVisiteur(v),
                          child: VisiteurTile(
                            visiteur: v,
                            onDelete: () => _supprimerVisiteur(v),
                          ),
                        ),
                      );
                    },
                  ),
          ),
        ],
      ),
    );
  }
}

class _StatCard extends StatelessWidget {
  final IconData icon;
  final String label;
  final String value;
  final Color color;

  const _StatCard({
    required this.icon,
    required this.label,
    required this.value,
    required this.color,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: Colors.white.withOpacity(0.9),
        borderRadius: BorderRadius.circular(16),
        boxShadow: [
          BoxShadow(
            color: color.withOpacity(0.2),
            blurRadius: 8,
            offset: Offset(0, 3),
          ),
        ],
      ),
      child: Column(
        children: [
          Icon(icon, color: color, size: 32),
          SizedBox(height: 8),
          Text(
            value,
            style: TextStyle(
              color: color,
              fontSize: 24,
              fontWeight: FontWeight.bold,
            ),
          ),
          Text(
            label,
            style: TextStyle(
              color: Color(0xFF7B174B),
              fontSize: 12,
              fontWeight: FontWeight.w500,
            ),
            textAlign: TextAlign.center,
          ),
        ],
      ),
    );
  }
}

class _EmptyState extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return Center(
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Container(
            padding: EdgeInsets.all(20),
            decoration: BoxDecoration(
              gradient: LinearGradient(
                begin: Alignment.topLeft,
                end: Alignment.bottomRight,
                colors: [
                  Color(0xFFFF8C00).withOpacity(0.1),
                  Color(0xFF7B174B).withOpacity(0.1),
                ],
              ),
              borderRadius: BorderRadius.circular(50),
            ),
            child: Icon(
              Icons.people_outline,
              size: 80,
              color: Color(0xFF7B174B).withOpacity(0.5),
            ),
          ),
          SizedBox(height: 20),
          Text(
            'Aucun visiteur enregistré',
            style: TextStyle(
              color: Color(0xFF7B174B),
              fontSize: 18,
              fontWeight: FontWeight.bold,
            ),
          ),
          SizedBox(height: 8),
          Text(
            'Ajoutez votre premier visiteur',
            style: TextStyle(
              color: Color(0xFF7B174B).withOpacity(0.7),
              fontSize: 14,
            ),
          ),
        ],
      ),
    );
  }
}

class _VisiteurDialog extends StatefulWidget {
  final Visiteur? visiteur;
  const _VisiteurDialog({this.visiteur});
  @override
  State<_VisiteurDialog> createState() => _VisiteurDialogState();
}

class _VisiteurDialogState extends State<_VisiteurDialog> {
  late TextEditingController nom;
  late TextEditingController prenom;
  late TextEditingController cin;
  late TextEditingController email;
  late TextEditingController telephone;
  late TextEditingController motif;

  @override
  void initState() {
    super.initState();
    nom = TextEditingController(text: widget.visiteur?.nom ?? '');
    prenom = TextEditingController(text: widget.visiteur?.prenom ?? '');
    cin = TextEditingController(text: widget.visiteur?.cin ?? '');
    email = TextEditingController(text: widget.visiteur?.email ?? '');
    telephone = TextEditingController(text: widget.visiteur?.telephone ?? '');
    motif = TextEditingController(text: widget.visiteur?.motif ?? '');
  }

  @override
  Widget build(BuildContext context) {
    return Dialog(
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(20),
      ),
      child: Container(
        padding: EdgeInsets.all(24),
        decoration: BoxDecoration(
          gradient: LinearGradient(
            begin: Alignment.topCenter,
            end: Alignment.bottomCenter,
            colors: [
              Color(0xFFFF8C00).withOpacity(0.95),
              Color(0xFF7B174B).withOpacity(0.95),
            ],
          ),
          borderRadius: BorderRadius.circular(20),
        ),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            Text(
              widget.visiteur == null ? 'Ajouter un visiteur' : 'Modifier visiteur',
              style: TextStyle(
                color: Colors.white,
                fontSize: 20,
                fontWeight: FontWeight.bold,
              ),
              textAlign: TextAlign.center,
            ),
            SizedBox(height: 24),
            Flexible(
              child: SingleChildScrollView(
                child: Column(
                  children: [
                    _StyledTextField(
                      controller: nom,
                      label: 'Nom',
                      icon: Icons.person_outline,
                    ),
                    SizedBox(height: 16),
                    _StyledTextField(
                      controller: prenom,
                      label: 'Prénom',
                      icon: Icons.person_outline,
                    ),
                    SizedBox(height: 16),
                    _StyledTextField(
                      controller: cin,
                      label: 'CIN',
                      icon: Icons.badge_outlined,
                    ),
                    SizedBox(height: 16),
                    _StyledTextField(
                      controller: email,
                      label: 'Email',
                      icon: Icons.email_outlined,
                    ),
                    SizedBox(height: 16),
                    _StyledTextField(
                      controller: telephone,
                      label: 'Téléphone',
                      icon: Icons.phone_outlined,
                    ),
                    SizedBox(height: 16),
                    _StyledTextField(
                      controller: motif,
                      label: 'Motif (facultatif)',
                      icon: Icons.description_outlined,
                    ),
                  ],
                ),
              ),
            ),
            SizedBox(height: 24),
            Row(
              mainAxisAlignment: MainAxisAlignment.end,
              children: [
                TextButton(
                  onPressed: () => Navigator.pop(context),
                  child: Text(
                    'Annuler',
                    style: TextStyle(color: Colors.white70),
                  ),
                ),
                SizedBox(width: 8),
                ElevatedButton(
                  onPressed: () {
                    if (nom.text.isEmpty || prenom.text.isEmpty || cin.text.isEmpty) {
                      ScaffoldMessenger.of(context).showSnackBar(
                        SnackBar(
                          content: Text('Veuillez remplir tous les champs obligatoires'),
                          backgroundColor: Colors.red.withOpacity(0.8),
                          behavior: SnackBarBehavior.floating,
                          shape: RoundedRectangleBorder(
                            borderRadius: BorderRadius.circular(10),
                          ),
                        ),
                      );
                      return;
                    }
                    final v = Visiteur(
                      id: widget.visiteur?.id ?? DateTime.now().millisecondsSinceEpoch.toString(),
                      nom: nom.text,
                      prenom: prenom.text,
                      cin: cin.text,
                      email: email.text,
                      telephone: telephone.text,
                      statut: widget.visiteur?.statut ?? 'En attente',
                      motif: motif.text.isNotEmpty ? motif.text : null,
                    );
                    Navigator.pop(context, v);
                  },
                  style: ElevatedButton.styleFrom(
                    backgroundColor: Colors.white,
                    foregroundColor: Color(0xFFFF8C00),
                    padding: EdgeInsets.symmetric(horizontal: 24, vertical: 12),
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(12),
                    ),
                    elevation: 4,
                    shadowColor: Colors.black.withOpacity(0.3),
                  ),
                  child: Text(
                    'Valider',
                    style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold),
                  ),
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }
}

class _StyledTextField extends StatelessWidget {
  final TextEditingController controller;
  final String label;
  final IconData icon;

  const _StyledTextField({
    required this.controller,
    required this.label,
    required this.icon,
  });

  @override
  Widget build(BuildContext context) {
    return TextField(
      controller: controller,
      style: TextStyle(color: Colors.white),
      decoration: InputDecoration(
        labelText: label,
        labelStyle: TextStyle(color: Colors.white70),
        prefixIcon: Icon(icon, color: Colors.white70),
        enabledBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(12),
          borderSide: BorderSide(color: Colors.white30),
        ),
        focusedBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(12),
          borderSide: BorderSide(color: Colors.white),
        ),
        filled: true,
        fillColor: Colors.white.withOpacity(0.1),
      ),
    );
  }
} 