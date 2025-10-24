// lib/order_card.dart

import 'package:flutter/material.dart';
import 'models.dart';
import 'app_theme.dart';

class OrderCard extends StatelessWidget {
  final GetOrder order;
  final VoidCallback onTap;

  const OrderCard({
    super.key,
    required this.order,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    // Helper function to determine chip color based on status
    Color _getChipColor(String? status) {
      switch (status?.toLowerCase()) {
        case "completed":
          return AppTheme.tertiary.withOpacity(0.2);
        case "in progress":
          return AppTheme.primary.withOpacity(0.2);
        default:
          return Theme.of(context).brightness == Brightness.dark 
              ? AppTheme.darkSurfaceVariant 
              : AppTheme.surfaceVariant;
      }
    }

    Color _getChipTextColor(String? status) {
      switch (status?.toLowerCase()) {
        case "completed":
          return AppTheme.tertiary;
        case "in progress":
          return AppTheme.primary;
        default:
          return Theme.of(context).brightness == Brightness.dark 
              ? AppTheme.darkOnSurfaceVariant 
              : AppTheme.onSurfaceVariant;
      }
    }


    return Card(
      margin: const EdgeInsets.symmetric(horizontal: 8.0, vertical: 6.0),
      elevation: 4.0,
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(16.0),
      ),
      color: Theme.of(context).brightness == Brightness.dark 
          ? AppTheme.darkSurface 
          : AppTheme.surface,
      child: InkWell(
        onTap: onTap,
        borderRadius: BorderRadius.circular(16.0),
        child: Padding(
          padding: const EdgeInsets.all(16.0),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Text(
                    "Order #${order.orderid}",
                    style: AppTheme.titleLarge.copyWith(
                      fontWeight: FontWeight.w600,
                      color: Theme.of(context).brightness == Brightness.dark 
                          ? AppTheme.darkOnSurface 
                          : AppTheme.onSurface,
                    ),
                  ),
                  Chip(
                    label: Text(
                      order.status ?? "Pending",
                      style: TextStyle(
                        color: _getChipTextColor(order.status),
                        fontWeight: FontWeight.w600,
                        fontSize: 12,
                      ),
                    ),
                    backgroundColor: _getChipColor(order.status),
                    padding: const EdgeInsets.symmetric(horizontal: 8.0, vertical: 4.0),
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(8.0),
                    ),
                  ),
                ],
              ),
              const SizedBox(height: 8),
              Text(
                order.customername ?? "N/A",
                style: AppTheme.bodyMedium.copyWith(
                  color: Theme.of(context).brightness == Brightness.dark 
                      ? AppTheme.darkOnSurfaceVariant 
                      : AppTheme.onSurfaceVariant,
                ),
              ),
              const SizedBox(height: 16),
              Row(
                children: [
                  Icon(Icons.inventory, size: 16, color: Theme.of(context).brightness == Brightness.dark 
                      ? AppTheme.darkOnSurfaceVariant 
                      : AppTheme.onSurfaceVariant),
                  const SizedBox(width: 8),
                  Text(
                    "Quantity: ",
                    style: AppTheme.bodyMedium.copyWith(
                      color: Theme.of(context).brightness == Brightness.dark 
                          ? AppTheme.darkOnSurfaceVariant 
                          : AppTheme.onSurfaceVariant,
                    ),
                  ),
                  Text(
                    order.quantity.toString(),
                    style: AppTheme.bodyMedium.copyWith(
                      fontWeight: FontWeight.w600,
                      color: Theme.of(context).brightness == Brightness.dark 
                          ? AppTheme.darkOnSurface 
                          : AppTheme.onSurface,
                    ),
                  ),
                  const SizedBox(width: 24),
                  Icon(Icons.style, size: 16, color: Theme.of(context).brightness == Brightness.dark 
                      ? AppTheme.darkOnSurfaceVariant 
                      : AppTheme.onSurfaceVariant),
                  const SizedBox(width: 8),
                  Text(
                    "Style: ",
                    style: AppTheme.bodyMedium.copyWith(
                      color: Theme.of(context).brightness == Brightness.dark 
                          ? AppTheme.darkOnSurfaceVariant 
                          : AppTheme.onSurfaceVariant,
                    ),
                  ),
                  Text(
                    order.style ?? "N/A",
                    style: AppTheme.bodyMedium.copyWith(
                      fontWeight: FontWeight.w600,
                      color: Theme.of(context).brightness == Brightness.dark 
                          ? AppTheme.darkOnSurface 
                          : AppTheme.onSurface,
                    ),
                  ),
                ],
              ),
              const SizedBox(height: 8),
              Row(
                children: [
                  Icon(Icons.percent, size: 16, color: Theme.of(context).brightness == Brightness.dark 
                      ? AppTheme.darkOnSurfaceVariant 
                      : AppTheme.onSurfaceVariant),
                  const SizedBox(width: 8),
                  Text(
                    "Progress: ",
                    style: AppTheme.bodyMedium.copyWith(
                      color: Theme.of(context).brightness == Brightness.dark 
                          ? AppTheme.darkOnSurfaceVariant 
                          : AppTheme.onSurfaceVariant,
                    ),
                  ),
                  Text(
                    "${order.progress ?? 0}%",
                    style: AppTheme.bodyMedium.copyWith(
                      fontWeight: FontWeight.w600,
                      color: Theme.of(context).brightness == Brightness.dark 
                          ? AppTheme.darkOnSurface 
                          : AppTheme.onSurface,
                    ),
                  ),
                  const SizedBox(width: 24),
                  Icon(Icons.calendar_today, size: 16, color: Theme.of(context).brightness == Brightness.dark 
                      ? AppTheme.darkOnSurfaceVariant 
                      : AppTheme.onSurfaceVariant),
                  const SizedBox(width: 8),
                  Text(
                    "Due: ",
                    style: AppTheme.bodyMedium.copyWith(
                      color: Theme.of(context).brightness == Brightness.dark 
                          ? AppTheme.darkOnSurfaceVariant 
                          : AppTheme.onSurfaceVariant,
                    ),
                  ),
                  Text(
                    order.deadline ?? "Not set",
                    style: AppTheme.bodyMedium.copyWith(
                      fontWeight: FontWeight.w600,
                      color: Theme.of(context).brightness == Brightness.dark 
                          ? AppTheme.darkOnSurface 
                          : AppTheme.onSurface,
                    ),
                  ),
                ],
              ),
            ],
          ),
        ),
      ),
    );
  }
}