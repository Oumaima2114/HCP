import 'package:flutter/material.dart';
import 'package:mobile_scanner/mobile_scanner.dart';

class ScannerScreen extends StatelessWidget {
  const ScannerScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Scanner le Code QR'),
        flexibleSpace: Container(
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
        ),
      ),
      body: MobileScanner(
        onDetect: (capture) {
          final List<Barcode> barcodes = capture.barcodes;
          if (barcodes.isNotEmpty) {
            final String? visitorId = barcodes.first.rawValue;
            if (visitorId != null && visitorId.isNotEmpty) {
              // Pop the screen and return the scanned ID as a result.
              Navigator.pop(context, visitorId);
            }
          }
        },
      ),
    );
  }
} 