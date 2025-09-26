import 'package:flutter/material.dart';
import '../models/visite.dart';
import '../widgets/app_drawer.dart';
import '../widgets/visite_tile.dart';
import '../data.dart';

class VisitesScreen extends StatefulWidget {
  final String role;
  const VisitesScreen({Key? key, this.role = 'agent'}) : super(key: key);
  @override
  State<VisitesScreen> createState() => _VisitesScreenState();
}

class _VisitesScreenState extends State<VisitesScreen> {
  void _ajouterVisite() async {
    final Visite? nv = await showDialog(
      context: context,
      builder: (context) => _VisiteDialog(),
    );
    if (nv != null) {
      setState(() {
        visites.add(nv);
      });
    }
  }

  void _modifierVisite(Visite v) async {
    final Visite? modif = await showDialog(
      context: context,
      builder: (context) => _VisiteDialog(visite: v),
    );
    if (modif != null) {
      setState(() {
        final idx = visites.indexWhere((vv) => vv.id == v.id);
        if (idx != -1) visites[idx] = modif;
      });
    }
  }

  void _supprimerVisite(Visite v) {
    setState(() {
      visites.removeWhere((vv) => vv.id == v.id);
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        backgroundColor: Colors.transparent,
        elevation: 0,
        title: Text(
          'Gestion des Visites',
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
                Color(0xFF7B174B),
                Color(0xFFFF8C00),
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
                    Color(0xFF7B174B),
                    Color(0xFFFF8C00),
                  ],
                ),
                borderRadius: BorderRadius.circular(30),
                boxShadow: [
                  BoxShadow(
                    color: Color(0xFF7B174B).withOpacity(0.3),
                    blurRadius: 10,
                    offset: Offset(0, 5),
                  ),
                ],
              ),
              child: FloatingActionButton(
                onPressed: _ajouterVisite,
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
                  Color(0xFF7B174B).withOpacity(0.1),
                  Color(0xFFFF8C00).withOpacity(0.1),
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
                      label: 'Total Visites',
                      value: visites.length.toString(),
                      color: Color(0xFF7B174B),
                    ),
                    _StatCard(
                      icon: Icons.schedule,
                      label: 'En attente',
                      value: visites.where((v) => v.statut == 'En attente').length.toString(),
                      color: Color(0xFFFF8C00),
                    ),
                    _StatCard(
                      icon: Icons.check_circle,
                      label: 'Terminées',
                      value: visites.where((v) => v.statut == 'Terminé').length.toString(),
                      color: Colors.green,
                    ),
                  ],
                ),
              ],
            ),
          ),
          
          // Liste des visites
          Expanded(
            child: visites.isEmpty
                ? _EmptyState()
                : ListView.builder(
                    padding: EdgeInsets.symmetric(vertical: 8),
                    itemCount: visites.length,
                    itemBuilder: (context, index) {
                      final v = visites[index];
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
                        onDismissed: (d) => _supprimerVisite(v),
                        child: GestureDetector(
                          onTap: () => _modifierVisite(v),
                          child: VisiteTile(visite: v),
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
                  Color(0xFF7B174B).withOpacity(0.1),
                  Color(0xFFFF8C00).withOpacity(0.1),
                ],
              ),
              borderRadius: BorderRadius.circular(50),
            ),
            child: Icon(
              Icons.event_outlined,
              size: 80,
              color: Color(0xFF7B174B).withOpacity(0.5),
            ),
          ),
          SizedBox(height: 20),
          Text(
            'Aucune visite enregistrée',
            style: TextStyle(
              color: Color(0xFF7B174B),
              fontSize: 18,
              fontWeight: FontWeight.bold,
            ),
          ),
          SizedBox(height: 8),
          Text(
            'Ajoutez votre première visite',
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

class _VisiteDialog extends StatefulWidget {
  final Visite? visite;
  const _VisiteDialog({this.visite});
  @override
  State<_VisiteDialog> createState() => _VisiteDialogState();
}

class _VisiteDialogState extends State<_VisiteDialog> {
  late TextEditingController dateVisite;
  late TextEditingController heureArrivee;
  late TextEditingController heureDepart;
  late TextEditingController statut;
  late TextEditingController nomVisiteur;
  late TextEditingController direction;
  late TextEditingController personneAVisiter;
  late TextEditingController motif;
  DateTime? selectedDate;
  TimeOfDay? selectedTimeArrivee;
  TimeOfDay? selectedTimeDepart;
  String? errorMessage;

  @override
  void initState() {
    super.initState();
    dateVisite = TextEditingController(text: widget.visite?.dateVisite.toIso8601String().split('T')[0] ?? '');
    heureArrivee = TextEditingController(text: widget.visite?.heureArrivee ?? '');
    heureDepart = TextEditingController(text: widget.visite?.heureDepart ?? '');
    statut = TextEditingController(text: widget.visite?.statut ?? 'En attente');
    nomVisiteur = TextEditingController(text: widget.visite?.nomVisiteur ?? '');
    direction = TextEditingController(text: widget.visite?.direction ?? '');
    personneAVisiter = TextEditingController(text: widget.visite?.personneAVisiter ?? '');
    motif = TextEditingController(text: widget.visite?.motif ?? '');
    if (widget.visite != null) {
      selectedDate = widget.visite!.dateVisite;
    }
    errorMessage = null;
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
              Color(0xFF7B174B).withOpacity(0.95),
              Color(0xFFFF8C00).withOpacity(0.95),
            ],
          ),
          borderRadius: BorderRadius.circular(20),
        ),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            Text(
              widget.visite == null ? 'Ajouter une visite' : 'Modifier visite',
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
                      controller: nomVisiteur,
                      label: 'Nom du visiteur',
                      icon: Icons.person_outline,
                    ),
                    SizedBox(height: 16),
                    _StyledTextField(
                      controller: direction,
                      label: 'Direction à visiter',
                      icon: Icons.business_outlined,
                    ),
                    SizedBox(height: 16),
                    _StyledTextField(
                      controller: personneAVisiter,
                      label: 'Personne à visiter',
                      icon: Icons.person_search_outlined,
                    ),
                    SizedBox(height: 16),
                    _StyledTextField(
                      controller: motif,
                      label: 'Motif de la visite',
                      icon: Icons.description_outlined,
                    ),
                    SizedBox(height: 16),
                    
                    // Sélecteur de date
                    OutlinedButton.icon(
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
                            dateVisite.text = '${date.year}-${date.month.toString().padLeft(2, '0')}-${date.day.toString().padLeft(2, '0')}';
                          });
                        }
                      },
                      icon: Icon(Icons.calendar_today, color: Colors.white),
                      label: Text(
                        selectedDate != null 
                            ? 'Date: ${selectedDate!.day}/${selectedDate!.month}/${selectedDate!.year}'
                            : 'Sélectionner une date',
                        style: TextStyle(color: Colors.white),
                      ),
                      style: OutlinedButton.styleFrom(
                        padding: EdgeInsets.symmetric(vertical: 12),
                        shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(12),
                        ),
                        side: BorderSide(color: Colors.white),
                      ),
                    ),
                    SizedBox(height: 16),
                    
                    // Sélecteurs d'heure
                    Row(
                      children: [
                        Expanded(
                          child: OutlinedButton.icon(
                            onPressed: () async {
                              final time = await showTimePicker(
                                context: context,
                                initialTime: selectedTimeArrivee ?? TimeOfDay.now(),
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
                                  selectedTimeArrivee = time;
                                  heureArrivee.text = time.format(context);
                                });
                              }
                            },
                            icon: Icon(Icons.access_time, color: Colors.white),
                            label: Text(
                              selectedTimeArrivee != null 
                                  ? selectedTimeArrivee!.format(context)
                                  : 'Heure arrivée',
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
                                initialTime: selectedTimeDepart ?? TimeOfDay.now(),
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
                                  selectedTimeDepart = time;
                                  heureDepart.text = time.format(context);
                                });
                              }
                            },
                            icon: Icon(Icons.exit_to_app, color: Colors.white),
                            label: Text(
                              selectedTimeDepart != null 
                                  ? selectedTimeDepart!.format(context)
                                  : 'Heure départ',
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
                    
                    // Sélecteur de statut
                    Container(
                      padding: EdgeInsets.symmetric(horizontal: 12),
                      decoration: BoxDecoration(
                        color: Colors.white.withOpacity(0.1),
                        borderRadius: BorderRadius.circular(12),
                        border: Border.all(color: Colors.white30),
                      ),
                      child: DropdownButtonFormField<String>(
                        value: statut.text.isEmpty ? 'En attente' : statut.text,
                        style: TextStyle(color: Colors.white),
                        dropdownColor: Color(0xFF7B174B),
                        decoration: InputDecoration(
                          labelText: 'Statut',
                          labelStyle: TextStyle(color: Colors.white70),
                          border: InputBorder.none,
                          prefixIcon: Icon(Icons.info_outline, color: Colors.white70),
                        ),
                        items: ['En attente', 'En cours', 'Terminé', 'Annulé']
                            .map((String value) {
                          return DropdownMenuItem<String>(
                            value: value,
                            child: Text(value, style: TextStyle(color: Colors.white)),
                          );
                        }).toList(),
                        onChanged: (String? newValue) {
                          setState(() {
                            statut.text = newValue!;
                          });
                        },
                      ),
                    ),
                  ],
                ),
              ),
            ),
            SizedBox(height: 24),
            if (errorMessage != null) ...[
              Padding(
                padding: const EdgeInsets.only(bottom: 12.0),
                child: Text(
                  errorMessage!,
                  style: TextStyle(color: Colors.red, fontWeight: FontWeight.bold),
                  textAlign: TextAlign.center,
                ),
              ),
            ],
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
                    if (nomVisiteur.text.isEmpty || direction.text.isEmpty || selectedDate == null) {
                      setState(() {
                        errorMessage = 'Veuillez remplir tous les champs obligatoires';
                      });
                      return;
                    }
                    if (statut.text == 'Terminé' && heureDepart.text.isEmpty) {
                      setState(() {
                        errorMessage = 'Veuillez renseigner l\'heure de départ avant de terminer la visite.';
                      });
                      return;
                    }
                    setState(() {
                      errorMessage = null;
                    });
                    final v = Visite(
                      id: widget.visite?.id ?? DateTime.now().millisecondsSinceEpoch.toString(),
                      dateVisite: selectedDate!,
                      heureArrivee: heureArrivee.text,
                      heureDepart: heureDepart.text,
                      statut: statut.text,
                      nomVisiteur: nomVisiteur.text,
                      direction: direction.text,
                      personneAVisiter: personneAVisiter.text,
                      motif: motif.text,
                    );
                    Navigator.pop(context, v);
                  },
                  style: ElevatedButton.styleFrom(
                    backgroundColor: Colors.white,
                    foregroundColor: Color(0xFF7B174B),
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