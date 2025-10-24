// lib/login_screen.dart
import 'dart:convert';
import 'package:flutter/material.dart';
import 'package:http/http.dart' as http;
import 'package:shared_preferences/shared_preferences.dart';
import 'floor_manager_screen.dart';
import 'cutter_screen.dart';
import 'worker_screen.dart';
import 'models.dart'; // Import your data models
import 'app_config.dart';
import 'app_theme.dart'; // Import the theme


class LoginScreen extends StatefulWidget {
  final Function(bool)? setDarkMode;
  
  const LoginScreen({super.key, this.setDarkMode});

  @override
  State<LoginScreen> createState() => _LoginScreenState();
}

class _LoginScreenState extends State<LoginScreen> {
  // Controllers to get the text from TextFields, similar to findViewById(R.id.username)
  final _usernameController = TextEditingController();
  final _passwordController = TextEditingController();
  bool _isLoading = false;

  // This is the Flutter equivalent of your performLogin suspend function.
  // Dart's `async`/`await` is the equivalent of Kotlin's Coroutines.
  Future<void> _performLogin() async {
    final username = _usernameController.text.trim();
    final password = _passwordController.text.trim();

    if (username.isEmpty || password.isEmpty) {
      CustomSnackbar.showError(context, "Please enter valid credentials");
      return;
    }

    setState(() {
      _isLoading = true; // Show a loading indicator
    });

    try {
      final request = LoginRequest(loginid: username, password: password);
      // Replace 'YOUR_API_BASE_URL' with your actual API endpoint
      final url = Uri.parse('$baseUrl/api/auth/login');

      final response = await http.post(
        url,
        headers: {'Content-Type': 'application/json'},
        body: jsonEncode(request.toJson()),
      );

      if (response.statusCode == 200) {
        final roleResponse = RoleResponse.fromJson(jsonDecode(response.body));

        // Save to SharedPreferences equivalent
        final prefs = await SharedPreferences.getInstance();
        await prefs.setString('EMPLOYEE_NAME', roleResponse.employeeName);
        await prefs.setString('ROLE', roleResponse.role);

        CustomSnackbar.showSuccess(context, "Welcome ${roleResponse.employeeName}! Role: ${roleResponse.role}");
        _navigateBasedOnRole(roleResponse.role);

      } else {
        CustomSnackbar.showError(context, "Login failed: ${response.body}");
        debugPrint("Login failed with status code: ${response.statusCode}");
      }
    } catch (e) {
      CustomSnackbar.showError(context, "An error occurred: $e");
      debugPrint("Login exception: $e");
    } finally {
      setState(() {
        _isLoading = false; // Hide loading indicator
      });
    }
  }

  // This is the Flutter equivalent of your navigateBasedOnRole function
  void _navigateBasedOnRole(String role) {
    // Navigator.pushReplacement is like starting an Intent and calling finish()
    // It replaces the current screen so the user can't go back to the login page.
    Widget screen;
    switch (role.toLowerCase()) {
      case "floormanager":
        screen = FloorManagerScreen(setDarkMode: widget.setDarkMode);
        break;
      case "workeremployee":
        screen = WorkerScreen(setDarkMode: widget.setDarkMode);
        break;
      case "cutteremployee":
        screen = CutterScreen(setDarkMode: widget.setDarkMode);
        break;
      default:
        screen = FloorManagerScreen(setDarkMode: widget.setDarkMode); // Default navigation
    }

    Navigator.of(context).pushReplacement(
      MaterialPageRoute(builder: (context) => screen),
    );
  }

  @override
  void dispose() {
    // Clean up the controllers when the widget is removed
    _usernameController.dispose();
    _passwordController.dispose();
    super.dispose();
  }


  @override
  Widget build(BuildContext context) {
    // The Scaffold is the base for a screen in Flutter
    return Scaffold(
      // The Container with BoxDecoration creates the background gradient
      body: Container(
        decoration: const BoxDecoration(
          gradient: LinearGradient(
            colors: [AppTheme.primary, AppTheme.primaryVariant],
            begin: Alignment.topLeft,
            end: Alignment.bottomRight,
          ),
        ),
        // Center widget to center the card, like `android:layout_centerInParent`
        child: Center(
          child: SingleChildScrollView( // Prevents overflow on small screens
            // Padding replaces `android:layout_marginHorizontal`
            padding: const EdgeInsets.symmetric(horizontal: 24.0),
            // Card widget provides elevation and rounded corners, like your card background
            child: Container(
              decoration: Theme.of(context).brightness == Brightness.dark 
                  ? AppTheme.darkCardDecoration 
                  : AppTheme.cardDecoration,
              child: Padding(
                padding: const EdgeInsets.all(32.0),
                child: Column(
                  mainAxisSize: MainAxisSize.min, // To make the card wrap its content
                  crossAxisAlignment: CrossAxisAlignment.stretch, // Makes children fill the width
                  children: [
                    // App logo or icon
                    const Icon(
                      Icons.precision_manufacturing,
                      size: 64,
                      color: AppTheme.primary,
                    ),
                    const SizedBox(height: 16),
                    Text(
                      "SMO System",
                      textAlign: TextAlign.center,
                      style: AppTheme.headlineLarge.copyWith(
                        color: Theme.of(context).brightness == Brightness.dark 
                            ? AppTheme.darkOnSurface 
                            : AppTheme.onSurface,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                    const SizedBox(height: 8),
                    Text(
                      "Sewing Machine Operations",
                      textAlign: TextAlign.center,
                      style: AppTheme.titleLarge.copyWith(
                        color: Theme.of(context).brightness == Brightness.dark 
                            ? AppTheme.darkOnSurfaceVariant 
                            : AppTheme.onSurfaceVariant,
                      ),
                    ),
                    const SizedBox(height: 32),
                    Text(
                      "Welcome Back",
                      textAlign: TextAlign.center,
                      style: AppTheme.headlineMedium.copyWith(
                        color: Theme.of(context).brightness == Brightness.dark 
                            ? AppTheme.darkOnSurface 
                            : AppTheme.onSurface,
                        fontWeight: FontWeight.w600,
                      ),
                    ),
                    const SizedBox(height: 8),
                    Text(
                      "Sign in to continue",
                      textAlign: TextAlign.center,
                      style: AppTheme.bodyLarge.copyWith(
                        color: Theme.of(context).brightness == Brightness.dark 
                            ? AppTheme.darkOnSurfaceVariant 
                            : AppTheme.onSurfaceVariant,
                      ),
                    ),
                    const SizedBox(height: 24),
                    // EditText is now a TextField widget
                    TextField(
                      controller: _usernameController,
                      decoration: Theme.of(context).brightness == Brightness.dark 
                          ? AppTheme.darkInputDecoration("Username")
                          : AppTheme.inputDecoration("Username"),
                    ),
                    const SizedBox(height: 16),
                    TextField(
                      controller: _passwordController,
                      obscureText: true, // For password input
                      decoration: Theme.of(context).brightness == Brightness.dark 
                          ? AppTheme.darkInputDecoration("Password")
                          : AppTheme.inputDecoration("Password"),
                    ),
                    const SizedBox(height: 24),
                    // The Button is now an ElevatedButton
                    ElevatedButton(
                      onPressed: _isLoading ? null : _performLogin,
                      style: AppTheme.primaryButtonStyle,
                      child: Padding(
                        padding: const EdgeInsets.all(16.0),
                        child: _isLoading
                            ? const CircularProgressIndicator(color: AppTheme.onPrimary)
                            : Text(
                                "LOGIN",
                                style: AppTheme.labelLarge.copyWith(
                                  color: AppTheme.onPrimary,
                                  fontWeight: FontWeight.bold,
                                ),
                              ),
                      ),
                    ),
                    const SizedBox(height: 24),
                    // The bottom LinearLayout is a Row widget
                    Row(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        Text(
                          "Don't have an account? ",
                          style: AppTheme.bodyMedium.copyWith(
                            color: Theme.of(context).brightness == Brightness.dark 
                                ? AppTheme.darkOnSurfaceVariant 
                                : AppTheme.onSurfaceVariant,
                          ),
                        ),
                        // GestureDetector makes a non-button widget tappable
                        GestureDetector(
                          onTap: () {
                            // Handle navigation to Sign Up screen
                            CustomSnackbar.showInfo(context, "Sign Up functionality coming soon!");
                          },
                          child: Text(
                            "Sign Up",
                            style: AppTheme.bodyMedium.copyWith(
                              color: AppTheme.secondary,
                              fontWeight: FontWeight.bold,
                            ),
                          ),
                        ),
                      ],
                    ),
                  ],
                ),
              ),
            ),
          ),
        ),
      ),
    );
  }
}