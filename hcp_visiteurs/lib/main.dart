import 'package:flutter/material.dart';

import 'screens/splash_screen.dart';
import 'screens/dashboard_screen.dart';
import 'screens/visiteurs_screen.dart';
import 'screens/employes_screen.dart';
import 'screens/visites_screen.dart';
import 'screens/evenements_screen.dart';
import 'screens/scanner_screen.dart';

void main() {
  runApp(MyApp());
}

class MyApp extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Gestion des visiteurs',
      theme: ThemeData(primarySwatch: Colors.deepPurple),
      home: SplashScreen(),
      debugShowCheckedModeBanner: false,
      routes: {
        '/dashboard': (_) => DashboardScreen(),
        '/visiteurs': (_) => VisiteursScreen(),
        '/employes': (_) => EmployesScreen(),
        '/visites': (_) => VisitesScreen(),
        '/evenements': (_) => EvenementsScreen(),
        '/scanner': (_) => ScannerScreen(),
      },
    );
  }
} 