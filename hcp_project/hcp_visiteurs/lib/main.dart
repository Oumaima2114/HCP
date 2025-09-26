import 'package:flutter/material.dart';
import 'package:firebase_core/firebase_core.dart'; // ✅ Firebase core

import 'screens/splash_screen.dart';
import 'screens/dashboard_screen.dart';
import 'screens/visiteurs_screen.dart';
import 'screens/employes_screen.dart';
import 'screens/visites_screen.dart';
import 'screens/evenements_screen.dart';
import 'screens/scanner_screen.dart';

void main() async {
  WidgetsFlutterBinding.ensureInitialized(); // 🔁 nécessaire avant Firebase.init
  await Firebase.initializeApp(); // ✅ Initialise Firebase
  runApp(MyApp());
}

class MyApp extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Gestion des visiteurs',
      theme: ThemeData(
        primarySwatch: Colors.deepPurple,
      ),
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
