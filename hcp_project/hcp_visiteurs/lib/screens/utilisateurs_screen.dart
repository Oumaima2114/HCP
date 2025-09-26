import 'package:flutter/material.dart';
import '../models/utilisateur.dart';
import '../widgets/app_drawer.dart';
import '../data.dart';

class UtilisateursScreen extends StatefulWidget {
  const UtilisateursScreen({Key? key}) : super(key: key);
  @override
  State<UtilisateursScreen> createState() => _UtilisateursScreenState();
}

class _UtilisateursScreenState extends State<UtilisateursScreen> {
  void _ajouterUtilisateur() async {
    final Utilisateur? nv = await showDialog(
      context: context,
      builder: (context) => _UtilisateurDialog(),
    );
    if (nv != null) {
      setState(() {
        utilisateurs.add(nv);
      });
    }
  }

  void _modifierUtilisateur(Utilisateur u) async {
    final Utilisateur? modif = await showDialog(
      context: context,
      builder: (context) => _UtilisateurDialog(utilisateur: u),
    );
    if (modif != null) {
      setState(() {
        final idx = utilisateurs.indexWhere((uu) => uu.id == u.id);
        if (idx != -1) utilisateurs[idx] = modif;
      });
    }
  }

  void _supprimerUtilisateur(Utilisateur u) {
    setState(() {
      utilisateurs.removeWhere((uu) => uu.id == u.id);
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text('Utilisateurs')),
      drawer: AppDrawer(),
      floatingActionButton: FloatingActionButton(
        onPressed: _ajouterUtilisateur,
        child: Icon(Icons.add),
      ),
      body: ListView.builder(
        itemCount: utilisateurs.length,
        itemBuilder: (context, index) {
          final u = utilisateurs[index];
          return Dismissible(
            key: Key(u.id),
            background: Container(color: Colors.red),
            onDismissed: (d) => _supprimerUtilisateur(u),
            child: ListTile(
              title: Text(u.nomUtilisateur),
              subtitle: Text('${u.email} | Rôle: ${u.role}'),
              onTap: () => _modifierUtilisateur(u),
            ),
          );
        },
      ),
    );
  }
}

class _UtilisateurDialog extends StatefulWidget {
  final Utilisateur? utilisateur;
  const _UtilisateurDialog({this.utilisateur});
  @override
  State<_UtilisateurDialog> createState() => _UtilisateurDialogState();
}

class _UtilisateurDialogState extends State<_UtilisateurDialog> {
  late TextEditingController nomUtilisateur;
  late TextEditingController motDePasse;
  late TextEditingController role;
  late TextEditingController email;

  @override
  void initState() {
    super.initState();
    nomUtilisateur = TextEditingController(text: widget.utilisateur?.nomUtilisateur ?? '');
    motDePasse = TextEditingController(text: widget.utilisateur?.motDePasse ?? '');
    role = TextEditingController(text: widget.utilisateur?.role ?? '');
    email = TextEditingController(text: widget.utilisateur?.email ?? '');
  }

  @override
  Widget build(BuildContext context) {
    return AlertDialog(
      title: Text(widget.utilisateur == null ? 'Ajouter un utilisateur' : 'Modifier utilisateur'),
      content: SingleChildScrollView(
        child: Column(
          children: [
            TextField(controller: nomUtilisateur, decoration: InputDecoration(labelText: 'Nom utilisateur')),
            TextField(controller: motDePasse, decoration: InputDecoration(labelText: 'Mot de passe')),
            TextField(controller: role, decoration: InputDecoration(labelText: 'Rôle (admin, agent, employe)')),
            TextField(controller: email, decoration: InputDecoration(labelText: 'Email')),
          ],
        ),
      ),
      actions: [
        TextButton(onPressed: () => Navigator.pop(context), child: Text('Annuler')),
        ElevatedButton(
          onPressed: () {
            final u = Utilisateur(
              id: widget.utilisateur?.id ?? DateTime.now().millisecondsSinceEpoch.toString(),
              nomUtilisateur: nomUtilisateur.text,
              motDePasse: motDePasse.text,
              role: role.text,
              email: email.text,
            );
            Navigator.pop(context, u);
          },
          child: Text('Valider'),
        ),
      ],
    );
  }
} 