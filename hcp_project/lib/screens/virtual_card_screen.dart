import 'package:flutter/material.dart';
import 'package:qr_flutter/qr_flutter.dart';
import '../models/visitor.dart';

class VirtualCardScreen extends StatelessWidget {
  final Visitor visitor;

  const VirtualCardScreen({super.key, required this.visitor});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFF0F0F0), // Light grey background
      appBar: AppBar(
        title: const Text('Carte de Visiteur Virtuelle'),
        backgroundColor: const Color(0xFF5A1F40), // HCP Theme color
      ),
      body: Center(
        child: Padding(
          padding: const EdgeInsets.all(24.0),
          child: Card(
            elevation: 8.0,
            shape: RoundedRectangleBorder(
              borderRadius: BorderRadius.circular(15.0),
            ),
            child: Padding(
              padding: const EdgeInsets.all(20.0),
              child: Column(
                mainAxisSize: MainAxisSize.min,
                children: [
                  // Header with Logo
                  Row(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      Image.asset('assets/images/hcp_logo.png', height: 40),
                      const SizedBox(width: 10),
                      const Text(
                        'HAUT-COMMISSARIAT AU PLAN',
                        style: TextStyle(
                          fontWeight: FontWeight.bold,
                          fontSize: 14,
                        ),
                      ),
                    ],
                  ),
                  const SizedBox(height: 20),
                  const Divider(),
                  const SizedBox(height: 20),
                  // QR Code
                  QrImageView(
                    data: visitor.id, // The QR code will contain the visitor's unique ID
                    version: QrVersions.auto,
                    size: 200.0,
                    gapless: false,
                  ),
                  const SizedBox(height: 25),
                  // Visitor Info
                  Text(
                    visitor.name,
                    style: const TextStyle(
                      fontSize: 24,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                  const SizedBox(height: 8),
                  Text(
                    'Service: ${visitor.service}',
                    style: const TextStyle(
                      fontSize: 16,
                      color: Colors.grey,
                    ),
                  ),
                  const SizedBox(height: 20),
                  const Text(
                    'Veuillez présenter cette carte au personnel de sécurité.',
                    textAlign: TextAlign.center,
                    style: TextStyle(
                      fontSize: 12,
                      fontStyle: FontStyle.italic,
                    ),
                  ),
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }
} 