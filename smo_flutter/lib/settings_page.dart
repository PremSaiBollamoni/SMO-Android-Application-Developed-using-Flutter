// lib/settings_page.dart
import 'package:flutter/material.dart';
import 'package:shared_preferences/shared_preferences.dart';

import 'app_theme.dart';
import 'login_screen.dart';

class SettingsPage extends StatefulWidget {
  final String role;
  final String employeeName;
  final Function(bool)? setDarkMode;
  
  const SettingsPage({
    super.key, 
    required this.role,
    required this.employeeName,
    this.setDarkMode,
  });

  @override
  State<SettingsPage> createState() => _SettingsPageState();
}

class _SettingsPageState extends State<SettingsPage> {
  // Notification settings
  bool _emailNotifications = true;
  bool _pushNotifications = true;
  bool _smsNotifications = false;
  
  // Appearance settings
  bool _darkMode = false;
  int _selectedTheme = 0; // 0: System, 1: Light, 2: Dark
  
  // Security settings
  bool _biometricAuth = false;
  bool _faceId = false;
  
  // Preferences
  bool _autoRefresh = true;
  int _refreshInterval = 2; // minutes

  @override
  void initState() {
    super.initState();
    _loadSettings();
  }

  Future<void> _loadSettings() async {
    final prefs = await SharedPreferences.getInstance();
    
    setState(() {
      _emailNotifications = prefs.getBool('email_notifications') ?? true;
      _pushNotifications = prefs.getBool('push_notifications') ?? true;
      _smsNotifications = prefs.getBool('sms_notifications') ?? false;
      _darkMode = prefs.getBool('dark_mode') ?? false;
      _selectedTheme = prefs.getInt('selected_theme') ?? 0;
      _biometricAuth = prefs.getBool('biometric_auth') ?? false;
      _faceId = prefs.getBool('face_id') ?? false;
      _autoRefresh = prefs.getBool('auto_refresh') ?? true;
      _refreshInterval = prefs.getInt('refresh_interval') ?? 2;
    });
  }

  Future<void> _saveSettings() async {
    final prefs = await SharedPreferences.getInstance();
    
    await prefs.setBool('email_notifications', _emailNotifications);
    await prefs.setBool('push_notifications', _pushNotifications);
    await prefs.setBool('sms_notifications', _smsNotifications);
    await prefs.setBool('dark_mode', _darkMode);
    await prefs.setInt('selected_theme', _selectedTheme);
    await prefs.setBool('biometric_auth', _biometricAuth);
    await prefs.setBool('face_id', _faceId);
    await prefs.setBool('auto_refresh', _autoRefresh);
    await prefs.setInt('refresh_interval', _refreshInterval);
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text("Settings"),
        backgroundColor: AppTheme.primary,
        foregroundColor: AppTheme.onPrimary,
        elevation: 0,
      ),
      body: SingleChildScrollView(
        child: Padding(
          padding: const EdgeInsets.all(16.0),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              // User Info Card
              Container(
                decoration: Theme.of(context).brightness == Brightness.dark 
                    ? AppTheme.darkCardDecoration 
                    : AppTheme.cardDecoration,
                padding: const EdgeInsets.all(20),
                margin: const EdgeInsets.only(bottom: 20),
                child: Row(
                  children: [
                    CircleAvatar(
                      radius: 30,
                      backgroundColor: AppTheme.primary.withOpacity(0.1),
                      child: Icon(
                        _getRoleIcon(),
                        color: AppTheme.primary,
                        size: 30,
                      ),
                    ),
                    const SizedBox(width: 16),
                    Expanded(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(
                            widget.employeeName,
                            style: Theme.of(context).textTheme.headlineSmall?.copyWith(
                              fontWeight: FontWeight.w600,
                            ),
                          ),
                          const SizedBox(height: 4),
                          Text(
                            widget.role,
                            style: Theme.of(context).textTheme.bodyMedium?.copyWith(
                              color: Theme.of(context).brightness == Brightness.dark 
                                  ? AppTheme.darkOnSurfaceVariant 
                                  : AppTheme.onSurfaceVariant,
                            ),
                          ),
                        ],
                      ),
                    ),
                  ],
                ),
              ),
              
              // Notifications Section
              Text(
                "Notifications",
                style: Theme.of(context).textTheme.titleLarge?.copyWith(
                  fontWeight: FontWeight.w600,
                  color: Theme.of(context).brightness == Brightness.dark 
                      ? AppTheme.darkOnSurface 
                      : AppTheme.onSurface,
                ),
              ),
              const SizedBox(height: 16),
              Container(
                decoration: Theme.of(context).brightness == Brightness.dark 
                    ? AppTheme.darkCardDecoration 
                    : AppTheme.cardDecoration,
                child: Column(
                  children: [
                    _buildSwitchListTile(
                      "Email Notifications",
                      "Receive email updates",
                      _emailNotifications,
                      (value) {
                        setState(() {
                          _emailNotifications = value;
                        });
                        _saveSettings();
                      },
                    ),
                    const Divider(height: 1, indent: 16, endIndent: 16),
                    _buildSwitchListTile(
                      "Push Notifications",
                      "Receive push notifications",
                      _pushNotifications,
                      (value) {
                        setState(() {
                          _pushNotifications = value;
                        });
                        _saveSettings();
                      },
                    ),
                    const Divider(height: 1, indent: 16, endIndent: 16),
                    _buildSwitchListTile(
                      "SMS Notifications",
                      "Receive SMS alerts",
                      _smsNotifications,
                      (value) {
                        setState(() {
                          _smsNotifications = value;
                        });
                        _saveSettings();
                      },
                    ),
                  ],
                ),
              ),
              
              const SizedBox(height: 24),
              
              // Appearance Section
              Text(
                "Appearance",
                style: Theme.of(context).textTheme.titleLarge?.copyWith(
                  fontWeight: FontWeight.w600,
                  color: Theme.of(context).brightness == Brightness.dark 
                      ? AppTheme.darkOnSurface 
                      : AppTheme.onSurface,
                ),
              ),
              const SizedBox(height: 16),
              Container(
                decoration: Theme.of(context).brightness == Brightness.dark 
                    ? AppTheme.darkCardDecoration 
                    : AppTheme.cardDecoration,
                child: Column(
                  children: [
                    _buildSwitchListTile(
                      "Dark Mode",
                      "Enable dark theme",
                      _darkMode,
                      (value) {
                        setState(() {
                          _darkMode = value;
                        });
                        _saveSettings();
                        // Apply theme change
                        _applyThemeChange(value);
                      },
                    ),
                    const Divider(height: 1, indent: 16, endIndent: 16),
                    ListTile(
                      title: Text(
                        "Theme",
                        style: Theme.of(context).textTheme.titleMedium?.copyWith(
                          color: Theme.of(context).brightness == Brightness.dark 
                              ? AppTheme.darkOnSurface 
                              : AppTheme.onSurface,
                        ),
                      ),
                      subtitle: Text(
                        _getThemeDescription(),
                        style: Theme.of(context).textTheme.bodyMedium?.copyWith(
                          color: Theme.of(context).brightness == Brightness.dark 
                              ? AppTheme.darkOnSurfaceVariant 
                              : AppTheme.onSurfaceVariant,
                        ),
                      ),
                      trailing: DropdownButton<int>(
                        value: _selectedTheme,
                        items: const [
                          DropdownMenuItem(
                            value: 0,
                            child: Text("System Default"),
                          ),
                          DropdownMenuItem(
                            value: 1,
                            child: Text("Light"),
                          ),
                          DropdownMenuItem(
                            value: 2,
                            child: Text("Dark"),
                          ),
                        ],
                        onChanged: (value) {
                          if (value != null) {
                            setState(() {
                              _selectedTheme = value;
                              // If theme is set to dark, enable dark mode
                              if (value == 2) {
                                _darkMode = true;
                              } else if (value == 1) {
                                _darkMode = false;
                              }
                            });
                            _saveSettings();
                            // Apply theme change
                            _applyThemeChange(_darkMode);
                          }
                        },
                      ),
                    ),
                  ],
                ),
              ),
              
              const SizedBox(height: 24),
              
              // Security Section
              Text(
                "Security",
                style: Theme.of(context).textTheme.titleLarge?.copyWith(
                  fontWeight: FontWeight.w600,
                  color: Theme.of(context).brightness == Brightness.dark 
                      ? AppTheme.darkOnSurface 
                      : AppTheme.onSurface,
                ),
              ),
              const SizedBox(height: 16),
              Container(
                decoration: Theme.of(context).brightness == Brightness.dark 
                    ? AppTheme.darkCardDecoration 
                    : AppTheme.cardDecoration,
                child: Column(
                  children: [
                    _buildSwitchListTile(
                      "Biometric Authentication",
                      "Use fingerprint or face unlock",
                      _biometricAuth,
                      (value) {
                        setState(() {
                          _biometricAuth = value;
                        });
                        _saveSettings();
                      },
                    ),
                    const Divider(height: 1, indent: 16, endIndent: 16),
                    _buildSwitchListTile(
                      "Face ID",
                      "Use face recognition",
                      _faceId,
                      (value) {
                        setState(() {
                          _faceId = value;
                        });
                        _saveSettings();
                      },
                    ),
                  ],
                ),
              ),
              
              const SizedBox(height: 24),
              
              // Preferences Section
              Text(
                "Preferences",
                style: Theme.of(context).textTheme.titleLarge?.copyWith(
                  fontWeight: FontWeight.w600,
                  color: Theme.of(context).brightness == Brightness.dark 
                      ? AppTheme.darkOnSurface 
                      : AppTheme.onSurface,
                ),
              ),
              const SizedBox(height: 16),
              Container(
                decoration: Theme.of(context).brightness == Brightness.dark 
                    ? AppTheme.darkCardDecoration 
                    : AppTheme.cardDecoration,
                child: Column(
                  children: [
                    _buildSwitchListTile(
                      "Auto Refresh",
                      "Automatically refresh data",
                      _autoRefresh,
                      (value) {
                        setState(() {
                          _autoRefresh = value;
                        });
                        _saveSettings();
                      },
                    ),
                    const Divider(height: 1, indent: 16, endIndent: 16),
                    ListTile(
                      title: Text(
                        "Refresh Interval",
                        style: Theme.of(context).textTheme.titleMedium?.copyWith(
                          color: Theme.of(context).brightness == Brightness.dark 
                              ? AppTheme.darkOnSurface 
                              : AppTheme.onSurface,
                        ),
                      ),
                      subtitle: Text(
                        "$_refreshInterval minutes",
                        style: Theme.of(context).textTheme.bodyMedium?.copyWith(
                          color: Theme.of(context).brightness == Brightness.dark 
                              ? AppTheme.darkOnSurfaceVariant 
                              : AppTheme.onSurfaceVariant,
                        ),
                      ),
                      trailing: DropdownButton<int>(
                        value: _refreshInterval,
                        items: const [
                          DropdownMenuItem(value: 1, child: Text("1 min")),
                          DropdownMenuItem(value: 2, child: Text("2 min")),
                          DropdownMenuItem(value: 5, child: Text("5 min")),
                          DropdownMenuItem(value: 10, child: Text("10 min")),
                          DropdownMenuItem(value: 15, child: Text("15 min")),
                        ],
                        onChanged: (value) {
                          if (value != null) {
                            setState(() {
                              _refreshInterval = value;
                            });
                            _saveSettings();
                          }
                        },
                      ),
                    ),
                  ],
                ),
              ),
              
              const SizedBox(height: 24),
              
              // Account Actions
              Text(
                "Account",
                style: Theme.of(context).textTheme.titleLarge?.copyWith(
                  fontWeight: FontWeight.w600,
                  color: Theme.of(context).brightness == Brightness.dark 
                      ? AppTheme.darkOnSurface 
                      : AppTheme.onSurface,
                ),
              ),
              const SizedBox(height: 16),
              Container(
                decoration: Theme.of(context).brightness == Brightness.dark 
                    ? AppTheme.darkCardDecoration 
                    : AppTheme.cardDecoration,
                child: Column(
                  children: [
                    ListTile(
                      leading: Container(
                        padding: const EdgeInsets.all(8),
                        decoration: BoxDecoration(
                          color: AppTheme.primary.withOpacity(0.1),
                          borderRadius: BorderRadius.circular(8),
                        ),
                        child: const Icon(
                          Icons.lock,
                          color: AppTheme.primary,
                        ),
                      ),
                      title: Text(
                        "Change Password",
                        style: Theme.of(context).textTheme.titleMedium?.copyWith(
                          color: Theme.of(context).brightness == Brightness.dark 
                              ? AppTheme.darkOnSurface 
                              : AppTheme.onSurface,
                        ),
                      ),
                      trailing: const Icon(Icons.arrow_forward_ios, size: 16),
                      onTap: () {
                        CustomSnackbar.showInfo(
                          context, 
                          "Change password feature coming soon!"
                        );
                      },
                    ),
                    const Divider(height: 1, indent: 16, endIndent: 16),
                    ListTile(
                      leading: Container(
                        padding: const EdgeInsets.all(8),
                        decoration: BoxDecoration(
                          color: AppTheme.error.withOpacity(0.1),
                          borderRadius: BorderRadius.circular(8),
                        ),
                        child: const Icon(
                          Icons.logout,
                          color: AppTheme.error,
                        ),
                      ),
                      title: Text(
                        "Logout",
                        style: Theme.of(context).textTheme.titleMedium?.copyWith(
                          color: Theme.of(context).brightness == Brightness.dark 
                              ? AppTheme.darkOnSurface 
                              : AppTheme.onSurface,
                          fontWeight: FontWeight.w600,
                        ),
                      ),
                      onTap: _showLogoutConfirmation,
                    ),
                  ],
                ),
              ),
              
              const SizedBox(height: 24),
              
              // App Information
              Container(
                decoration: Theme.of(context).brightness == Brightness.dark 
                    ? AppTheme.darkCardDecoration 
                    : AppTheme.cardDecoration,
                padding: const EdgeInsets.all(20),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      "SMO System",
                      style: Theme.of(context).textTheme.headlineSmall?.copyWith(
                        fontWeight: FontWeight.w600,
                        color: Theme.of(context).brightness == Brightness.dark 
                            ? AppTheme.darkOnSurface 
                            : AppTheme.onSurface,
                      ),
                    ),
                    const SizedBox(height: 8),
                    Text(
                      "Version 1.0.0",
                      style: Theme.of(context).textTheme.bodyMedium?.copyWith(
                        color: Theme.of(context).brightness == Brightness.dark 
                            ? AppTheme.darkOnSurfaceVariant 
                            : AppTheme.onSurfaceVariant,
                      ),
                    ),
                    const SizedBox(height: 16),
                    Text(
                      "Sewing Machine Operations",
                      style: Theme.of(context).textTheme.bodySmall?.copyWith(
                        color: Theme.of(context).brightness == Brightness.dark 
                            ? AppTheme.darkOnSurfaceVariant 
                            : AppTheme.onSurfaceVariant,
                      ),
                    ),
                  ],
                ),
              ),
              
              const SizedBox(height: 24),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildSwitchListTile(
    String title,
    String subtitle,
    bool value,
    Function(bool) onChanged,
  ) {
    return SwitchListTile(
      title: Text(
        title,
        style: Theme.of(context).textTheme.titleMedium?.copyWith(
          color: Theme.of(context).brightness == Brightness.dark 
              ? AppTheme.darkOnSurface 
              : AppTheme.onSurface,
        ),
      ),
      subtitle: Text(
        subtitle,
        style: Theme.of(context).textTheme.bodyMedium?.copyWith(
          color: Theme.of(context).brightness == Brightness.dark 
              ? AppTheme.darkOnSurfaceVariant 
              : AppTheme.onSurfaceVariant,
        ),
      ),
      value: value,
      onChanged: onChanged,
      activeColor: AppTheme.primary,
    );
  }

  IconData _getRoleIcon() {
    switch (widget.role.toLowerCase()) {
      case 'floormanager':
        return Icons.person;
      case 'workeremployee':
        return Icons.engineering;
      case 'cutteremployee':
        return Icons.content_cut;
      default:
        return Icons.person;
    }
  }

  String _getThemeDescription() {
    switch (_selectedTheme) {
      case 0:
        return "Follow system theme";
      case 1:
        return "Light theme";
      case 2:
        return "Dark theme";
      default:
        return "System default";
    }
  }

  void _applyThemeChange(bool isDarkMode) {
    // Call the setDarkMode function from the main app
    widget.setDarkMode?.call(isDarkMode);
    
    if (mounted) {
      CustomSnackbar.showSuccess(
        context, 
        isDarkMode ? "Dark mode enabled" : "Light mode enabled"
      );
    }
  }

  void _showLogoutConfirmation() {
    showDialog(
      context: context,
      builder: (BuildContext context) {
        return AlertDialog(
          title: Text(
            "Logout",
            style: Theme.of(context).textTheme.headlineSmall?.copyWith(
              fontWeight: FontWeight.w600,
              color: Theme.of(context).brightness == Brightness.dark 
                  ? AppTheme.darkOnSurface 
                  : AppTheme.onSurface,
            ),
          ),
          content: Text(
            "Are you sure you want to logout from your account?",
            style: Theme.of(context).textTheme.bodyMedium?.copyWith(
              color: Theme.of(context).brightness == Brightness.dark 
                  ? AppTheme.darkOnSurface 
                  : AppTheme.onSurface,
            ),
          ),
          actions: [
            TextButton(
              onPressed: () {
                Navigator.of(context).pop();
              },
              child: Text(
                "Cancel",
                style: Theme.of(context).textTheme.bodyMedium?.copyWith(
                  color: Theme.of(context).brightness == Brightness.dark 
                      ? AppTheme.darkOnSurface 
                      : AppTheme.onSurface,
                ),
              ),
            ),
            ElevatedButton(
              onPressed: () {
                Navigator.of(context).pop();
                _logout();
              },
              style: ElevatedButton.styleFrom(
                backgroundColor: AppTheme.error,
                foregroundColor: AppTheme.onPrimary,
              ),
              child: Text(
                "Logout",
                style: Theme.of(context).textTheme.labelLarge?.copyWith(
                  color: AppTheme.onPrimary,
                ),
              ),
            ),
          ],
        );
      },
    );
  }

  Future<void> _logout() async {
    final prefs = await SharedPreferences.getInstance();
    await prefs.clear();
    
    if (mounted) {
      Navigator.of(context).pushAndRemoveUntil(
        MaterialPageRoute(builder: (context) => const LoginScreen()),
        (Route<dynamic> route) => false,
      );
    }
  }
}