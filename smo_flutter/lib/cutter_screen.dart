// lib/cutter_screen.dart

import 'dart:convert';
import 'package:flutter/material.dart';
import 'package:http/http.dart' as http;
import 'package:shared_preferences/shared_preferences.dart';

import 'models.dart';
import 'qr_scanner_screen.dart';
import 'login_screen.dart';
import 'app_config.dart';
import 'app_theme.dart';
import 'custom_drawer.dart';
import 'profile_page.dart';
import 'cutter_dashboard.dart';
import 'settings_page.dart';

class CutterScreen extends StatefulWidget {
  final Function(bool)? setDarkMode;
  
  const CutterScreen({super.key, this.setDarkMode});

  @override
  State<CutterScreen> createState() => _CutterScreenState();
}

class _CutterScreenState extends State<CutterScreen> {
  final _qridController = TextEditingController();
  final _typeController = TextEditingController();
  final _sizeController = TextEditingController();
  final _quantityController = TextEditingController();

  bool _isLoading = false;
  String _employeeName = "Cutter Employee";

  @override
  void initState() {
    super.initState();
    _loadEmployeeName();
  }

  Future<void> _loadEmployeeName() async {
    final prefs = await SharedPreferences.getInstance();
    setState(() {
      _employeeName = prefs.getString('EMPLOYEE_NAME') ?? 'Cutter Employee';
    });
  }

  void _resetFields() {
    _qridController.clear();
    _typeController.clear();
    _sizeController.clear();
    _quantityController.clear();
    CustomSnackbar.showInfo(context, "Fields reset");
  }

  Future<void> _scanQrCode() async {
    final scannedValue = await Navigator.of(context).push<String>(
      MaterialPageRoute(builder: (context) => const QRScannerScreen()),
    );

    if (scannedValue != null && mounted) {
      setState(() {
        _qridController.text = scannedValue;
      });
      CustomSnackbar.showSuccess(context, "QR Code scanned successfully");
    } else {
      CustomSnackbar.showInfo(context, "Scan cancelled");
    }
  }

  Future<void> _performSubmission() async {
    final qrid = _qridController.text.trim();
    final type = _typeController.text.trim();
    final size = _sizeController.text.trim();
    final quantityText = _quantityController.text.trim();

    if (qrid.isEmpty || type.isEmpty || size.isEmpty || quantityText.isEmpty) {
      CustomSnackbar.showError(context, "Please fill in all fields");
      return;
    }

    final int? quantity = int.tryParse(quantityText);
    if (quantity == null) {
      CustomSnackbar.showError(context, "Please enter a valid quantity");
      return;
    }

    setState(() => _isLoading = true);

    try {
      final request = CuttingRequest(qrid: qrid, type: type, size: size, quantity: quantity);
      final url = Uri.parse('$baseUrl/setbundle');

      final response = await http.post(
        url,
        headers: {'Content-Type': 'application/json'},
        body: jsonEncode(request.toJson()),
      );

      if (response.statusCode == 200 && mounted) {
        CustomSnackbar.showSuccess(context, "Successfully Submitted");
        _resetFields();
      } else {
        CustomSnackbar.showError(context, "Submission failed: ${response.body}");
      }
    } catch (e) {
      CustomSnackbar.showError(context, "An error occurred: $e");
    } finally {
      if (mounted) {
        setState(() => _isLoading = false);
      }
    }
  }

  @override
  void dispose() {
    _qridController.dispose();
    _typeController.dispose();
    _sizeController.dispose();
    _quantityController.dispose();
    super.dispose();
  }


  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Theme.of(context).brightness == Brightness.dark 
          ? AppTheme.darkBackground 
          : AppTheme.background,
      appBar: AppBar(
        backgroundColor: AppTheme.primary,
        foregroundColor: AppTheme.onPrimary,
        elevation: 0,
        title: Text(
          "Cutting Section",
          style: Theme.of(context).textTheme.titleLarge?.copyWith(
            color: AppTheme.onPrimary,
          ),
        ),
      ),
      drawer: CustomDrawer(
        userName: _employeeName,
        userEmail: "cutter@company.com",
        userIcon: Icons.content_cut,
        onHomeTap: () {
          // Already on home page
        },
        onDashboardTap: () {
          Navigator.push(
            context,
            MaterialPageRoute(builder: (context) => const CutterDashboard()),
          );
        },
        onProfileTap: () {
          Navigator.push(
            context,
            MaterialPageRoute(builder: (context) => const ProfilePage()),
          );
        },
        onSettingsTap: () {
          Navigator.push(
            context,
            MaterialPageRoute(
              builder: (context) => SettingsPage(
                role: "Cutter Employee",
                employeeName: _employeeName,
                setDarkMode: widget.setDarkMode, // Pass the setDarkMode function
              ),
            ),
          );
        },
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(16.0),
        child: Container(
          decoration: Theme.of(context).brightness == Brightness.dark 
              ? AppTheme.darkCardDecoration 
              : AppTheme.cardDecoration,
          child: Padding(
            padding: const EdgeInsets.all(24.0),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.stretch,
              children: [
                Row(
                  children: [
                    const Icon(Icons.content_cut, color: AppTheme.primary),
                    const SizedBox(width: 12),
                    Text(
                      "Cutting Details",
                      style: AppTheme.headlineSmall.copyWith(
                        color: Theme.of(context).brightness == Brightness.dark 
                            ? AppTheme.darkOnSurface 
                            : AppTheme.onSurface,
                        fontWeight: FontWeight.w600,
                      ),
                    ),
                  ],
                ),
                const SizedBox(height: 24),
                TextFormField(
                  controller: _qridController,
                  readOnly: true, // This makes the field non-editable
                  keyboardType: TextInputType.number,
                  decoration: Theme.of(context).brightness == Brightness.dark 
                      ? AppTheme.darkInputDecoration("QR ID")
                      : AppTheme.inputDecoration("QR ID"),
                ),
                const SizedBox(height: 8),
                Align(
                  alignment: Alignment.centerLeft,
                  child: OutlinedButton.icon(
                    onPressed: _scanQrCode,
                    style: AppTheme.outlinedButtonStyle,
                    icon: const Icon(Icons.qr_code_scanner),
                    label: Text(
                      "Scan QR Code",
                      style: Theme.of(context).textTheme.labelLarge?.copyWith(
                        color: Theme.of(context).brightness == Brightness.dark 
                            ? AppTheme.darkOnSurface 
                            : AppTheme.onSurface,
                      ),
                    ),
                  ),
                ),
                const SizedBox(height: 16),
                TextFormField(
                  controller: _typeController,
                  decoration: Theme.of(context).brightness == Brightness.dark 
                      ? AppTheme.darkInputDecoration("Type")
                      : AppTheme.inputDecoration("Type"),
                ),
                const SizedBox(height: 16),
                TextFormField(
                  controller: _sizeController,
                  decoration: Theme.of(context).brightness == Brightness.dark 
                      ? AppTheme.darkInputDecoration("Size")
                      : AppTheme.inputDecoration("Size"),
                ),
                const SizedBox(height: 16),
                TextFormField(
                  controller: _quantityController,
                  keyboardType: TextInputType.number,
                  decoration: Theme.of(context).brightness == Brightness.dark 
                      ? AppTheme.darkInputDecoration("Quantity")
                      : AppTheme.inputDecoration("Quantity"),
                ),
                const SizedBox(height: 32),
                ElevatedButton(
                  onPressed: _isLoading ? null : _performSubmission,
                  style: AppTheme.primaryButtonStyle,
                  child: _isLoading
                      ? const SizedBox(
                          height: 20,
                          width: 20,
                          child: CircularProgressIndicator(
                            strokeWidth: 3,
                            color: AppTheme.onPrimary,
                          ),
                        )
                      : Text(
                          "Submit Cutting Details",
                          style: Theme.of(context).textTheme.labelLarge?.copyWith(
                            color: AppTheme.onPrimary,
                          ),
                        ),
                ),
                const SizedBox(height: 12),
                ElevatedButton(
                  onPressed: _resetFields,
                  style: AppTheme.secondaryButtonStyle,
                  child: Text(
                    "Reset Fields",
                    style: Theme.of(context).textTheme.labelLarge?.copyWith(
                      color: AppTheme.onPrimary,
                    ),
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}