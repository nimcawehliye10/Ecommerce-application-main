import 'dart:convert';
import 'package:http/http.dart' as http;
import 'package:ecommerce_app/constant/constant.dart';

class PaymentService {
  // Verify phone number for payment
  // This is a simulation of a real payment verification service
  static Future<Map<String, dynamic>> verifyPayment({
    required String phoneNumber,
    required String paymentMethod,
    required double amount,
  }) async {
    try {
      // In a real app, you would make an API call to your payment gateway
      // For example:
      // final response = await http.post(
      //   Uri.parse('$baseUrl/payments/verify'),
      //   headers: {'Content-Type': 'application/json'},
      //   body: jsonEncode({
      //     'phoneNumber': phoneNumber,
      //     'paymentMethod': paymentMethod,
      //     'amount': amount,
      //   }),
      // );
      
      // For simulation purposes, we'll check if the phone number meets certain criteria
      // In a real app, this would be handled by your payment gateway
      
      // Simulate network delay
      await Future.delayed(Duration(seconds: 2));
      
      // Phone number validation rules for simulation:
      // 1. Must be at least 9 digits
      // 2. For testing: numbers ending with even digits succeed, odd digits fail
      
      // Remove any non-digit characters
      final cleanPhone = phoneNumber.replaceAll(RegExp(r'[^0-9]'), '');
      
      if (cleanPhone.length < 9) {
        return {
          'success': false,
          'message': 'Invalid phone number. Must be at least 9 digits.',
          'transactionId': null,
        };
      }
      
      // Check last digit for simulation purposes
      final lastDigit = int.parse(cleanPhone[cleanPhone.length - 1]);
      final isSuccess = lastDigit % 2 == 0; // Even numbers succeed
      
      if (isSuccess) {
        return {
          'success': true,
          'message': 'Payment successful',
          'transactionId': 'TXN_${DateTime.now().millisecondsSinceEpoch}',
        };
      } else {
        return {
          'success': false,
          'message': 'Payment declined. Please check your account balance or try another payment method.',
          'transactionId': null,
        };
      }
    } catch (e) {
      return {
        'success': false,
        'message': 'Payment verification failed: ${e.toString()}',
        'transactionId': null,
      };
    }
  }
} 