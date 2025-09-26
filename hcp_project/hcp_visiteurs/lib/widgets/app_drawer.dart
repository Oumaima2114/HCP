import 'package:flutter/material.dart';
import 'package:flutter/widgets.dart';

class AppDrawer extends StatelessWidget {
  final String? role;
  final Function(String)? onScanCompleted;

  const AppDrawer({
    this.role,
    this.onScanCompleted,
    Key? key,
  }) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Drawer(
      child: Container(
        color: Colors.white,
        child: ListView(
          padding: EdgeInsets.zero,
          children: [
            DrawerHeader(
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
              child: Column(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Container(
                    padding: EdgeInsets.all(12),
                    decoration: BoxDecoration(
                      color: Colors.white.withOpacity(0.2),
                      borderRadius: BorderRadius.circular(16),
                    ),
                    child: Icon(
                      Icons.business,
                      color: Colors.white,
                      size: 48,
                    ),
                  ),
                  SizedBox(height: 8),
                  Text(
                    'HCP Visiteurs',
                    style: TextStyle(
                      color: Colors.white,
                      fontSize: 18,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                  Text(
                    'Gestion des visiteurs',
                    style: TextStyle(
                      color: Colors.white.withOpacity(0.8),
                      fontSize: 12,
                    ),
                  ),
                ],
              ),
            ),
            ListTile(
              leading: Icon(Icons.dashboard, color: Color(0xFFFF8C00)),
              title: Text('Tableau de bord', style: TextStyle(color: Color(0xFF7B174B), fontWeight: FontWeight.w500)),
              onTap: () => Navigator.pushReplacementNamed(context, '/dashboard', arguments: role),
            ),
            ListTile(
              leading: Icon(Icons.people, color: Color(0xFFFF8C00)),
              title: Text('Visiteurs', style: TextStyle(color: Color(0xFF7B174B), fontWeight: FontWeight.w500)),
              onTap: () => Navigator.pushReplacementNamed(context, '/visiteurs', arguments: role),
            ),
            if (role == 'admin')
              ListTile(
                leading: Icon(Icons.badge, color: Color(0xFFFF8C00)),
                title: Text('Employés', style: TextStyle(color: Color(0xFF7B174B), fontWeight: FontWeight.w500)),
                onTap: () => Navigator.pushReplacementNamed(context, '/employes', arguments: role),
              ),
            ListTile(
              leading: Icon(Icons.event, color: Color(0xFFFF8C00)),
              title: Text('Visites', style: TextStyle(color: Color(0xFF7B174B), fontWeight: FontWeight.w500)),
              onTap: () => Navigator.pushReplacementNamed(context, '/visites', arguments: role),
            ),
            if (role == 'admin')
              ListTile(
                leading: Icon(Icons.supervisor_account, color: Color(0xFFFF8C00)),
                title: Text('Utilisateurs', style: TextStyle(color: Color(0xFF7B174B), fontWeight: FontWeight.w500)),
                onTap: () => Navigator.pushReplacementNamed(context, '/utilisateurs', arguments: role),
              ),
            if (role == 'admin' || role == 'agent')
              ListTile(
                leading: Icon(Icons.qr_code_scanner, color: Color(0xFFFF8C00)),
                title: Text('Scanner QR Code', style: TextStyle(color: Color(0xFF7B174B), fontWeight: FontWeight.w500)),
                onTap: () async {
                  Navigator.pop(context);
                  final result = await Navigator.pushNamed(context, '/scanner');
                  if (result is String && result.isNotEmpty) {
                    onScanCompleted?.call(result);
                  }
                },
              ),
            ListTile(
              leading: Icon(Icons.calendar_today, color: Color(0xFFFF8C00)),
              title: Text('Événements', style: TextStyle(color: Color(0xFF7B174B), fontWeight: FontWeight.w500)),
              onTap: () => Navigator.pushReplacementNamed(context, '/evenements', arguments: role),
            ),
            Divider(),
            ListTile(
              leading: Icon(Icons.logout, color: Colors.red),
              title: Text('Déconnexion', style: TextStyle(color: Colors.red)),
              onTap: () async {
                final confirm = await showDialog<bool>(
                  context: context,
                  builder: (context) => AlertDialog(
                    title: Text('Déconnexion'),
                    content: Text('Voulez-vous vraiment vous déconnecter ?'),
                    actions: [
                      TextButton(
                        onPressed: () => Navigator.pop(context, false),
                        child: Text('Annuler'),
                      ),
                      ElevatedButton(
                        onPressed: () => Navigator.pop(context, true),
                        child: Text('Déconnexion'),
                      ),
                    ],
                  ),
                );
                if (confirm == true) {
                  Navigator.of(context).pushNamedAndRemoveUntil('/', (route) => false);
                }
              },
            ),
          ],
        ),
      ),
    );
  }
} 