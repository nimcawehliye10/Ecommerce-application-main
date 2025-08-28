import 'dart:convert';
import 'package:flutter/material.dart';
import 'package:http/http.dart' as http;
import '../models/order_model.dart';
import '../../constant/constant.dart';

class OrderProviders with ChangeNotifier {
  List<Order> _orders = [];
  bool _isLoading = false;
  String? _error;

  List<Order> get orders => _orders;
  bool get isLoading => _isLoading;
  String? get error => _error;

  Future<void> fetchOrders() async {
    _isLoading = true;
    _error = null;
    notifyListeners();
    try {
      final response = await http.get(
        Uri.parse('$baseUrl/orders'),
        headers: {'Content-Type': 'application/json'},
      );
      debugPrint('Response status: ${response.statusCode}');
      debugPrint('Response body: ${response.body}');
      if (response.statusCode == 200) {
        final data = json.decode(response.body);
        if (data is Map<String, dynamic> && data['success'] == true && data['data'] is Map<String, dynamic> && data['data']['orders'] is List) {
          final List<dynamic> orderList = data['data']['orders'];
          _orders = orderList.map((json) => Order.fromJson(json)).toList();
          debugPrint('Successfully loaded ${_orders.length} orders');
          _error = null;
        } else {
          _error = 'Invalid response format for orders.';
          debugPrint('Invalid response: ${data}');
        }
      } else {
        _error = 'Failed to load orders: HTTP ${response.statusCode} - ${response.body}';
      }
    } catch (e) {
      _error = 'Failed to load orders: ${e.toString()}';
      debugPrint('Error fetching orders: ${e}');
    }
    _isLoading = false;
    notifyListeners();
  }

  List<Order> getPaidOrders() {
    return _orders.where((o) => o.paymentStatus.toLowerCase() == 'paid').toList();
  }

  List<Order> getPendingOrders() {
    return _orders.where((o) => o.paymentStatus.toLowerCase() == 'pending').toList();
  }
} 