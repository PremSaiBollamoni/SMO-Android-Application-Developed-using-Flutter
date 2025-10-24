// lib/worker_screen.dart

import 'dart:convert';
import 'package:flutter/material.dart';
import 'package:http/http.dart' as http;
import 'package:shared_preferences/shared_preferences.dart';

import 'app_config.dart';
import 'login_screen.dart';
import 'models.dart';
import 'qr_scanner_screen.dart';
import 'app_theme.dart';
import 'custom_drawer.dart';
import 'profile_page.dart';
import 'worker_dashboard.dart';
import 'settings_page.dart';

class WorkerScreen extends StatefulWidget {
  final Function(bool)? setDarkMode;
  
  const WorkerScreen({super.key, this.setDarkMode});

  @override
  State<WorkerScreen> createState() => _WorkerScreenState();
}

class _WorkerScreenState extends State<WorkerScreen> {
  final _machineIdController = TextEditingController();
  final _jobIdController = TextEditingController();

  String _employeeName = "Worker";
  bool _isLoading = false;

  @override
  void initState() {
    super.initState();
    _loadEmployeeName();
  }

  Future<void> _loadEmployeeName() async {
    final prefs = await SharedPreferences.getInstance();
    setState(() {
      _employeeName = prefs.getString('EMPLOYEE_NAME') ?? "Worker";
    });
  }

  Future<void> _startQrScanner({required bool isScanningMachineId}) async {
    final scannedValue = await Navigator.of(context).push<String>(
      MaterialPageRoute(builder: (context) => const QRScannerScreen()),
    );

    if (scannedValue != null && mounted) {
      if (isScanningMachineId) {
        _machineIdController.text = scannedValue;
        CustomSnackbar.showSuccess(context, "Machine ID scanned: $scannedValue");
      } else {
        if (_machineIdController.text == scannedValue) {
          CustomSnackbar.showError(context, "Scan again, IDs are the same.");
        } else {
          _jobIdController.text = scannedValue;
          CustomSnackbar.showSuccess(context, "Job ID scanned: $scannedValue");
        }
      }
    } else {
      CustomSnackbar.showInfo(context, "Scan cancelled");
    }
  }

  void _resetFields() {
    _machineIdController.clear();
    _jobIdController.clear();
    CustomSnackbar.showInfo(context, "Fields cleared");
  }

  Future<void> _handleSubmission() async {
    final machineId = _machineIdController.text.trim();
    final jobId = _jobIdController.text.trim();

    if (machineId.isEmpty || jobId.isEmpty) {
      CustomSnackbar.showError(context, "Please fill in all fields.");
      return;
    }

    if (machineId == jobId) {
      CustomSnackbar.showError(context, "Scan again, IDs are the same.");
      _resetFields();
      return;
    }

    setState(() => _isLoading = true);

    try {
      final request = WorkerRequest(
        employeename: _employeeName,
        machineqr: machineId,
        jobqr: jobId,
      );

      final url = Uri.parse('$baseUrl/performbundle');

      final response = await http.post(
        url,
        headers: {'Content-Type': 'application/json'},
        body: jsonEncode(request.toJson()),
      );

      if (response.statusCode == 200 && mounted) {
        CustomSnackbar.showSuccess(context, "Submission Successful!");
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
    _machineIdController.dispose();
    _jobIdController.dispose();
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
          "Worker Section",
          style: Theme.of(context).textTheme.titleLarge?.copyWith(
            color: AppTheme.onPrimary,
          ),
        ),
      ),
      drawer: CustomDrawer(
        userName: _employeeName,
        userEmail: "worker@company.com",
        userIcon: Icons.engineering,
        onHomeTap: () {
          // Already on home page
        },
        onDashboardTap: () {
          Navigator.push(
            context,
            MaterialPageRoute(builder: (context) => const WorkerDashboard()),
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
                role: "Worker Employee",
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
                    const Icon(Icons.engineering, color: AppTheme.primary),
                    const SizedBox(width: 12),
                    Text(
                      "Welcome, $_employeeName!",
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
                  controller: _machineIdController,
                  readOnly: true, // Prevents keyboard input
                  decoration: Theme.of(context).brightness == Brightness.dark 
                      ? AppTheme.darkInputDecoration("Machine ID")
                      : AppTheme.inputDecoration("Machine ID"),
                ),
                const SizedBox(height: 8),
                Align(
                  alignment: Alignment.centerLeft,
                  child: OutlinedButton.icon(
                    onPressed: () => _startQrScanner(isScanningMachineId: true),
                    style: AppTheme.outlinedButtonStyle,
                    icon: const Icon(Icons.qr_code_scanner),
                    label: Text(
                      "Scan Machine ID",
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
                  controller: _jobIdController,
                  readOnly: true, // Prevents keyboard input
                  decoration: Theme.of(context).brightness == Brightness.dark 
                      ? AppTheme.darkInputDecoration("Job ID")
                      : AppTheme.inputDecoration("Job ID"),
                ),
                const SizedBox(height: 8),
                Align(
                  alignment: Alignment.centerLeft,
                  child: OutlinedButton.icon(
                    onPressed: () => _startQrScanner(isScanningMachineId: false),
                    style: AppTheme.outlinedButtonStyle,
                    icon: const Icon(Icons.qr_code_scanner),
                    label: Text(
                      "Scan Job ID",
                      style: Theme.of(context).textTheme.labelLarge?.copyWith(
                        color: Theme.of(context).brightness == Brightness.dark 
                            ? AppTheme.darkOnSurface 
                            : AppTheme.onSurface,
                      ),
                    ),
                  ),
                ),
                const SizedBox(height: 32),

                ElevatedButton(
                  onPressed: _isLoading ? null : _handleSubmission,
                  style: AppTheme.primaryButtonStyle,
                  child: _isLoading
                      ? const SizedBox(height: 20, width: 20, child: CircularProgressIndicator(strokeWidth: 3, color: AppTheme.onPrimary))
                      : Text(
                          "Submit Bundle",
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