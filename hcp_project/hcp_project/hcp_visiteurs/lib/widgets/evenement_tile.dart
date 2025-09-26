import 'package:flutter/material.dart';
import '../models/evenement.dart';

class EvenementTile extends StatelessWidget {
  final Evenement evenement;
  final VoidCallback? onTap;
  const EvenementTile({required this.evenement, this.onTap, Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return ListTile(
      leading: Icon(Icons.calendar_today),
      title: Text(evenement.titre),
      subtitle: Text('${evenement.description}\n${evenement.dateEvenement.toLocal().toString().split(' ')[0]}'),
      trailing: Icon(Icons.arrow_forward_ios, size: 16),
      onTap: onTap,
    );
  }
} 