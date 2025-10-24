// lib/floor_manager_screen.dart

import 'dart:convert';
import 'package:flutter/material.dart';
import 'package:http/http.dart' as http;
import 'package:shared_preferences/shared_preferences.dart';

import 'order_details_screen.dart';
import 'add_order_screen.dart';
import 'app_config.dart';
import 'models.dart';
import 'order_card.dart';
import 'login_screen.dart';
import 'app_theme.dart';
import 'custom_drawer.dart';
import 'profile_page.dart';
import 'floor_manager_dashboard.dart';
import 'settings_page.dart';

class FloorManagerScreen extends StatefulWidget {
  final Function(bool)? setDarkMode;
  
  const FloorManagerScreen({super.key, this.setDarkMode});

  @override
  State<FloorManagerScreen> createState() => _FloorManagerScreenState();
}

class _FloorManagerScreenState extends State<FloorManagerScreen> {
  List<GetOrder> _ordersList = [];
  bool _isLoading = true;
  String _employeeName = "Floor Manager";

  @override
  void initState() {
    super.initState();
    _fetchOrders();
    _loadEmployeeName();
  }

  Future<void> _loadEmployeeName() async {
    final prefs = await SharedPreferences.getInstance();
    setState(() {
      _employeeName = prefs.getString('EMPLOYEE_NAME') ?? 'Floor Manager';
    });
  }

  // Fetches orders from the backend
  Future<void> _fetchOrders() async {
    setState(() {
      _isLoading = true;
    });

    try {
      final url = Uri.parse('$baseUrl/getorders'); // Use your API endpoint
      final response = await http.get(url);

      if (response.statusCode == 200 && mounted) {
        final List<dynamic> data = jsonDecode(response.body);
        setState(() {
          _ordersList = data.map((json) => GetOrder.fromJson(json)).toList();
          _isLoading = false;
        });
      } else {
        throw Exception('Failed to load orders');
      }
    } catch (e) {
      if (mounted) {
        setState(() {
          _isLoading = false;
        });
        CustomSnackbar.showError(context, "Error: ${e.toString()}");
      }
    }
  }

  // Handles navigation to the Add Order screen and refreshes on return
  void _navigateToAddOrder() async {
    // This mimics the registerForActivityResult behavior.
    // We wait for the AddOrderScreen to pop.
    final result = await Navigator.of(context).push(
      MaterialPageRoute(builder: (context) => const AddOrderScreen()),
    );
    // After returning, refresh the list of orders.
    if (result == true) {
      CustomSnackbar.showSuccess(context, "Order added successfully!");
      _fetchOrders();
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text("Floor Manager"),
        backgroundColor: AppTheme.primary,
        foregroundColor: AppTheme.onPrimary,
        elevation: 0,
        actions: [
          IconButton(
            icon: const Icon(Icons.refresh),
            onPressed: _fetchOrders,
          ),
        ],
      ),
      drawer: CustomDrawer(
        userName: _employeeName,
        userEmail: "manager@company.com",
        userIcon: Icons.person,
        onHomeTap: () {
          // Already on home page
        },
        onDashboardTap: () {
          Navigator.push(
            context,
            MaterialPageRoute(builder: (context) => const FloorManagerDashboard()),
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
                role: "Floor Manager",
                employeeName: _employeeName,
                setDarkMode: widget.setDarkMode, // Pass the setDarkMode function
              ),
            ),
          );
        },
      ),
      floatingActionButton: FloatingActionButton(
        onPressed: _navigateToAddOrder,
        backgroundColor: AppTheme.secondary,
        foregroundColor: AppTheme.onPrimary,
        elevation: 6,
        child: const Icon(Icons.add),
      ),
      body: Column(
        children: [
          Padding(
            padding: const EdgeInsets.all(16.0),
            child: Row(
              children: [
                const Icon(Icons.inventory, color: AppTheme.primary),
                const SizedBox(width: 8),
                Text(
                  "Orders",
                  style: Theme.of(context).textTheme.headlineSmall?.copyWith(
                    fontWeight: FontWeight.w600,
                    color: Theme.of(context).brightness == Brightness.dark 
                        ? AppTheme.darkOnSurface 
                        : AppTheme.onSurface,
                  ),
                ),
              ],
            ),
          ),
          Expanded(
            child: _isLoading
                ? const Center(child: CircularProgressIndicator())
                : RefreshIndicator(
              onRefresh: _fetchOrders, // Enables pull-to-refresh
              child: ListView.builder(
                padding: const EdgeInsets.symmetric(horizontal: 16.0),
                itemCount: _ordersList.length,
                itemBuilder: (context, index) {
                  final order = _ordersList[index];
                  return OrderCard(
                    order: order,
                    onTap: () {
                      // Check if the order ID exists to avoid errors
                      Navigator.of(context).push(
                        MaterialPageRoute(
                          // Pass the required orderId to the details screen
                          builder: (context) => OrderDetailsScreen(
                            orderId: order.orderid,
                          ),
                        ),
                      );
                    },
                  );
                },
              ),
            ),
          ),
        ],
      ),
    );
  }
}