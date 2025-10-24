// lib/floor_manager_dashboard.dart
import 'package:flutter/material.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:http/http.dart' as http;
import 'dart:convert';
import 'dart:math';

import 'app_config.dart';
import 'app_theme.dart';
import 'models.dart';
import 'login_screen.dart';

class FloorManagerDashboard extends StatefulWidget {
  const FloorManagerDashboard({super.key});

  @override
  State<FloorManagerDashboard> createState() => _FloorManagerDashboardState();
}

class _FloorManagerDashboardState extends State<FloorManagerDashboard> {
  String _employeeName = "Floor Manager";
  bool _isLoading = true;
  
  // Stats data
  int _totalOrders = 0;
  int _completedOrders = 0;
  int _inProgressOrders = 0;
  int _pendingOrders = 0;
  double _completionRate = 0.0;
  
  // Chart data
  List<Map<String, dynamic>> _weeklyData = [];
  List<Map<String, dynamic>> _departmentData = [];

  @override
  void initState() {
    super.initState();
    _loadUserData();
    _loadDashboardData();
  }

  Future<void> _loadUserData() async {
    final prefs = await SharedPreferences.getInstance();
    setState(() {
      _employeeName = prefs.getString('EMPLOYEE_NAME') ?? 'Floor Manager';
    });
  }

  Future<void> _loadDashboardData() async {
    setState(() {
      _isLoading = true;
    });

    try {
      // Simulate API calls with delay
      await Future.delayed(const Duration(milliseconds: 800));
      
      // Generate mock data
      _generateMockData();
      
      setState(() {
        _isLoading = false;
      });
    } catch (e) {
      if (mounted) {
        CustomSnackbar.showError(context, "Failed to load dashboard data");
        setState(() {
          _isLoading = false;
        });
      }
    }
  }

  void _generateMockData() {
    // Generate order stats
    _totalOrders = 42;
    _completedOrders = 28;
    _inProgressOrders = 10;
    _pendingOrders = 4;
    _completionRate = (_completedOrders / _totalOrders) * 100;
    
    // Generate weekly data (last 7 days)
    _weeklyData = List.generate(7, (index) {
      final days = ['Mon', 'Tue', 'Wed', 'Thu', 'Fri', 'Sat', 'Sun'];
      return {
        'day': days[index],
        'orders': Random().nextInt(15) + 5,
      };
    });
    
    // Generate department data
    _departmentData = [
      {'department': 'Cutting', 'count': 12, 'color': AppTheme.primary},
      {'department': 'Sewing', 'count': 18, 'color': AppTheme.secondary},
      {'department': 'Finishing', 'count': 8, 'color': AppTheme.tertiary},
      {'department': 'Quality', 'count': 6, 'color': AppTheme.error},
    ];
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text("Floor Manager Dashboard"),
        backgroundColor: AppTheme.primary,
        foregroundColor: AppTheme.onPrimary,
        elevation: 0,
        actions: [
          IconButton(
            icon: const Icon(Icons.refresh),
            onPressed: _loadDashboardData,
          ),
        ],
      ),
      body: _isLoading
          ? const Center(child: CircularProgressIndicator())
          : RefreshIndicator(
              onRefresh: _loadDashboardData,
              child: SingleChildScrollView(
                child: Padding(
                  padding: const EdgeInsets.all(16.0),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      // Welcome Card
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
                              child: const Icon(
                                Icons.person,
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
                                    "Welcome back,",
                                    style: AppTheme.bodyMedium.copyWith(
                                      color: Theme.of(context).brightness == Brightness.dark 
                                          ? AppTheme.darkOnSurfaceVariant 
                                          : AppTheme.onSurfaceVariant,
                                    ),
                                  ),
                                  Text(
                                    _employeeName,
                                    style: AppTheme.headlineSmall.copyWith(
                                      fontWeight: FontWeight.w600,
                                      color: Theme.of(context).brightness == Brightness.dark 
                                          ? AppTheme.darkOnSurface 
                                          : AppTheme.onSurface,
                                    ),
                                  ),
                                ],
                              ),
                            ),
                            Container(
                              padding: const EdgeInsets.symmetric(
                                horizontal: 12,
                                vertical: 6,
                              ),
                              decoration: BoxDecoration(
                                color: AppTheme.secondary.withOpacity(0.1),
                                borderRadius: BorderRadius.circular(20),
                              ),
                              child: Text(
                                "Admin",
                                style: AppTheme.labelMedium.copyWith(
                                  color: AppTheme.secondary,
                                  fontWeight: FontWeight.w600,
                                ),
                              ),
                            ),
                          ],
                        ),
                      ),
                      
                      // Stats Cards
                      Text(
                        "Order Statistics",
                        style: AppTheme.headlineSmall.copyWith(
                          fontWeight: FontWeight.w600,
                          color: Theme.of(context).brightness == Brightness.dark 
                              ? AppTheme.darkOnSurface 
                              : AppTheme.onSurface,
                        ),
                      ),
                      const SizedBox(height: 16),
                      Row(
                        children: [
                          _buildStatCard(
                            "Total Orders",
                            _totalOrders.toString(),
                            AppTheme.primary,
                            Icons.inventory,
                          ),
                          const SizedBox(width: 16),
                          _buildStatCard(
                            "Completed",
                            _completedOrders.toString(),
                            AppTheme.success,
                            Icons.check_circle,
                          ),
                        ],
                      ),
                      const SizedBox(height: 16),
                      Row(
                        children: [
                          _buildStatCard(
                            "In Progress",
                            _inProgressOrders.toString(),
                            AppTheme.tertiary,
                            Icons.pending,
                          ),
                          const SizedBox(width: 16),
                          _buildStatCard(
                            "Pending",
                            _pendingOrders.toString(),
                            AppTheme.error,
                            Icons.warning,
                          ),
                        ],
                      ),
                      const SizedBox(height: 24),
                      
                      // Progress Section
                      Container(
                        decoration: Theme.of(context).brightness == Brightness.dark 
                            ? AppTheme.darkCardDecoration 
                            : AppTheme.cardDecoration,
                        padding: const EdgeInsets.all(20),
                        margin: const EdgeInsets.only(bottom: 20),
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Row(
                              mainAxisAlignment: MainAxisAlignment.spaceBetween,
                              children: [
                                Text(
                                  "Order Completion",
                                  style: AppTheme.titleLarge.copyWith(
                                    fontWeight: FontWeight.w600,
                                    color: Theme.of(context).brightness == Brightness.dark 
                                        ? AppTheme.darkOnSurface 
                                        : AppTheme.onSurface,
                                  ),
                                ),
                                Text(
                                  "${_completionRate.toStringAsFixed(1)}%",
                                  style: AppTheme.headlineSmall.copyWith(
                                    fontWeight: FontWeight.w600,
                                    color: AppTheme.primary,
                                  ),
                                ),
                              ],
                            ),
                            const SizedBox(height: 16),
                            LinearProgressIndicator(
                              value: _completionRate / 100,
                              backgroundColor: Theme.of(context).brightness == Brightness.dark 
                                  ? AppTheme.darkSurfaceVariant 
                                  : AppTheme.surfaceVariant,
                              valueColor: AlwaysStoppedAnimation<Color>(
                                AppTheme.primary,
                              ),
                              minHeight: 10,
                              borderRadius: BorderRadius.circular(5),
                            ),
                            const SizedBox(height: 8),
                            Text(
                              "$_completedOrders of $_totalOrders orders completed",
                              style: AppTheme.bodyMedium.copyWith(
                                color: Theme.of(context).brightness == Brightness.dark 
                                    ? AppTheme.darkOnSurfaceVariant 
                                    : AppTheme.onSurfaceVariant,
                              ),
                            ),
                          ],
                        ),
                      ),
                      
                      // Weekly Orders Chart
                      Container(
                        decoration: Theme.of(context).brightness == Brightness.dark 
                            ? AppTheme.darkCardDecoration 
                            : AppTheme.cardDecoration,
                        padding: const EdgeInsets.all(20),
                        margin: const EdgeInsets.only(bottom: 20),
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text(
                              "Weekly Orders",
                              style: AppTheme.titleLarge.copyWith(
                                fontWeight: FontWeight.w600,
                                color: Theme.of(context).brightness == Brightness.dark 
                                    ? AppTheme.darkOnSurface 
                                    : AppTheme.onSurface,
                              ),
                            ),
                            const SizedBox(height: 16),
                            SizedBox(
                              height: 200,
                              child: _buildBarChart(),
                            ),
                          ],
                        ),
                      ),
                      
                      // Department Distribution
                      Container(
                        decoration: Theme.of(context).brightness == Brightness.dark 
                            ? AppTheme.darkCardDecoration 
                            : AppTheme.cardDecoration,
                        padding: const EdgeInsets.all(20),
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text(
                              "Department Distribution",
                              style: AppTheme.titleLarge.copyWith(
                                fontWeight: FontWeight.w600,
                                color: Theme.of(context).brightness == Brightness.dark 
                                    ? AppTheme.darkOnSurface 
                                    : AppTheme.onSurface,
                              ),
                            ),
                            const SizedBox(height: 16),
                            SizedBox(
                              height: 150,
                              child: _buildDepartmentChart(),
                            ),
                          ],
                        ),
                      ),
                    ],
                  ),
                ),
              ),
            ),
    );
  }

  Widget _buildStatCard(String title, String value, Color color, IconData icon) {
    return Expanded(
      child: Container(
        decoration: Theme.of(context).brightness == Brightness.dark 
            ? AppTheme.darkCardDecoration 
            : AppTheme.cardDecoration,
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Container(
              padding: const EdgeInsets.all(8),
              decoration: BoxDecoration(
                color: color.withOpacity(0.1),
                borderRadius: BorderRadius.circular(8),
              ),
              child: Icon(
                icon,
                color: color,
                size: 24,
              ),
            ),
            const SizedBox(height: 12),
            Text(
              value,
              style: AppTheme.headlineMedium.copyWith(
                fontWeight: FontWeight.w600,
                color: color,
              ),
            ),
            const SizedBox(height: 4),
            Text(
              title,
              style: AppTheme.bodyMedium.copyWith(
                color: Theme.of(context).brightness == Brightness.dark 
                    ? AppTheme.darkOnSurfaceVariant 
                    : AppTheme.onSurfaceVariant,
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildBarChart() {
    if (_weeklyData.isEmpty) return const SizedBox();

    final maxValue = _weeklyData.map((e) => e['orders'] as int).reduce(max);
    
    return CustomPaint(
      size: const Size(double.infinity, 200),
      painter: BarChartPainter(_weeklyData, maxValue, Theme.of(context).brightness),
    );
  }

  Widget _buildDepartmentChart() {
    return CustomPaint(
      size: const Size(double.infinity, 150),
      painter: DepartmentChartPainter(_weeklyData, Theme.of(context).brightness),
    );
  }
}

class BarChartPainter extends CustomPainter {
  final List<Map<String, dynamic>> data;
  final int maxValue;
  final Brightness brightness;

  BarChartPainter(this.data, this.maxValue, this.brightness);

  @override
  void paint(Canvas canvas, Size size) {
    final paint = Paint()
      ..strokeWidth = 2
      ..style = PaintingStyle.fill;

    final barWidth = size.width / (data.length + 1);
    final chartHeight = size.height - 40; // Space for labels

    // Draw bars
    for (int i = 0; i < data.length; i++) {
      final item = data[i];
      final day = item['day'] as String;
      final orders = item['orders'] as int;
      
      final barHeight = (orders / maxValue) * chartHeight;
      final x = (i + 1) * barWidth - barWidth / 2;
      final y = chartHeight - barHeight;

      // Bar
      paint.color = AppTheme.primary.withOpacity(0.7);
      canvas.drawRect(
        Rect.fromLTWH(x - 15, y, 30, barHeight),
        paint,
      );

      // Day label
      final textPainter = TextPainter(
        text: TextSpan(
          text: day,
          style: AppTheme.bodySmall.copyWith(
            color: brightness == Brightness.dark 
                ? AppTheme.darkOnSurfaceVariant 
                : AppTheme.onSurfaceVariant,
          ),
        ),
        textDirection: TextDirection.ltr,
      )..layout();

      textPainter.paint(
        canvas,
        Offset(x - textPainter.width / 2, chartHeight + 5),
      );

      // Value label
      final valueTextPainter = TextPainter(
        text: TextSpan(
          text: orders.toString(),
          style: AppTheme.labelSmall.copyWith(
            color: brightness == Brightness.dark 
                ? AppTheme.darkOnSurface 
                : AppTheme.onSurface,
          ),
        ),
        textDirection: TextDirection.ltr,
      )..layout();

      valueTextPainter.paint(
        canvas,
        Offset(x - valueTextPainter.width / 2, y - 20),
      );
    }
  }

  @override
  bool shouldRepaint(covariant CustomPainter oldDelegate) => false;
}

class DepartmentChartPainter extends CustomPainter {
  final List<Map<String, dynamic>> data;
  final Brightness brightness;

  DepartmentChartPainter(this.data, this.brightness);

  @override
  void paint(Canvas canvas, Size size) {
    final paint = Paint()
      ..strokeWidth = 2
      ..style = PaintingStyle.fill;

    final total = data.map((e) => e['count'] as int).reduce((a, b) => a + b);
    final center = Offset(size.width / 2, size.height / 2);
    final radius = min(size.width, size.height) / 2 - 20;
    
    double startAngle = -pi / 2; // Start from top
    
    // Draw pie slices
    for (int i = 0; i < data.length; i++) {
      final item = data[i];
      final count = item['count'] as int;
      final color = item['color'] as Color;
      final sweepAngle = (count / total) * 2 * pi;
      
      paint.color = color.withOpacity(0.8);
      canvas.drawArc(
        Rect.fromCircle(center: center, radius: radius),
        startAngle,
        sweepAngle,
        true,
        paint,
      );
      
      // Draw label
      final midAngle = startAngle + sweepAngle / 2;
      final labelRadius = radius + 20;
      final labelX = center.dx + labelRadius * cos(midAngle);
      final labelY = center.dy + labelRadius * sin(midAngle);
      
      final textPainter = TextPainter(
        text: TextSpan(
          text: item['department'] as String,
          style: AppTheme.bodySmall.copyWith(
            color: brightness == Brightness.dark 
                ? AppTheme.darkOnSurface 
                : AppTheme.onSurface,
          ),
        ),
        textDirection: TextDirection.ltr,
      )..layout();
      
      textPainter.paint(
        canvas,
        Offset(labelX - textPainter.width / 2, labelY - textPainter.height / 2),
      );
      
      startAngle += sweepAngle;
    }
    
    // Draw center circle
    paint.color = brightness == Brightness.dark 
        ? AppTheme.darkSurface 
        : AppTheme.surface;
    canvas.drawCircle(center, radius * 0.4, paint);
    
    // Draw total in center
    final totalTextPainter = TextPainter(
      text: TextSpan(
        text: total.toString(),
        style: AppTheme.headlineSmall.copyWith(
          color: brightness == Brightness.dark 
              ? AppTheme.darkOnSurface 
              : AppTheme.onSurface,
          fontWeight: FontWeight.w600,
        ),
      ),
      textDirection: TextDirection.ltr,
    )..layout();
    
    totalTextPainter.paint(
      canvas,
      Offset(center.dx - totalTextPainter.width / 2, center.dy - totalTextPainter.height / 2),
    );
  }

  @override
  bool shouldRepaint(covariant CustomPainter oldDelegate) => false;
}