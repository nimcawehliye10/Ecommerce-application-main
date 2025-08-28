import 'package:flutter/material.dart';
import 'package:http/http.dart' as http;
import 'dart:convert';
import 'dart:math';
import 'package:ecommerce_app/Admin/models/payment_transaction_model.dart';
import 'package:ecommerce_app/constant/constant.dart';
import 'package:ecommerce_app/users/models/cartModel.dart';
import 'package:ecommerce_app/service/PaymentService.dart';

class PaymentProvider with ChangeNotifier {
  bool _isLoading = false;
  String _errorMessage = '';
  List<PaymentTransactionModel> _transactions = [];
  PaymentTransactionModel? _currentTransaction;
  bool _simulateFailure = false; // For testing payment failures

  bool get isLoading => _isLoading;
  String get errorMessage => _errorMessage;
  List<PaymentTransactionModel> get transactions => _transactions;
  PaymentTransactionModel? get currentTransaction => _currentTransaction;
  
  // Toggle simulation mode for testing
  void toggleSimulateFailure() {
    _simulateFailure = !_simulateFailure;
    notifyListeners();
  }
  
  bool get simulateFailure => _simulateFailure;

  // Process payment for cart items
  Future<bool> processPayment({
    required String userId,
    required String userName,
    required String paymentMethod,
    required String phoneNumber,
    required String shippingAddress,
    required List<Items> cartItems,
    required double totalAmount,
  }) async {
    _isLoading = true;
    _errorMessage = '';
    notifyListeners();

    try {
      // For testing: simulate payment failure if enabled
      if (_simulateFailure) {
        await Future.delayed(Duration(seconds: 2));
        _isLoading = false;
        _errorMessage = 'Payment declined. Please try another payment method.';
        notifyListeners();
        return false;
      }
      
      // Verify payment with phone number
      final paymentVerification = await PaymentService.verifyPayment(
        phoneNumber: phoneNumber,
        paymentMethod: paymentMethod,
        amount: totalAmount,
      );
      
      // If payment verification failed
      if (!paymentVerification['success']) {
        _isLoading = false;
        _errorMessage = paymentVerification['message'];
        notifyListeners();
        return false;
      }
      
      // Payment verification succeeded, create transactions
      final transactionId = paymentVerification['transactionId'];
      
      // Create a payment transaction for each cart item
      for (var item in cartItems) {
        final transaction = PaymentTransactionModel(
          id: transactionId,
          orderId: DateTime.now().millisecondsSinceEpoch.toString(),
          userId: userId,
          userName: userName,
          productId: item.productId?.sId,
          productName: item.productId?.title,
          productImage: item.productId?.images?.isNotEmpty == true 
              ? item.productId!.images![0].url 
              : null,
          quantity: item.quantity,
          price: item.productId?.price,
          totalAmount: (item.quantity ?? 0) * (item.productId?.price ?? 0),
          status: 'paid', // Mark as paid since verification succeeded
          paymentMethod: paymentMethod,
          orderDate: DateTime.now().toIso8601String(),
          shippingAddress: shippingAddress,
          phoneNumber: phoneNumber,
        );
        
        // Add to local transactions list
        _transactions.add(transaction);
        _currentTransaction = transaction;
      }

      _isLoading = false;
      notifyListeners();
      return true;
    } catch (e) {
      _isLoading = false;
      _errorMessage = 'Payment processing failed: ${e.toString()}';
      notifyListeners();
      return false;
    }
  }

  // Update payment status (e.g., from pending to paid)
  Future<bool> updatePaymentStatus({
    required String transactionId,
    required String newStatus,
  }) async {
    _isLoading = true;
    notifyListeners();

    try {
      // Find the transaction in our local list
      final index = _transactions.indexWhere((t) => t.id == transactionId);
      if (index != -1) {
        // Create a new transaction with updated status
        final updatedTransaction = PaymentTransactionModel(
          id: _transactions[index].id,
          orderId: _transactions[index].orderId,
          userId: _transactions[index].userId,
          userName: _transactions[index].userName,
          productId: _transactions[index].productId,
          productName: _transactions[index].productName,
          productImage: _transactions[index].productImage,
          quantity: _transactions[index].quantity,
          price: _transactions[index].price,
          totalAmount: _transactions[index].totalAmount,
          status: newStatus,
          paymentMethod: _transactions[index].paymentMethod,
          orderDate: _transactions[index].orderDate,
          shippingAddress: _transactions[index].shippingAddress,
          phoneNumber: _transactions[index].phoneNumber,
        );

        // In a real app, you would send this to your backend
        // For now, we'll simulate a successful API call
        await Future.delayed(Duration(seconds: 1));
        
        // Update the transaction in our local list
        _transactions[index] = updatedTransaction;
        _isLoading = false;
        notifyListeners();
        return true;
      } else {
        _isLoading = false;
        _errorMessage = 'Transaction not found';
        notifyListeners();
        return false;
      }
    } catch (e) {
      _isLoading = false;
      _errorMessage = 'Failed to update payment status: ${e.toString()}';
      notifyListeners();
      return false;
    }
  }

  // Get payment history for a user
  Future<void> getPaymentHistory(String userId) async {
    _isLoading = true;
    _errorMessage = '';
    notifyListeners();

    try {
      // In a real app, you would fetch this from your backend
      // For now, we'll return the local transactions that match the userId
      await Future.delayed(Duration(seconds: 1));
      
      _isLoading = false;
      notifyListeners();
    } catch (e) {
      _isLoading = false;
      _errorMessage = 'Failed to get payment history: ${e.toString()}';
      notifyListeners();
    }
  }

  // Clear current transaction
  void clearCurrentTransaction() {
    _currentTransaction = null;
    notifyListeners();
  }
} 