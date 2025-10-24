// lib/add_order_screen.dart

import 'dart:convert';
import 'package:flutter/material.dart';
import 'package:http/http.dart' as http;

import 'app_config.dart';
import 'models.dart';
import 'app_theme.dart';

class AddOrderScreen extends StatefulWidget {
  const AddOrderScreen({super.key});

  @override
  State<AddOrderScreen> createState() => _AddOrderScreenState();
}

class _AddOrderScreenState extends State<AddOrderScreen> {
  // A key to identify and manage the form
  final _formKey = GlobalKey<FormState>();

  // Controllers for each text field
  final _styleNoController = TextEditingController();
  final _customerNameController = TextEditingController();
  final _quantityController = TextEditingController();

  bool _isLoading = false;

  // Handles the API call and form submission
  Future<void> _submitOrder() async {
    // This triggers the validation logic in each TextFormField
    if (!_formKey.currentState!.validate()) {
      return; // If validation fails, do nothing
    }

    setState(() => _isLoading = true);

    try {
      final order = SetOrder(
        style: _styleNoController.text.trim(),
        customername: _customerNameController.text.trim(),
        quantity: int.parse(_quantityController.text.trim()),
      );

      final url = Uri.parse('$baseUrl/setorders'); // Use your actual endpoint
      final response = await http.post(
        url,
        headers: {'Content-Type': 'application/json'},
        body: jsonEncode(order.toJson()),
      );

      if (response.statusCode == 200 && mounted) {
        CustomSnackbar.showSuccess(context, "Order added successfully!");
        // Pop the screen and return `true` to signal success.
        // This is the equivalent of setResult(RESULT_OK) and finish().
        Navigator.of(context).pop(true);
      } else {
        CustomSnackbar.showError(context, "Failed to add order: ${response.body}");
      }
    } catch (e) {
      CustomSnackbar.showError(context, "An error occurred: $e");
    } finally {
      if (mounted) {
        setState(() => _isLoading = false);
      }
    }
  }

  @override
  void dispose() {
    _styleNoController.dispose();
    _customerNameController.dispose();
    _quantityController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Theme.of(context).brightness == Brightness.dark 
          ? AppTheme.darkBackground 
          : AppTheme.background,
      appBar: AppBar(
        title: Text(
          "Add New Order",
          style: Theme.of(context).textTheme.titleLarge?.copyWith(
            color: AppTheme.onPrimary,
          ),
        ),
        backgroundColor: AppTheme.primary,
        foregroundColor: AppTheme.onPrimary,
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(24.0),
        child: Form(
          key: _formKey,
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Row(
                children: [
                  const Icon(Icons.add_shopping_cart, color: AppTheme.primary),
                  const SizedBox(width: 12),
                  Text(
                    "Add New Order",
                    style: AppTheme.headlineSmall.copyWith(
                      color: Theme.of(context).brightness == Brightness.dark 
                          ? AppTheme.darkOnSurface 
                          : AppTheme.onSurface,
                      fontWeight: FontWeight.w600,
                    ),
                  ),
                ],
              ),
              const SizedBox(height: 8),
              Text(
                "Fill in the order details below",
                style: AppTheme.bodyMedium.copyWith(
                  color: Theme.of(context).brightness == Brightness.dark 
                      ? AppTheme.darkOnSurfaceVariant 
                      : AppTheme.onSurfaceVariant,
                ),
              ),
              const SizedBox(height: 32),

              // Style No TextFormField with validation
              TextFormField(
                controller: _styleNoController,
                decoration: Theme.of(context).brightness == Brightness.dark 
                    ? AppTheme.darkInputDecoration("Style No")
                    : AppTheme.inputDecoration("Style No"),
                validator: (value) {
                  if (value == null || value.trim().isEmpty) {
                    return 'Please enter Style No';
                  }
                  return null;
                },
              ),
              const SizedBox(height: 16),

              // Customer Name TextFormField with validation
              TextFormField(
                controller: _customerNameController,
                decoration: Theme.of(context).brightness == Brightness.dark 
                    ? AppTheme.darkInputDecoration("Customer Name")
                    : AppTheme.inputDecoration("Customer Name"),
                validator: (value) {
                  if (value == null || value.trim().isEmpty) {
                    return 'Please enter Customer Name';
                  }
                  return null;
                },
              ),
              const SizedBox(height: 16),

              // Quantity TextFormField with validation
              TextFormField(
                controller: _quantityController,
                keyboardType: TextInputType.number,
                decoration: Theme.of(context).brightness == Brightness.dark 
                    ? AppTheme.darkInputDecoration("Quantity")
                    : AppTheme.inputDecoration("Quantity"),
                validator: (value) {
                  if (value == null || value.trim().isEmpty) {
                    return 'Please enter Quantity';
                  }
                  final quantity = int.tryParse(value);
                  if (quantity == null) {
                    return 'Please enter a valid number';
                  }
                  if (quantity <= 0) {
                    return 'Quantity must be greater than 0';
                  }
                  return null;
                },
              ),
              const SizedBox(height: 32),

              // Submit Button
              SizedBox(
                width: double.infinity,
                height: 56,
                child: ElevatedButton(
                  onPressed: _isLoading ? null : _submitOrder,
                  style: AppTheme.primaryButtonStyle,
                  child: _isLoading
                      ? const CircularProgressIndicator(color: AppTheme.onPrimary)
                      : Text(
                          "Submit Order",
                          style: Theme.of(context).textTheme.labelLarge?.copyWith(
                            color: AppTheme.onPrimary,
                          ),
                        ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}