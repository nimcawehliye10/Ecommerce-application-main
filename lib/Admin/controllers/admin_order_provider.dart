import 'dart:convert';
import 'package:flutter/material.dart';
import 'package:http/http.dart' as http;
import '../models/adminOrderModel.dart';
import 'package:ecommerce_app/constant/constant.dart';

class AdminOrderProvider extends ChangeNotifier {
  List<AdminOrderModel> _orders = [];
  bool _isLoading = false;
  String? _error;

  List<AdminOrderModel> get orders => _orders;
  bool get isLoading => _isLoading;
  String? get error => _error;

  Future<void> fetchOrders() async {
    _isLoading = true;
    _error = null;
    notifyListeners();
    try {
      final response = await http.get(Uri.parse('$baseUrl/orders'));
      if (response.statusCode == 200) {
        final data = jsonDecode(response.body);
        if (response.statusCode == 200) {
          _orders = (data['data'] as List)
              .map((e) => AdminOrderModel.fromJson(e))
              .toList();
        } else {
          _error = 'Unexpected API response';
        }
      } else {
        _error = 'Failed to fetch orders: ${response.statusCode}';
      }
    } catch (e) {
      _error = 'Error: $e';
    } finally {
      _isLoading = false;
      notifyListeners();
    }
  }
}