// lib/custom_drawer.dart
import 'package:flutter/material.dart';
import 'login_screen.dart';
import 'profile_page.dart';
import 'app_theme.dart';

class CustomDrawer extends StatelessWidget {
  final String userName;
  final String userEmail;
  final IconData userIcon;
  final VoidCallback? onDashboardTap;
  final VoidCallback? onProfileTap;
  final VoidCallback? onSettingsTap;
  final VoidCallback? onHomeTap; // Added Home tap callback

  const CustomDrawer({
    super.key,
    required this.userName,
    required this.userEmail,
    required this.userIcon,
    this.onDashboardTap,
    this.onProfileTap,
    this.onSettingsTap,
    this.onHomeTap, // Added Home tap parameter
  });

  @override
  Widget build(BuildContext context) {
    return Drawer(
      child: Column(
        children: [
          // Enhanced User Account Header
          UserAccountsDrawerHeader(
            accountName: Text(
              userName,
              style: AppTheme.headlineSmall.copyWith(
                color: AppTheme.onPrimary,
                fontWeight: FontWeight.w600,
              ),
            ),
            accountEmail: Text(
              userEmail,
              style: AppTheme.bodyMedium.copyWith(
                color: AppTheme.onPrimary.withOpacity(0.9),
              ),
            ),
            currentAccountPicture: CircleAvatar(
              backgroundColor: AppTheme.onPrimary,
              child: Icon(
                userIcon,
                size: 40.0,
                color: AppTheme.primary,
              ),
            ),
            decoration: BoxDecoration(
              color: AppTheme.primary,
              gradient: LinearGradient(
                colors: [
                  AppTheme.primary,
                  AppTheme.primaryVariant,
                ],
                begin: Alignment.topLeft,
                end: Alignment.bottomRight,
              ),
            ),
          ),
          
          // Home Item
          ListTile(
            leading: Container(
              padding: const EdgeInsets.all(8),
              decoration: BoxDecoration(
                color: AppTheme.primary.withOpacity(0.1),
                borderRadius: BorderRadius.circular(8),
              ),
              child: const Icon(
                Icons.home_outlined,
                color: AppTheme.primary,
              ),
            ),
            title: Text(
              'Home',
              style: Theme.of(context).textTheme.titleMedium?.copyWith(
                color: Theme.of(context).brightness == Brightness.dark 
                    ? AppTheme.darkOnSurface 
                    : AppTheme.onSurface,
              ),
            ),
            onTap: () {
              Navigator.pop(context);
              onHomeTap?.call();
            },
          ),
          
          // Dashboard Item
          ListTile(
            leading: Container(
              padding: const EdgeInsets.all(8),
              decoration: BoxDecoration(
                color: AppTheme.primary.withOpacity(0.1),
                borderRadius: BorderRadius.circular(8),
              ),
              child: const Icon(
                Icons.dashboard_outlined,
                color: AppTheme.primary,
              ),
            ),
            title: Text(
              'Dashboard',
              style: Theme.of(context).textTheme.titleMedium?.copyWith(
                color: Theme.of(context).brightness == Brightness.dark 
                    ? AppTheme.darkOnSurface 
                    : AppTheme.onSurface,
              ),
            ),
            onTap: () {
              Navigator.pop(context);
              onDashboardTap?.call();
            },
          ),
          
          // Profile Item
          ListTile(
            leading: Container(
              padding: const EdgeInsets.all(8),
              decoration: BoxDecoration(
                color: AppTheme.secondary.withOpacity(0.1),
                borderRadius: BorderRadius.circular(8),
              ),
              child: const Icon(
                Icons.person_outline,
                color: AppTheme.secondary,
              ),
            ),
            title: Text(
              'Profile',
              style: Theme.of(context).textTheme.titleMedium?.copyWith(
                color: Theme.of(context).brightness == Brightness.dark 
                    ? AppTheme.darkOnSurface 
                    : AppTheme.onSurface,
              ),
            ),
            onTap: () {
              Navigator.pop(context);
              onProfileTap?.call();
            },
          ),
          
          // Settings Item
          ListTile(
            leading: Container(
              padding: const EdgeInsets.all(8),
              decoration: BoxDecoration(
                color: AppTheme.tertiary.withOpacity(0.1),
                borderRadius: BorderRadius.circular(8),
              ),
              child: const Icon(
                Icons.settings_outlined,
                color: AppTheme.tertiary,
              ),
            ),
            title: Text(
              'Settings',
              style: Theme.of(context).textTheme.titleMedium?.copyWith(
                color: Theme.of(context).brightness == Brightness.dark 
                    ? AppTheme.darkOnSurface 
                    : AppTheme.onSurface,
              ),
            ),
            onTap: () {
              Navigator.pop(context);
              onSettingsTap?.call();
            },
          ),
          
          const Spacer(),
          
          // Divider
          const Divider(
            height: 1,
            thickness: 1,
          ),
          
          // Logout Item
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
              'Logout',
              style: Theme.of(context).textTheme.titleMedium?.copyWith(
                color: Theme.of(context).brightness == Brightness.dark 
                    ? AppTheme.darkOnSurface 
                    : AppTheme.onSurface,
                fontWeight: FontWeight.w600,
              ),
            ),
            onTap: () {
              Navigator.pop(context);
              Navigator.of(context).pushAndRemoveUntil(
                MaterialPageRoute(builder: (context) => const LoginScreen()),
                (Route<dynamic> route) => false,
              );
            },
          ),
          
          // App Version Info
          Padding(
            padding: const EdgeInsets.all(16.0),
            child: Text(
              'SMO System v1.0',
              style: Theme.of(context).textTheme.bodySmall?.copyWith(
                color: Theme.of(context).brightness == Brightness.dark 
                    ? AppTheme.darkOnSurfaceVariant 
                    : AppTheme.onSurfaceVariant,
              ),
              textAlign: TextAlign.center,
            ),
          ),
        ],
      ),
    );
  }
}