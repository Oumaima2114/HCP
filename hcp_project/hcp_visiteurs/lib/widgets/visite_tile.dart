import 'package:flutter/material.dart';
import '../models/visite.dart';

class VisiteTile extends StatelessWidget {
  final Visite visite;
  final VoidCallback? onTap;
  const VisiteTile({required this.visite, this.onTap, Key? key}) : super(key: key);

  Color _getStatusColor(String statut) {
    switch (statut.toLowerCase()) {
      case 'en attente':
        return Colors.orange;
      case 'en cours':
        return Colors.blue;
      case 'terminé':
        return Colors.green;
      case 'annulé':
        return Colors.red;
      default:
        return Colors.grey;
    }
  }

  @override
  Widget build(BuildContext context) {
    return Container(
      margin: EdgeInsets.symmetric(horizontal: 16, vertical: 8),
      decoration: BoxDecoration(
        gradient: LinearGradient(
          begin: Alignment.topLeft,
          end: Alignment.bottomRight,
          colors: [
            Colors.white.withOpacity(0.95),
            Color(0xFF7B174B).withOpacity(0.1),
          ],
        ),
        borderRadius: BorderRadius.circular(20),
        boxShadow: [
          BoxShadow(
            color: Color(0xFF7B174B).withOpacity(0.2),
            blurRadius: 10,
            offset: Offset(0, 5),
          ),
        ],
        border: Border.all(
          color: Color(0xFF7B174B).withOpacity(0.3),
          width: 1,
        ),
      ),
      child: Material(
        color: Colors.transparent,
        child: InkWell(
          onTap: onTap,
          borderRadius: BorderRadius.circular(20),
          child: Padding(
            padding: EdgeInsets.all(20),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                // En-tête avec date et statut
                Row(
                  children: [
                    Container(
                      padding: EdgeInsets.all(12),
                      decoration: BoxDecoration(
                        gradient: LinearGradient(
                          begin: Alignment.topLeft,
                          end: Alignment.bottomRight,
                          colors: [
                            Color(0xFF7B174B),
                            Color(0xFFFF8C00),
                          ],
                        ),
                        borderRadius: BorderRadius.circular(15),
                        boxShadow: [
                          BoxShadow(
                            color: Color(0xFF7B174B).withOpacity(0.3),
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
                            'Visite du ${visite.dateVisite.day}/${visite.dateVisite.month}/${visite.dateVisite.year}',
                            style: TextStyle(
                              color: Color(0xFF7B174B),
                              fontSize: 16,
                              fontWeight: FontWeight.bold,
                            ),
                          ),
                          SizedBox(height: 4),
                          Container(
                            padding: EdgeInsets.symmetric(horizontal: 12, vertical: 6),
                            decoration: BoxDecoration(
                              color: _getStatusColor(visite.statut).withOpacity(0.2),
                              borderRadius: BorderRadius.circular(20),
                              border: Border.all(
                                color: _getStatusColor(visite.statut),
                                width: 1,
                              ),
                            ),
                            child: Text(
                              visite.statut,
                              style: TextStyle(
                                color: _getStatusColor(visite.statut),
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
                
                // Informations du visiteur
                if (visite.nomVisiteur.isNotEmpty) ...[
                  _InfoRow(
                    icon: Icons.person,
                    label: 'Visiteur',
                    value: visite.nomVisiteur,
                    color: Color(0xFFFF8C00),
                  ),
                  SizedBox(height: 8),
                ],
                
                // Direction
                if (visite.direction.isNotEmpty) ...[
                  _InfoRow(
                    icon: Icons.business,
                    label: 'Direction',
                    value: visite.direction,
                    color: Color(0xFF7B174B),
                  ),
                  SizedBox(height: 8),
                ],
                
                // Personne à visiter
                if (visite.personneAVisiter.isNotEmpty) ...[
                  _InfoRow(
                    icon: Icons.person_search,
                    label: 'Personne à visiter',
                    value: visite.personneAVisiter,
                    color: Color(0xFFFF8C00),
                  ),
                  SizedBox(height: 8),
                ],
                
                // Motif de la visite
                if (visite.motif.isNotEmpty) ...[
                  _InfoRow(
                    icon: Icons.description,
                    label: 'Motif',
                    value: visite.motif,
                    color: Color(0xFF7B174B),
                  ),
                  SizedBox(height: 8),
                ],
                
                // Horaires
                Row(
                  children: [
                    Expanded(
                      child: _TimeCard(
                        icon: Icons.access_time,
                        label: 'Arrivée',
                        time: visite.heureArrivee,
                        color: Colors.green,
                      ),
                    ),
                    SizedBox(width: 12),
                    Expanded(
                      child: _TimeCard(
                        icon: Icons.exit_to_app,
                        label: 'Départ',
                        time: visite.heureDepart.isNotEmpty ? visite.heureDepart : '--:--',
                        color: Colors.red,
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

class _InfoRow extends StatelessWidget {
  final IconData icon;
  final String label;
  final String value;
  final Color color;

  const _InfoRow({
    required this.icon,
    required this.label,
    required this.value,
    required this.color,
  });

  @override
  Widget build(BuildContext context) {
    return Row(
      children: [
        Icon(
          icon,
          size: 18,
          color: color,
        ),
        SizedBox(width: 12),
        Text(
          '$label: ',
          style: TextStyle(
            color: Color(0xFF7B174B).withOpacity(0.7),
            fontSize: 14,
            fontWeight: FontWeight.w500,
          ),
        ),
        Expanded(
          child: Text(
            value,
            style: TextStyle(
              color: Color(0xFF7B174B),
              fontSize: 14,
              fontWeight: FontWeight.w600,
            ),
            overflow: TextOverflow.ellipsis,
          ),
        ),
      ],
    );
  }
}

class _TimeCard extends StatelessWidget {
  final IconData icon;
  final String label;
  final String time;
  final Color color;

  const _TimeCard({
    required this.icon,
    required this.label,
    required this.time,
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
            time,
            style: TextStyle(
              color: color,
              fontSize: 14,
              fontWeight: FontWeight.bold,
            ),
          ),
        ],
      ),
    );
  }
} 