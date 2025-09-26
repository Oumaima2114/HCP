import 'package:flutter/material.dart';
import 'package:mobile_scanner/mobile_scanner.dart';

class ScanScreen extends StatefulWidget {
  const ScanScreen({super.key});

  @override
  State<ScanScreen> createState() => _ScanScreenState();
}

class _ScanScreenState extends State<ScanScreen> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Scanner le Code QR'),
        backgroundColor: const Color(0xFF5A1F40),
      ),
      body: MobileScanner(
        onDetect: (capture) {
          final List<Barcode> barcodes = capture.barcodes;
          if (barcodes.isNotEmpty) {
            final String visitorId = barcodes.first.rawValue ?? "Code QR invalide";
            _showScanResult(visitorId);
          }
        },
      ),
    );
  }

  void _showScanResult(String visitorId) {
    // Prevent multiple dialogs by popping the current view after scan
    Navigator.pop(context); 

    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        content: Text('Arrivée enregistrée pour le visiteur ID: $visitorId'),
        backgroundColor: Colors.green,
      ),
    );
    // Here you would typically update the visitor's status in your database
  }
} 