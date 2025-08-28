import 'dart:convert';
import 'package:flutter/material.dart';
import 'package:http/http.dart' as http;
import '../models/order_model.dart';
import '../../constant/constant.dart';
import '../../service/StorageService.dart';

class OrderProvider extends ChangeNotifier {
  List<OrderDetails> orders = [];
  bool isLoading = false;
  String? errorMessage;
  OrderModel? currentOrder;

  // Create a new order
  Future<bool> createOrder({
    required String shippingAddressId,
    required List<Map<String, dynamic>> products,
    required String paymentMethod,
    String? phone,
  }) async {
    isLoading = true;
    errorMessage = null;
    notifyListeners();

    try {
      final userData = await StorageService.getUserData();
      final userId = userData['id'];
      final userPhone = userData['phone'];

      if (userId == null) {
        errorMessage = 'User not logged in';
        return false;
      }

      // Use provided phone or user's phone from storage
      final orderPhone = phone ?? userPhone;
      
      // Validate phone for EVCPLUS payment
      if (paymentMethod == 'EVCPLUS' && (orderPhone == null || orderPhone.isEmpty)) {
        errorMessage = 'Phone number is required for EVCPLUS payment';
        return false;
      }

      final orderData = {
        'userId': userId,
        'shippingAddress': shippingAddressId,
        'products': products,
        'paymentMethod': paymentMethod,
        if (orderPhone != null) 'phone': orderPhone,
      };

      print('Creating order with data: $orderData'); // Debug log

      final response = await http.post(
        Uri.parse('$baseUrl/orders'),
        headers: {'Content-Type': 'application/json'},
        body: jsonEncode(orderData),
      );

      print('Order response status: ${response.statusCode}'); // Debug log
      print('Order response body: ${response.body}'); // Debug log

      if (response.statusCode == 200 || response.statusCode == 201) {
        final responseData = jsonDecode(response.body);
        if (responseData['success'] == true) {
          currentOrder = OrderModel.fromJson(responseData);
          return true;
        } else {
          errorMessage = responseData['message'] ?? 'Failed to create order';
          return false;
        }
      } else {
        final responseData = jsonDecode(response.body);
        errorMessage = responseData['message'] ?? 'Failed to create order. Status: ${response.statusCode}';
        return false;
      }
    } catch (e) {
      print('Error creating order: $e'); // Debug log
      errorMessage = 'Network error: $e';
      return false;
    } finally {
      isLoading = false;
      notifyListeners();
    }
  }

  // Fetch orders for current user
  Future<void> fetchUserOrders() async {
    isLoading = true;
    errorMessage = null;
    notifyListeners();

    try {
      final userData = await StorageService.getUserData();
      final userId = userData['id'];

      if (userId == null) {
        errorMessage = 'User not logged in';
        return;
      }

      final response = await http.get(
        Uri.parse('$baseUrl/orders?userId=$userId'),
      );

      print('Fetch orders response status: ${response.statusCode}'); // Debug log
      print('Fetch orders response body: ${response.body}'); // Debug log

      if (response.statusCode == 200) {
        final responseData = jsonDecode(response.body);
        if (responseData['success'] == true) {
          final ordersListModel = OrdersListModel.fromJson(responseData);
          orders = ordersListModel.data?.orders ?? [];
        } else {
          errorMessage = responseData['message'] ?? 'Failed to fetch orders';
        }
      } else {
        final responseData = jsonDecode(response.body);
        errorMessage = responseData['message'] ?? 'Failed to fetch orders. Status: ${response.statusCode}';
      }
    } catch (e) {
      print('Error fetching orders: $e'); // Debug log
      errorMessage = 'Network error: $e';
    } finally {
      isLoading = false;
      notifyListeners();
    }
  }

  // Get order by ID
  Future<OrderDetails?> getOrderById(String orderId) async {
    isLoading = true;
    errorMessage = null;
    notifyListeners();

    try {
      final response = await http.get(
        Uri.parse('$baseUrl/orders/$orderId'),
      );

      print('Get order by ID response status: ${response.statusCode}'); // Debug log
      print('Get order by ID response body: ${response.body}'); // Debug log

      if (response.statusCode == 200) {
        final responseData = jsonDecode(response.body);
        if (responseData['success'] == true) {
          return OrderDetails.fromJson(responseData['data']['order']);
        } else {
          errorMessage = responseData['message'] ?? 'Failed to fetch order';
          return null;
        }
      } else {
        final responseData = jsonDecode(response.body);
        errorMessage = responseData['message'] ?? 'Failed to fetch order. Status: ${response.statusCode}';
        return null;
      }
    } catch (e) {
      print('Error fetching order: $e'); // Debug log
      errorMessage = 'Network error: $e';
      return null;
    } finally {
      isLoading = false;
      notifyListeners();
    }
  }

  // Clear current order
  void clearCurrentOrder() {
    currentOrder = null;
    notifyListeners();
  }

  // Get order status color
  Color getOrderStatusColor(String? status) {
    switch (status?.toLowerCase()) {
      case 'pending':
        return Colors.orange;
      case 'confirmed':
        return Colors.blue;
      case 'processing':
        return Colors.purple;
      case 'shipped':
        return Colors.indigo;
      case 'delivered':
        return Colors.green;
      case 'cancelled':
        return Colors.red;
      default:
        return Colors.grey;
    }
  }

  // Get payment status color
  Color getPaymentStatusColor(String? status) {
    switch (status?.toLowerCase()) {
      case 'pending':
        return Colors.orange;
      case 'paid':
        return Colors.green;
      case 'failed':
        return Colors.red;
      case 'refunded':
        return Colors.blue;
      default:
        return Colors.grey;
    }
  }
}