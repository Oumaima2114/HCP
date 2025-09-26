import 'package:flutter/material.dart';
import '../models/employe.dart';
import '../widgets/app_drawer.dart';
import '../widgets/employe_tile.dart';
import '../data.dart';

class EmployesScreen extends StatefulWidget {
  final String role;
  const EmployesScreen({Key? key, this.role = 'admin'}) : super(key: key);
  @override
  State<EmployesScreen> createState() => _EmployesScreenState();
}

class _EmployesScreenState extends State<EmployesScreen> {
  void _ajouterEmploye() async {
    final Employe? nv = await showDialog(
      context: context,
      builder: (context) => _EmployeDialog(),
    );
    if (nv != null) {
      setState(() {
        employes.add(nv);
      });
    }
  }

  void _modifierEmploye(Employe e) async {
    final Employe? modif = await showDialog(
      context: context,
      builder: (context) => _EmployeDialog(employe: e),
    );
    if (modif != null) {
      setState(() {
        final idx = employes.indexWhere((ee) => ee.id == e.id);
        if (idx != -1) employes[idx] = modif;
      });
    }
  }

  void _supprimerEmploye(Employe e) {
    setState(() {
      employes.removeWhere((ee) => ee.id == e.id);
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text('Employés')),
      drawer: AppDrawer(),
      floatingActionButton: (widget.role == 'admin')
          ? FloatingActionButton(
              onPressed: _ajouterEmploye,
              child: Icon(Icons.add),
            )
          : null,
      body: ListView.builder(
        itemCount: employes.length,
        itemBuilder: (context, index) {
          final e = employes[index];
          return Dismissible(
            key: Key(e.id),
            background: Container(color: Colors.red),
            onDismissed: (d) => _supprimerEmploye(e),
            child: GestureDetector(
              onTap: () => _modifierEmploye(e),
              child: EmployeTile(employe: e),
            ),
          );
        },
      ),
    );
  }
}

class _EmployeDialog extends StatefulWidget {
  final Employe? employe;
  const _EmployeDialog({this.employe});
  @override
  State<_EmployeDialog> createState() => _EmployeDialogState();
}

class _EmployeDialogState extends State<_EmployeDialog> {
  late TextEditingController nom;
  late TextEditingController prenom;
  late TextEditingController service;
  late TextEditingController email;

  @override
  void initState() {
    super.initState();
    nom = TextEditingController(text: widget.employe?.nom ?? '');
    prenom = TextEditingController(text: widget.employe?.prenom ?? '');
    service = TextEditingController(text: widget.employe?.service ?? '');
    email = TextEditingController(text: widget.employe?.email ?? '');
  }

  @override
  Widget build(BuildContext context) {
    return AlertDialog(
      title: Text(widget.employe == null ? 'Ajouter un employé' : 'Modifier employé'),
      content: SingleChildScrollView(
        child: Column(
          children: [
            TextField(controller: nom, decoration: InputDecoration(labelText: 'Nom')),
            TextField(controller: prenom, decoration: InputDecoration(labelText: 'Prénom')),
            TextField(controller: service, decoration: InputDecoration(labelText: 'Service')),
            TextField(controller: email, decoration: InputDecoration(labelText: 'Email')),
          ],
        ),
      ),
      actions: [
        TextButton(onPressed: () => Navigator.pop(context), child: Text('Annuler')),
        ElevatedButton(
          onPressed: () {
            final e = Employe(
              id: widget.employe?.id ?? DateTime.now().millisecondsSinceEpoch.toString(),
              nom: nom.text,
              prenom: prenom.text,
              service: service.text,
              email: email.text,
            );
            Navigator.pop(context, e);
          },
          child: Text('Valider'),
        ),
      ],
    );
  }
} 