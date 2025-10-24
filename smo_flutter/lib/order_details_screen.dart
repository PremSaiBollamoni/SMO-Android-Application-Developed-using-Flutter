// lib/order_details_screen.dart
import 'package:flutter/material.dart';
import 'models.dart';
import 'app_theme.dart';

// --- Placeholder Widgets for each tab ---

class WorkerDashboard extends StatelessWidget {
  final int orderId;
  const WorkerDashboard({super.key, required this.orderId});

  @override
  Widget build(BuildContext context) {
    return Center(
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Icon(Icons.group, size: 48, color: AppTheme.primary),
          const SizedBox(height: 16),
          Text(
            'Worker Dashboard',
            style: AppTheme.headlineSmall.copyWith(
              color: Theme.of(context).brightness == Brightness.dark 
                  ? AppTheme.darkOnSurface 
                  : AppTheme.onSurface,
              fontWeight: FontWeight.w600,
            ),
          ),
          const SizedBox(height: 8),
          Text(
            'Order #$orderId',
            style: AppTheme.bodyLarge.copyWith(
              color: Theme.of(context).brightness == Brightness.dark 
                  ? AppTheme.darkOnSurfaceVariant 
                  : AppTheme.onSurfaceVariant,
            ),
          ),
          const SizedBox(height: 16),
          Text(
            'Worker performance metrics and details will be displayed here.',
            textAlign: TextAlign.center,
            style: AppTheme.bodyMedium.copyWith(
              color: Theme.of(context).brightness == Brightness.dark 
                  ? AppTheme.darkOnSurfaceVariant 
                  : AppTheme.onSurfaceVariant,
            ),
          ),
        ],
      ),
    );
  }
}

class MachineDashboard extends StatelessWidget {
  final int orderId;
  const MachineDashboard({super.key, required this.orderId});

  @override
  Widget build(BuildContext context) {
    return Center(
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Icon(Icons.precision_manufacturing, size: 48, color: AppTheme.primary),
          const SizedBox(height: 16),
          Text(
            'Machine Dashboard',
            style: AppTheme.headlineSmall.copyWith(
              color: Theme.of(context).brightness == Brightness.dark 
                  ? AppTheme.darkOnSurface 
                  : AppTheme.onSurface,
              fontWeight: FontWeight.w600,
            ),
          ),
          const SizedBox(height: 8),
          Text(
            'Order #$orderId',
            style: AppTheme.bodyLarge.copyWith(
              color: Theme.of(context).brightness == Brightness.dark 
                  ? AppTheme.darkOnSurfaceVariant 
                  : AppTheme.onSurfaceVariant,
            ),
          ),
          const SizedBox(height: 16),
          Text(
            'Machine utilization and maintenance data will be displayed here.',
            textAlign: TextAlign.center,
            style: AppTheme.bodyMedium.copyWith(
              color: Theme.of(context).brightness == Brightness.dark 
                  ? AppTheme.darkOnSurfaceVariant 
                  : AppTheme.onSurfaceVariant,
            ),
          ),
        ],
      ),
    );
  }
}

class BundleDashboard extends StatelessWidget {
  final int orderId;
  const BundleDashboard({super.key, required this.orderId});

  @override
  Widget build(BuildContext context) {
    return Center(
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Icon(Icons.inventory_2, size: 48, color: AppTheme.primary),
          const SizedBox(height: 16),
          Text(
            'Bundle Dashboard',
            style: AppTheme.headlineSmall.copyWith(
              color: Theme.of(context).brightness == Brightness.dark 
                  ? AppTheme.darkOnSurface 
                  : AppTheme.onSurface,
              fontWeight: FontWeight.w600,
            ),
          ),
          const SizedBox(height: 8),
          Text(
            'Order #$orderId',
            style: AppTheme.bodyLarge.copyWith(
              color: Theme.of(context).brightness == Brightness.dark 
                  ? AppTheme.darkOnSurfaceVariant 
                  : AppTheme.onSurfaceVariant,
            ),
          ),
          const SizedBox(height: 16),
          Text(
            'Bundle tracking and allocation information will be displayed here.',
            textAlign: TextAlign.center,
            style: AppTheme.bodyMedium.copyWith(
              color: Theme.of(context).brightness == Brightness.dark 
                  ? AppTheme.darkOnSurfaceVariant 
                  : AppTheme.onSurfaceVariant,
            ),
          ),
        ],
      ),
    );
  }
}

class OverallDashboard extends StatelessWidget {
  final int orderId;
    const OverallDashboard({super.key, required this.orderId});

  @override
  Widget build(BuildContext context) {
    return Center(
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Icon(Icons.dashboard, size: 48, color: AppTheme.primary),
          const SizedBox(height: 16),
          Text(
            'Overall Dashboard',
            style: AppTheme.headlineSmall.copyWith(
              color: Theme.of(context).brightness == Brightness.dark 
                  ? AppTheme.darkOnSurface 
                  : AppTheme.onSurface,
              fontWeight: FontWeight.w600,
            ),
          ),
          const SizedBox(height: 8),
          Text(
            'Order #$orderId',
            style: AppTheme.bodyLarge.copyWith(
              color: Theme.of(context).brightness == Brightness.dark 
                  ? AppTheme.darkOnSurfaceVariant 
                  : AppTheme.onSurfaceVariant,
            ),
          ),
          const SizedBox(height: 16),
          Text(
            'Comprehensive order metrics and KPIs will be displayed here.',
            textAlign: TextAlign.center,
            style: AppTheme.bodyMedium.copyWith(
              color: Theme.of(context).brightness == Brightness.dark 
                  ? AppTheme.darkOnSurfaceVariant 
                  : AppTheme.onSurfaceVariant,
            ),
          ),
        ],
      ),
    );
  }
}


// --- Main Order Details Screen Widget ---

class OrderDetailsScreen extends StatelessWidget {
  final int orderId;

  const OrderDetailsScreen({super.key, required this.orderId});

  @override
  Widget build(BuildContext context) {
    // The DefaultTabController sets up the coordination between the TabBar and TabBarView.
    return DefaultTabController(
      length: 4, // The number of tabs
      child: Scaffold(
        appBar: AppBar(
          title: Text(
            'Order #$orderId Dashboard',
            style: Theme.of(context).textTheme.titleLarge?.copyWith(
              color: AppTheme.onPrimary,
            ),
          ),
          backgroundColor: AppTheme.primary,
          foregroundColor: AppTheme.onPrimary,
          // The TabBar is placed at the bottom of the AppBar.
          bottom: TabBar(
            indicatorColor: AppTheme.onPrimary,
            indicatorWeight: 3,
            labelStyle: AppTheme.labelLarge,
            unselectedLabelStyle: AppTheme.labelMedium,
            labelColor: AppTheme.onPrimary,
            unselectedLabelColor: AppTheme.onPrimary.withOpacity(0.7),
            tabs: const [
              Tab(text: 'Overall'),
              Tab(text: 'Worker'),
              Tab(text: 'Machine'),
              Tab(text: 'Bundle')
            ],
          ),
        ),
        // The TabBarView displays the content for the selected tab.
        body: TabBarView(
          children: [
            // Each child corresponds to a tab in the TabBar.
            OverallDashboard(orderId: orderId),
            WorkerDashboard(orderId: orderId),
            MachineDashboard(orderId: orderId),
            BundleDashboard(orderId: orderId)
          ],
        ),
      ),
    );
  }
}