// lib/main.dart

import 'package:flutter/material.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'login_screen.dart'; // Import your new login screen
import 'app_theme.dart'; // Import the theme file
import 'floor_manager_screen.dart';
import 'worker_screen.dart';
import 'cutter_screen.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatefulWidget {
  const MyApp({super.key});

  @override
  State<MyApp> createState() => _MyAppState();
}

class _MyAppState extends State<MyApp> {
  bool _isDarkMode = false;
  bool _isLoading = true;
  Widget? _initialScreen;

  @override
  void initState() {
    super.initState();
    _initializeApp();
  }

  Future<void> _initializeApp() async {
    await _loadThemePreference();
    await _checkUserSession();
  }

  Future<void> _loadThemePreference() async {
    final prefs = await SharedPreferences.getInstance();
    final isDarkMode = prefs.getBool('dark_mode') ?? false;
    setState(() {
      _isDarkMode = isDarkMode;
    });
  }

  Future<void> _checkUserSession() async {
    final prefs = await SharedPreferences.getInstance();
    final employeeName = prefs.getString('EMPLOYEE_NAME');
    final role = prefs.getString('ROLE');
    
    Widget initialScreen;
    if (employeeName != null && role != null) {
      // User is already logged in, navigate to appropriate screen
      switch (role.toLowerCase()) {
        case "floormanager":
          initialScreen = FloorManagerScreen(setDarkMode: setDarkMode);
          break;
        case "workeremployee":
          initialScreen = WorkerScreen(setDarkMode: setDarkMode);
          break;
        case "cutteremployee":
          initialScreen = CutterScreen(setDarkMode: setDarkMode);
          break;
        default:
          initialScreen = LoginScreen(setDarkMode: setDarkMode);
      }
    } else {
      // No user session, show login screen
      initialScreen = LoginScreen(setDarkMode: setDarkMode);
    }
    
    setState(() {
      _initialScreen = initialScreen;
      _isLoading = false;
    });
  }

  void setDarkMode(bool isDarkMode) async {
    final prefs = await SharedPreferences.getInstance();
    await prefs.setBool('dark_mode', isDarkMode);
    setState(() {
      _isDarkMode = isDarkMode;
    });
  }

  @override
  Widget build(BuildContext context) {
    if (_isLoading) {
      return MaterialApp(
        title: 'SMO App',
        home: Scaffold(
          body: Center(
            child: CircularProgressIndicator(
              color: AppTheme.primary,
            ),
          ),
        ),
        debugShowCheckedModeBanner: false,
      );
    }
    
    return MaterialApp(
      title: 'SMO App',
      theme: AppTheme.themeData,
      darkTheme: AppTheme.darkThemeData,
      themeMode: _isDarkMode ? ThemeMode.dark : ThemeMode.light,
      home: _initialScreen, // Use the appropriate initial screen
      debugShowCheckedModeBanner: false,
    );
  }
}