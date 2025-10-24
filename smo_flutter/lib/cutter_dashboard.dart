// lib/cutter_dashboard.dart
import 'package:flutter/material.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:http/http.dart' as http;
import 'dart:convert';
import 'dart:math';

import 'app_config.dart';
import 'app_theme.dart';
import 'models.dart';
import 'login_screen.dart';

class CutterDashboard extends StatefulWidget {
  const CutterDashboard({super.key});

  @override
  State<CutterDashboard> createState() => _CutterDashboardState();
}

class _CutterDashboardState extends State<CutterDashboard> {
  String _employeeName = "Cutter";
  bool _isLoading = true;
  
  // Stats data
  int _totalCuttings = 0;
  int _completedCuttings = 0;
  int _pendingCuttings = 0;
  double _efficiencyRate = 0.0;
  int _dailyTarget = 0;
  int _achievedToday = 0;
  
  // Chart data
  List<Map<String, dynamic>> _weeklyPerformance = [];
  List<Map<String, dynamic>> _materialDistribution = [];

  @override
  void initState() {
    super.initState();
    _loadUserData();
    _loadDashboardData();
  }

  Future<void> _loadUserData() async {
    final prefs = await SharedPreferences.getInstance();
    setState(() {
      _employeeName = prefs.getString('EMPLOYEE_NAME') ?? 'Cutter';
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
    // Generate cutting stats
    _totalCuttings = 150;
    _completedCuttings = 132;
    _pendingCuttings = 18;
    _efficiencyRate = (_completedCuttings / _totalCuttings) * 100;
    _dailyTarget = 25;
    _achievedToday = 22;
    
    // Generate weekly performance data (last 7 days)
    _weeklyPerformance = List.generate(7, (index) {
      final days = ['Mon', 'Tue', 'Wed', 'Thu', 'Fri', 'Sat', 'Sun'];
      return {
        'day': days[index],
        'cuttings': Random().nextInt(30) + 15,
      };
    });
    
    // Generate material distribution data
    _materialDistribution = [
      {'material': 'Cotton', 'count': 45, 'color': AppTheme.primary},
      {'material': 'Polyester', 'count': 38, 'color': AppTheme.secondary},
      {'material': 'Silk', 'count': 22, 'color': AppTheme.tertiary},
      {'material': 'Linen', 'count': 17, 'color': AppTheme.error},
    ];
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text("Cutter Dashboard"),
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
                                Icons.content_cut,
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
                                "Cutter",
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
                        "Cutting Statistics",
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
                            "Total Cuttings",
                            _totalCuttings.toString(),
                            AppTheme.primary,
                            Icons.content_cut,
                          ),
                          const SizedBox(width: 16),
                          _buildStatCard(
                            "Completed",
                            _completedCuttings.toString(),
                            AppTheme.success,
                            Icons.check_circle,
                          ),
                        ],
                      ),
                      const SizedBox(height: 16),
                      Row(
                        children: [
                          _buildStatCard(
                            "Pending",
                            _pendingCuttings.toString(),
                            AppTheme.error,
                            Icons.pending,
                          ),
                          const SizedBox(width: 16),
                          _buildStatCard(
                            "Today's Target",
                            "$_achievedToday/$_dailyTarget",
                            AppTheme.tertiary,
                            Icons.flag,
                          ),
                        ],
                      ),
                      const SizedBox(height: 24),
                      
                      // Efficiency Section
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
                                  "Efficiency Rate",
                                  style: AppTheme.titleLarge.copyWith(
                                    fontWeight: FontWeight.w600,
                                    color: Theme.of(context).brightness == Brightness.dark 
                                        ? AppTheme.darkOnSurface 
                                        : AppTheme.onSurface,
                                  ),
                                ),
                                Text(
                                  "${_efficiencyRate.toStringAsFixed(1)}%",
                                  style: AppTheme.headlineSmall.copyWith(
                                    fontWeight: FontWeight.w600,
                                    color: AppTheme.primary,
                                  ),
                                ),
                              ],
                            ),
                            const SizedBox(height: 16),
                            LinearProgressIndicator(
                              value: _efficiencyRate / 100,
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
                              "$_completedCuttings of $_totalCuttings cuttings completed",
                              style: AppTheme.bodyMedium.copyWith(
                                color: Theme.of(context).brightness == Brightness.dark 
                                    ? AppTheme.darkOnSurfaceVariant 
                                    : AppTheme.onSurfaceVariant,
                              ),
                            ),
                          ],
                        ),
                      ),
                      
                      // Weekly Performance Chart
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
                              "Weekly Performance",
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
                              child: _buildPerformanceChart(),
                            ),
                          ],
                        ),
                      ),
                      
                      // Material Distribution
                      Container(
                        decoration: Theme.of(context).brightness == Brightness.dark 
                            ? AppTheme.darkCardDecoration 
                            : AppTheme.cardDecoration,
                        padding: const EdgeInsets.all(20),
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text(
                              "Material Distribution",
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
                              child: _buildMaterialDistributionChart(),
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

  Widget _buildPerformanceChart() {
    if (_weeklyPerformance.isEmpty) return const SizedBox();

    final maxValue = _weeklyPerformance.map((e) => e['cuttings'] as int).reduce(max);
    
    return CustomPaint(
      size: const Size(double.infinity, 200),
      painter: PerformanceChartPainter(_weeklyPerformance, maxValue, Theme.of(context).brightness),
    );
  }

  Widget _buildMaterialDistributionChart() {
    return CustomPaint(
      size: const Size(double.infinity, 150),
      painter: MaterialDistributionPainter(_materialDistribution, Theme.of(context).brightness),
    );
  }
}

class PerformanceChartPainter extends CustomPainter {
  final List<Map<String, dynamic>> data;
  final int maxValue;
  final Brightness brightness;

  PerformanceChartPainter(this.data, this.maxValue, this.brightness);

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
      final cuttings = item['cuttings'] as int;
      
      final barHeight = (cuttings / maxValue) * chartHeight;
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
          text: cuttings.toString(),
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

class MaterialDistributionPainter extends CustomPainter {
  final List<Map<String, dynamic>> data;
  final Brightness brightness;

  MaterialDistributionPainter(this.data, this.brightness);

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
          text: item['material'] as String,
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