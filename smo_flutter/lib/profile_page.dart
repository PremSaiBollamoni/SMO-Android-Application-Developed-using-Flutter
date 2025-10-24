// lib/profile_page.dart
import 'package:flutter/material.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'login_screen.dart';
import 'app_theme.dart';

class ProfilePage extends StatefulWidget {
  const ProfilePage({super.key});

  @override
  State<ProfilePage> createState() => _ProfilePageState();
}

class _ProfilePageState extends State<ProfilePage> {
  String _employeeName = "Employee";
  String _role = "Role";
  String _employeeId = "N/A";
  bool _isLoading = true;

  @override
  void initState() {
    super.initState();
    _loadUserData();
  }

  Future<void> _loadUserData() async {
    try {
      final prefs = await SharedPreferences.getInstance();
      final employeeName = prefs.getString('EMPLOYEE_NAME') ?? 'Employee';
      final role = prefs.getString('ROLE') ?? 'Role';
      
      setState(() {
        _employeeName = employeeName;
        _role = role;
        _employeeId = employeeName.isNotEmpty ? employeeName.substring(0, 2).toUpperCase() : 'N/A';
        _isLoading = false;
      });
    } catch (e) {
      if (mounted) {
        CustomSnackbar.showError(context, "Failed to load profile data");
        setState(() {
          _isLoading = false;
        });
      }
    }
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

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text("Profile"),
        backgroundColor: AppTheme.primary,
        foregroundColor: AppTheme.onPrimary,
        elevation: 0,
      ),
      body: _isLoading
          ? const Center(child: CircularProgressIndicator())
          : SingleChildScrollView(
              child: Column(
                children: [
                  // Profile Header with Avatar
                  Container(
                    width: double.infinity,
                    padding: const EdgeInsets.all(24),
                    decoration: BoxDecoration(
                      gradient: LinearGradient(
                        colors: [AppTheme.primary, AppTheme.primaryVariant],
                        begin: Alignment.topLeft,
                        end: Alignment.bottomRight,
                      ),
                    ),
                    child: Column(
                      children: [
                        Stack(
                          alignment: Alignment.bottomRight,
                          children: [
                            CircleAvatar(
                              radius: 50,
                              backgroundColor: AppTheme.onPrimary,
                              child: CircleAvatar(
                                radius: 48,
                                backgroundColor: AppTheme.primary.withOpacity(0.1),
                                child: Text(
                                  _employeeId,
                                  style: AppTheme.displayMedium.copyWith(
                                    color: AppTheme.onPrimary,
                                    fontWeight: FontWeight.bold,
                                  ),
                                ),
                              ),
                            ),
                            Container(
                              padding: const EdgeInsets.all(4),
                              decoration: const BoxDecoration(
                                color: AppTheme.secondary,
                                shape: BoxShape.circle,
                              ),
                              child: const Icon(
                                Icons.verified,
                                color: AppTheme.onPrimary,
                                size: 20,
                              ),
                            ),
                          ],
                        ),
                        const SizedBox(height: 16),
                        Text(
                          _employeeName,
                          style: AppTheme.headlineSmall.copyWith(
                            color: AppTheme.onPrimary,
                            fontWeight: FontWeight.w600,
                          ),
                        ),
                        const SizedBox(height: 8),
                        Container(
                          padding: const EdgeInsets.symmetric(
                              horizontal: 12, vertical: 6),
                          decoration: BoxDecoration(
                            color: AppTheme.onPrimary.withOpacity(0.2),
                            borderRadius: BorderRadius.circular(20),
                          ),
                          child: Text(
                            _role,
                            style: AppTheme.titleMedium.copyWith(
                              color: AppTheme.onPrimary,
                            ),
                          ),
                        ),
                      ],
                    ),
                  ),
                  
                  const SizedBox(height: 24),
                  
                  // Profile Information Cards
                  Padding(
                    padding: const EdgeInsets.symmetric(horizontal: 16),
                    child: Column(
                      children: [
                        // Personal Information Card
                        Container(
                          decoration: Theme.of(context).brightness == Brightness.dark 
                              ? AppTheme.darkCardDecoration 
                              : AppTheme.cardDecoration,
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Padding(
                                padding: const EdgeInsets.all(16),
                                child: Row(
                                  children: [
                                    Container(
                                      padding: const EdgeInsets.all(8),
                                      decoration: BoxDecoration(
                                        color: AppTheme.primary.withOpacity(0.1),
                                        borderRadius: BorderRadius.circular(8),
                                      ),
                                      child: const Icon(
                                        Icons.person,
                                        color: AppTheme.primary,
                                      ),
                                    ),
                                    const SizedBox(width: 12),
                                    Text(
                                      "Personal Information",
                                      style: AppTheme.titleLarge.copyWith(
                                        fontWeight: FontWeight.w600,
                                        color: Theme.of(context).brightness == Brightness.dark 
                                            ? AppTheme.darkOnSurface 
                                            : AppTheme.onSurface,
                                      ),
                                    ),
                                  ],
                                ),
                              ),
                              const Divider(height: 1),
                              Padding(
                                padding: const EdgeInsets.all(16),
                                child: Column(
                                  children: [
                                    _buildInfoRow("Full Name", _employeeName),
                                    const SizedBox(height: 16),
                                    _buildInfoRow("Employee ID", _employeeId),
                                    const SizedBox(height: 16),
                                    _buildInfoRow("Role", _role),
                                  ],
                                ),
                              ),
                            ],
                          ),
                        ),
                        
                        const SizedBox(height: 16),
                        
                        // Account Settings Card
                        Container(
                          decoration: Theme.of(context).brightness == Brightness.dark 
                              ? AppTheme.darkCardDecoration 
                              : AppTheme.cardDecoration,
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Padding(
                                padding: const EdgeInsets.all(16),
                                child: Row(
                                  children: [
                                    Container(
                                      padding: const EdgeInsets.all(8),
                                      decoration: BoxDecoration(
                                        color: AppTheme.secondary.withOpacity(0.1),
                                        borderRadius: BorderRadius.circular(8),
                                      ),
                                      child: const Icon(
                                        Icons.settings,
                                        color: AppTheme.secondary,
                                      ),
                                    ),
                                    const SizedBox(width: 12),
                                    Text(
                                      "Account Settings",
                                      style: AppTheme.titleLarge.copyWith(
                                        fontWeight: FontWeight.w600,
                                        color: Theme.of(context).brightness == Brightness.dark 
                                            ? AppTheme.darkOnSurface 
                                            : AppTheme.onSurface,
                                      ),
                                    ),
                                  ],
                                ),
                              ),
                              const Divider(height: 1),
                              ListTile(
                                leading: Container(
                                  padding: const EdgeInsets.all(8),
                                  decoration: BoxDecoration(
                                    color: AppTheme.tertiary.withOpacity(0.1),
                                    borderRadius: BorderRadius.circular(8),
                                  ),
                                  child: const Icon(
                                    Icons.lock,
                                    color: AppTheme.tertiary,
                                  ),
                                ),
                                title: Text(
                                  "Change Password",
                                  style: AppTheme.titleMedium.copyWith(
                                    color: Theme.of(context).brightness == Brightness.dark 
                                        ? AppTheme.darkOnSurface 
                                        : AppTheme.onSurface,
                                  ),
                                ),
                                trailing: const Icon(Icons.arrow_forward_ios, size: 16),
                                onTap: () {
                                  CustomSnackbar.showInfo(
                                      context, "Change password feature coming soon!");
                                },
                              ),
                              const Divider(height: 1, indent: 16, endIndent: 16),
                              ListTile(
                                leading: Container(
                                  padding: const EdgeInsets.all(8),
                                  decoration: BoxDecoration(
                                    color: AppTheme.primary.withOpacity(0.1),
                                    borderRadius: BorderRadius.circular(8),
                                  ),
                                  child: const Icon(
                                    Icons.notifications,
                                    color: AppTheme.primary,
                                  ),
                                ),
                                title: Text(
                                  "Notifications",
                                  style: AppTheme.titleMedium.copyWith(
                                    color: Theme.of(context).brightness == Brightness.dark 
                                        ? AppTheme.darkOnSurface 
                                        : AppTheme.onSurface,
                                  ),
                                ),
                                trailing: const Icon(Icons.arrow_forward_ios, size: 16),
                                onTap: () {
                                  CustomSnackbar.showInfo(
                                      context, "Notifications settings coming soon!");
                                },
                              ),
                            ],
                          ),
                        ),
                        
                        const SizedBox(height: 16),
                        
                        // Support Card
                        Container(
                          decoration: Theme.of(context).brightness == Brightness.dark 
                              ? AppTheme.darkCardDecoration 
                              : AppTheme.cardDecoration,
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Padding(
                                padding: const EdgeInsets.all(16),
                                child: Row(
                                  children: [
                                    Container(
                                      padding: const EdgeInsets.all(8),
                                      decoration: BoxDecoration(
                                        color: AppTheme.tertiary.withOpacity(0.1),
                                        borderRadius: BorderRadius.circular(8),
                                      ),
                                      child: const Icon(
                                        Icons.help,
                                        color: AppTheme.tertiary,
                                      ),
                                    ),
                                    const SizedBox(width: 12),
                                    Text(
                                      "Support",
                                      style: AppTheme.titleLarge.copyWith(
                                        fontWeight: FontWeight.w600,
                                        color: Theme.of(context).brightness == Brightness.dark 
                                            ? AppTheme.darkOnSurface 
                                            : AppTheme.onSurface,
                                      ),
                                    ),
                                  ],
                                ),
                              ),
                              const Divider(height: 1),
                              ListTile(
                                leading: Container(
                                  padding: const EdgeInsets.all(8),
                                  decoration: BoxDecoration(
                                    color: AppTheme.secondary.withOpacity(0.1),
                                    borderRadius: BorderRadius.circular(8),
                                  ),
                                  child: const Icon(
                                    Icons.help_outline,
                                    color: AppTheme.secondary,
                                  ),
                                ),
                                title: Text(
                                  "Help Center",
                                  style: AppTheme.titleMedium.copyWith(
                                    color: Theme.of(context).brightness == Brightness.dark 
                                        ? AppTheme.darkOnSurface 
                                        : AppTheme.onSurface,
                                  ),
                                ),
                                trailing: const Icon(Icons.arrow_forward_ios, size: 16),
                                onTap: () {
                                  CustomSnackbar.showInfo(
                                      context, "Help center coming soon!");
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
                                  style: AppTheme.titleMedium.copyWith(
                                    color: Theme.of(context).brightness == Brightness.dark 
                                        ? AppTheme.darkOnSurface 
                                        : AppTheme.onSurface,
                                    fontWeight: FontWeight.w600,
                                  ),
                                ),
                                onTap: () {
                                  _showLogoutConfirmation();
                                },
                              ),
                            ],
                          ),
                        ),
                        
                        const SizedBox(height: 24),
                      ],
                    ),
                  ),
                ],
              ),
            ),
    );
  }

  Widget _buildInfoRow(String label, String value) {
    return Row(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        SizedBox(
          width: 120,
          child: Text(
            label,
            style: AppTheme.bodyMedium.copyWith(
              color: Theme.of(context).brightness == Brightness.dark 
                  ? AppTheme.darkOnSurfaceVariant 
                  : AppTheme.onSurfaceVariant,
              fontWeight: FontWeight.w500,
            ),
          ),
        ),
        const SizedBox(width: 16),
        Expanded(
          child: Text(
            value,
            style: AppTheme.bodyMedium.copyWith(
              color: Theme.of(context).brightness == Brightness.dark 
                  ? AppTheme.darkOnSurface 
                  : AppTheme.onSurface,
              fontWeight: FontWeight.w500,
            ),
          ),
        ),
      ],
    );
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
}