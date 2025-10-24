// lib/qr_scanner_screen.dart

import 'package:flutter/material.dart';
import 'package:mobile_scanner/mobile_scanner.dart';
import 'app_theme.dart';

class QRScannerScreen extends StatefulWidget {
  const QRScannerScreen({super.key});

  @override
  State<QRScannerScreen> createState() => _QRScannerScreenState();
}

class _QRScannerScreenState extends State<QRScannerScreen> {
  // 1. Create a camera controller
  final MobileScannerController _cameraController = MobileScannerController();
  bool _isScanCompleted = false;

  // 2. Add the dispose method to clean up the controller
  @override
  void dispose() {
    _cameraController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text(
          'Scan QR Code',
          style: Theme.of(context).textTheme.titleLarge?.copyWith(
            color: AppTheme.onPrimary,
          ),
        ),
        backgroundColor: AppTheme.primary,
        foregroundColor: AppTheme.onPrimary,
      ),
      body: Stack(
        children: [
          MobileScanner(
            // 3. Assign the controller to the scanner
            controller: _cameraController,
            onDetect: (capture) {
              if (!_isScanCompleted) {
                setState(() {
                  _isScanCompleted = true;
                });

                final String? scannedValue = capture.barcodes.first.rawValue;

                if (scannedValue != null) {
                  // 4. Stop the camera BEFORE navigating back
                  _cameraController.stop();
                  Navigator.of(context).pop(scannedValue);
                }
              }
            },
          ),
          // Scanner overlay for better UX
          Center(
            child: Container(
              width: 250,
              height: 250,
              decoration: BoxDecoration(
                border: Border.all(color: AppTheme.secondary, width: 3),
                borderRadius: BorderRadius.circular(16),
              ),
              child: Icon(
                Icons.qr_code_scanner,
                color: Theme.of(context).brightness == Brightness.dark 
                    ? Colors.white 
                    : Colors.black,
                size: 64,
              ),
            ),
          ),
        ],
      ),
    );
  }
}