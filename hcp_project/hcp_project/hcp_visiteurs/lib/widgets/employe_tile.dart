import 'package:flutter/material.dart';
import '../models/employe.dart';

class EmployeTile extends StatelessWidget {
  final Employe employe;
  final VoidCallback? onTap;
  const EmployeTile({required this.employe, this.onTap, Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return ListTile(
      leading: Icon(Icons.badge),
      title: Text('${employe.nom} ${employe.prenom}'),
      subtitle: Text('Service: ${employe.service}\nEmail: ${employe.email}'),
      trailing: Icon(Icons.arrow_forward_ios, size: 16),
      onTap: onTap,
    );
  }
} 