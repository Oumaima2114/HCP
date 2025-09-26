import 'package:flutter/material.dart';
import '../models/evenement.dart';
import '../models/visiteur.dart';
import '../widgets/app_drawer.dart';
import '../widgets/evenement_tile.dart';
import '../data.dart';

class EvenementsScreen extends StatefulWidget {
  @override
  State<EvenementsScreen> createState() => _EvenementsScreenState();
}

class _EvenementsScreenState extends State<EvenementsScreen> {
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
    Evenement(
      id: '3',
      titre: 'Réunion équipe IT',
      description: 'Réunion mensuelle de l\'équipe informatique pour discuter des projets en cours',
      dateEvenement: DateTime.now().add(Duration(days: 2)),
      lieu: 'Salle de réunion IT',
      type: 'Réunion',
    ),
  ];

  List<String> selectedVisiteurs = [];

  void _ajouterEvenement() async {
    final Evenement? nv = await showDialog(
      context: context,
      builder: (context) => _EvenementDialog(),
    );
    if (nv != null) {
      setState(() {
        evenements.add(nv);
      });
    }
  }

  void _modifierEvenement(Evenement e) async {
    final Evenement? modif = await showDialog(
      context: context,
      builder: (context) => _EvenementDialog(evenement: e),
    );
    if (modif != null) {
      setState(() {
        final idx = evenements.indexWhere((ee) => ee.id == e.id);
        if (idx != -1) evenements[idx] = modif;
      });
    }
  }

  void _supprimerEvenement(Evenement e) {
    setState(() {
      evenements.removeWhere((ee) => ee.id == e.id);
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        backgroundColor: Colors.transparent,
        elevation: 0,
        title: Text(
          'Gestion des Événements',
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
      floatingActionButton: Container(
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
          onPressed: _ajouterEvenement,
          backgroundColor: Colors.transparent,
          elevation: 0,
          child: Icon(Icons.add, color: Colors.white, size: 28),
        ),
      ),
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
                      icon: Icons.event,
                      label: 'Total Événements',
                      value: evenements.length.toString(),
                      color: Color(0xFFFF8C00),
                    ),
                    _StatCard(
                      icon: Icons.upcoming,
                      label: 'À venir',
                      value: evenements.where((e) => e.dateEvenement.isAfter(DateTime.now())).length.toString(),
                      color: Color(0xFF7B174B),
                    ),
                    _StatCard(
                      icon: Icons.category,
                      label: 'Types',
                      value: evenements.map((e) => e.type).toSet().length.toString(),
                      color: Colors.green,
                    ),
                  ],
                ),
              ],
            ),
          ),
          
          // Liste des événements
          Expanded(
            child: evenements.isEmpty
                ? _EmptyState()
                : ListView.builder(
                    padding: EdgeInsets.symmetric(vertical: 8),
                    itemCount: evenements.length,
                    itemBuilder: (context, index) {
                      final e = evenements[index];
                      return Dismissible(
                        key: Key(e.id),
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
                        onDismissed: (d) => _supprimerEvenement(e),
                        child: GestureDetector(
                          onTap: () => _modifierEvenement(e),
                          child: _EvenementCard(evenement: e),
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
      padding: EdgeInsets.all(12),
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
          Icon(icon, color: color, size: 28),
          SizedBox(height: 6),
          Text(
            value,
            style: TextStyle(
              color: color,
              fontSize: 20,
              fontWeight: FontWeight.bold,
            ),
          ),
          Text(
            label,
            style: TextStyle(
              color: Color(0xFF7B174B),
              fontSize: 10,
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
              Icons.event_note_outlined,
              size: 80,
              color: Color(0xFF7B174B).withOpacity(0.5),
            ),
          ),
          SizedBox(height: 20),
          Text(
            'Aucun événement enregistré',
            style: TextStyle(
              color: Color(0xFF7B174B),
              fontSize: 18,
              fontWeight: FontWeight.bold,
            ),
          ),
          SizedBox(height: 8),
          Text(
            'Ajoutez votre premier événement',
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

class _EvenementCard extends StatelessWidget {
  final Evenement evenement;

  const _EvenementCard({required this.evenement});

  Color _getTypeColor(String type) {
    switch (type.toLowerCase()) {
      case 'séminaire':
        return Color(0xFFFF8C00);
      case 'formation':
        return Color(0xFF7B174B);
      case 'réunion':
        return Colors.blue;
      default:
        return Colors.grey;
    }
  }

  @override
  Widget build(BuildContext context) {
    final isUpcoming = evenement.dateEvenement.isAfter(DateTime.now());
    
    return Container(
      margin: EdgeInsets.symmetric(horizontal: 16, vertical: 8),
      decoration: BoxDecoration(
        gradient: LinearGradient(
          begin: Alignment.topLeft,
          end: Alignment.bottomRight,
          colors: [
            Colors.white.withOpacity(0.95),
            _getTypeColor(evenement.type).withOpacity(0.1),
          ],
        ),
        borderRadius: BorderRadius.circular(20),
        boxShadow: [
          BoxShadow(
            color: _getTypeColor(evenement.type).withOpacity(0.2),
            blurRadius: 10,
            offset: Offset(0, 5),
          ),
        ],
        border: Border.all(
          color: _getTypeColor(evenement.type).withOpacity(0.3),
          width: 1,
        ),
      ),
      child: Material(
        color: Colors.transparent,
        child: InkWell(
          borderRadius: BorderRadius.circular(20),
          child: Padding(
            padding: EdgeInsets.all(20),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                // En-tête avec type et statut
                Row(
                  children: [
                    Container(
                      padding: EdgeInsets.all(12),
                      decoration: BoxDecoration(
                        gradient: LinearGradient(
                          begin: Alignment.topLeft,
                          end: Alignment.bottomRight,
                          colors: [
                            _getTypeColor(evenement.type),
                            _getTypeColor(evenement.type).withOpacity(0.8),
                          ],
                        ),
                        borderRadius: BorderRadius.circular(15),
                        boxShadow: [
                          BoxShadow(
                            color: _getTypeColor(evenement.type).withOpacity(0.3),
                            blurRadius: 8,
                            offset: Offset(0, 3),
                          ),
                        ],
                      ),
                      child: Icon(
                        Icons.event,
                        color: Colors.white,
                        size: 24,
                      ),
                    ),
                    SizedBox(width: 16),
                    
                    Expanded(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(
                            evenement.titre,
                            style: TextStyle(
                              color: Color(0xFF7B174B),
                              fontSize: 18,
                              fontWeight: FontWeight.bold,
                            ),
                          ),
                          SizedBox(height: 4),
                          Container(
                            padding: EdgeInsets.symmetric(horizontal: 12, vertical: 6),
                            decoration: BoxDecoration(
                              color: isUpcoming ? Colors.green.withOpacity(0.2) : Colors.grey.withOpacity(0.2),
                              borderRadius: BorderRadius.circular(20),
                              border: Border.all(
                                color: isUpcoming ? Colors.green : Colors.grey,
                                width: 1,
                              ),
                            ),
                            child: Text(
                              isUpcoming ? 'À venir' : 'Passé',
                              style: TextStyle(
                                color: isUpcoming ? Colors.green : Colors.grey,
                                fontSize: 12,
                                fontWeight: FontWeight.bold,
                              ),
                            ),
                          ),
                        ],
                      ),
                    ),
                    
                    Icon(
                      Icons.arrow_forward_ios,
                      color: Color(0xFF7B174B),
                      size: 20,
                    ),
                  ],
                ),
                
                SizedBox(height: 16),
                
                // Description
                Text(
                  evenement.description,
                  style: TextStyle(
                    color: Color(0xFF7B174B).withOpacity(0.8),
                    fontSize: 14,
                    height: 1.4,
                  ),
                ),
                if (evenement.visiteursIds.isNotEmpty) ...[
                  SizedBox(height: 12),
                  Text(
                    'Visiteurs affectés :',
                    style: TextStyle(
                      color: Color(0xFFFF8C00),
                      fontWeight: FontWeight.bold,
                      fontSize: 13,
                    ),
                  ),
                  SizedBox(height: 4),
                  Wrap(
                    spacing: 8,
                    children: evenement.visiteursIds.map((id) {
                      final v = visiteurs.firstWhere(
                        (vv) => vv.id == id,
                        orElse: () => Visiteur(
                          id: '',
                          nom: '',
                          prenom: '',
                          cin: '',
                          email: '',
                          telephone: '',
                          statut: '',
                        ),
                      );
                      if (v.id.isEmpty) return SizedBox();
                      return Chip(
                        label: Text('${v.nom} ${v.prenom}', style: TextStyle(color: Color(0xFF7B174B))),
                        backgroundColor: Color(0xFFFF8C00).withOpacity(0.15),
                        shape: StadiumBorder(side: BorderSide(color: Color(0xFFFF8C00).withOpacity(0.3))),
                      );
                    }).toList(),
                  ),
                ],
                
                SizedBox(height: 16),
                
                // Informations détaillées
                Row(
                  children: [
                    Expanded(
                      child: _InfoCard(
                        icon: Icons.calendar_today,
                        label: 'Date',
                        value: '${evenement.dateEvenement.day}/${evenement.dateEvenement.month}/${evenement.dateEvenement.year}',
                        color: Color(0xFFFF8C00),
                      ),
                    ),
                    SizedBox(width: 12),
                    Expanded(
                      child: _InfoCard(
                        icon: Icons.location_on,
                        label: 'Lieu',
                        value: evenement.lieu,
                        color: Color(0xFF7B174B),
                      ),
                    ),
                  ],
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}

class _InfoCard extends StatelessWidget {
  final IconData icon;
  final String label;
  final String value;
  final Color color;

  const _InfoCard({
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
        border: Border.all(
          color: color.withOpacity(0.3),
          width: 1,
        ),
      ),
      child: Column(
        children: [
          Icon(
            icon,
            size: 20,
            color: color,
          ),
          SizedBox(height: 4),
          Text(
            label,
            style: TextStyle(
              color: color,
              fontSize: 12,
              fontWeight: FontWeight.w500,
            ),
          ),
          SizedBox(height: 2),
          Text(
            value,
            style: TextStyle(
              color: color,
              fontSize: 12,
              fontWeight: FontWeight.bold,
            ),
            textAlign: TextAlign.center,
            overflow: TextOverflow.ellipsis,
          ),
        ],
      ),
    );
  }
}

class _EvenementDialog extends StatefulWidget {
  final Evenement? evenement;
  const _EvenementDialog({this.evenement});
  @override
  State<_EvenementDialog> createState() => _EvenementDialogState();
}

class _EvenementDialogState extends State<_EvenementDialog> {
  late TextEditingController titre;
  late TextEditingController description;
  late TextEditingController lieu;
  late TextEditingController type;
  DateTime? selectedDate;
  TimeOfDay? selectedTime;
  List<String> selectedVisiteurs = [];

  @override
  void initState() {
    super.initState();
    titre = TextEditingController(text: widget.evenement?.titre ?? '');
    description = TextEditingController(text: widget.evenement?.description ?? '');
    lieu = TextEditingController(text: widget.evenement?.lieu ?? '');
    type = TextEditingController(text: widget.evenement?.type ?? 'Séminaire');
    
    if (widget.evenement != null) {
      selectedDate = widget.evenement!.dateEvenement;
      selectedVisiteurs = List<String>.from(widget.evenement!.visiteursIds);
    }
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
              widget.evenement == null ? 'Ajouter un événement' : 'Modifier événement',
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
                      controller: titre,
                      label: 'Titre de l\'événement',
                      icon: Icons.title,
                    ),
                    SizedBox(height: 16),
                    _StyledTextField(
                      controller: description,
                      label: 'Description',
                      icon: Icons.description,
                      maxLines: 3,
                    ),
                    SizedBox(height: 16),
                    _StyledTextField(
                      controller: lieu,
                      label: 'Lieu',
                      icon: Icons.location_on,
                    ),
                    SizedBox(height: 16),
                    
                    // Sélecteur de type
                    Container(
                      padding: EdgeInsets.symmetric(horizontal: 12),
                      decoration: BoxDecoration(
                        color: Colors.white.withOpacity(0.1),
                        borderRadius: BorderRadius.circular(12),
                        border: Border.all(color: Colors.white30),
                      ),
                      child: DropdownButtonFormField<String>(
                        value: type.text.isEmpty ? 'Séminaire' : type.text,
                        style: TextStyle(color: Colors.white),
                        dropdownColor: Color(0xFF7B174B),
                        decoration: InputDecoration(
                          labelText: 'Type d\'événement',
                          labelStyle: TextStyle(color: Colors.white70),
                          border: InputBorder.none,
                          prefixIcon: Icon(Icons.category, color: Colors.white70),
                        ),
                        items: ['Séminaire', 'Formation', 'Réunion', 'Conférence', 'Autre']
                            .map((String value) {
                          return DropdownMenuItem<String>(
                            value: value,
                            child: Text(value, style: TextStyle(color: Colors.white)),
                          );
                        }).toList(),
                        onChanged: (String? newValue) {
                          setState(() {
                            type.text = newValue!;
                          });
                        },
                      ),
                    ),
                    SizedBox(height: 16),
                    
                    // Sélecteur de date et heure
                    Row(
                      children: [
                        Expanded(
                          child: OutlinedButton.icon(
                            onPressed: () async {
                              final date = await showDatePicker(
                                context: context,
                                initialDate: selectedDate ?? DateTime.now(),
                                firstDate: DateTime.now(),
                                lastDate: DateTime.now().add(Duration(days: 365)),
                                builder: (context, child) {
                                  return Theme(
                                    data: Theme.of(context).copyWith(
                                      colorScheme: ColorScheme.light(
                                        primary: Color(0xFFFF8C00),
                                      ),
                                    ),
                                    child: child!,
                                  );
                                },
                              );
                              if (date != null) {
                                setState(() {
                                  selectedDate = date;
                                });
                              }
                            },
                            icon: Icon(Icons.calendar_today, color: Colors.white),
                            label: Text(
                              selectedDate != null 
                                  ? '${selectedDate!.day}/${selectedDate!.month}/${selectedDate!.year}'
                                  : 'Date',
                              style: TextStyle(color: Colors.white, fontSize: 12),
                            ),
                            style: OutlinedButton.styleFrom(
                              padding: EdgeInsets.symmetric(vertical: 12),
                              shape: RoundedRectangleBorder(
                                borderRadius: BorderRadius.circular(12),
                              ),
                              side: BorderSide(color: Colors.white),
                            ),
                          ),
                        ),
                        SizedBox(width: 8),
                        Expanded(
                          child: OutlinedButton.icon(
                            onPressed: () async {
                              final time = await showTimePicker(
                                context: context,
                                initialTime: selectedTime ?? TimeOfDay.now(),
                                builder: (context, child) {
                                  return Theme(
                                    data: Theme.of(context).copyWith(
                                      colorScheme: ColorScheme.light(
                                        primary: Color(0xFFFF8C00),
                                      ),
                                    ),
                                    child: child!,
                                  );
                                },
                              );
                              if (time != null) {
                                setState(() {
                                  selectedTime = time;
                                });
                              }
                            },
                            icon: Icon(Icons.access_time, color: Colors.white),
                            label: Text(
                              selectedTime != null 
                                  ? selectedTime!.format(context)
                                  : 'Heure',
                              style: TextStyle(color: Colors.white, fontSize: 12),
                            ),
                            style: OutlinedButton.styleFrom(
                              padding: EdgeInsets.symmetric(vertical: 12),
                              shape: RoundedRectangleBorder(
                                borderRadius: BorderRadius.circular(12),
                              ),
                              side: BorderSide(color: Colors.white),
                            ),
                          ),
                        ),
                      ],
                    ),
                    SizedBox(height: 16),
                    // Sélection des visiteurs
                    Align(
                      alignment: Alignment.centerLeft,
                      child: Text(
                        'Affecter aux visiteurs :',
                        style: TextStyle(color: Colors.white, fontWeight: FontWeight.bold),
                      ),
                    ),
                    SizedBox(height: 8),
                    Container(
                      constraints: BoxConstraints(maxHeight: 150),
                      child: Scrollbar(
                        child: ListView(
                          shrinkWrap: true,
                          children: visiteurs.map((v) => CheckboxListTile(
                            value: selectedVisiteurs.contains(v.id),
                            onChanged: (checked) {
                              setState(() {
                                if (checked == true) {
                                  selectedVisiteurs.add(v.id);
                                } else {
                                  selectedVisiteurs.remove(v.id);
                                }
                              });
                            },
                            title: Text('${v.nom} ${v.prenom}', style: TextStyle(color: Colors.white)),
                            controlAffinity: ListTileControlAffinity.leading,
                            activeColor: Color(0xFFFF8C00),
                            checkColor: Colors.white,
                            contentPadding: EdgeInsets.zero,
                          )).toList(),
                        ),
                      ),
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
                    if (titre.text.isEmpty || description.text.isEmpty || lieu.text.isEmpty || selectedDate == null) {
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
                    
                    DateTime finalDateTime = selectedDate!;
                    if (selectedTime != null) {
                      finalDateTime = DateTime(
                        selectedDate!.year,
                        selectedDate!.month,
                        selectedDate!.day,
                        selectedTime!.hour,
                        selectedTime!.minute,
                      );
                    }
                    
                    final e = Evenement(
                      id: widget.evenement?.id ?? DateTime.now().millisecondsSinceEpoch.toString(),
                      titre: titre.text,
                      description: description.text,
                      dateEvenement: finalDateTime,
                      lieu: lieu.text,
                      type: type.text,
                      visiteursIds: selectedVisiteurs,
                    );
                    Navigator.pop(context, e);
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
  final int maxLines;

  const _StyledTextField({
    required this.controller,
    required this.label,
    required this.icon,
    this.maxLines = 1,
  });

  @override
  Widget build(BuildContext context) {
    return TextField(
      controller: controller,
      style: TextStyle(color: Colors.white),
      maxLines: maxLines,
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