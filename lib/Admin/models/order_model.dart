import 'package:flutter/foundation.dart';

class Order {
  final String id;
  final String userId;
  final String userName;
  final String userEmail;
  final String shippingAddress;
  final List<OrderProduct> products;
  final double totalPrice;
  final String paymentId;
  final String paymentStatus;
  final String paymentMethod;
  final DateTime? createdAt;
  final DateTime? updatedAt;

  Order({
    required this.id,
    required this.userId,
    required this.userName,
    required this.userEmail,
    required this.shippingAddress,
    required this.products,
    required this.totalPrice,
    required this.paymentId,
    required this.paymentStatus,
    required this.paymentMethod,
    this.createdAt,
    this.updatedAt,
  });

  factory Order.fromJson(Map<String, dynamic> json) {
    try {
      final user = json['userId'] ?? {};
      return Order(
        id: json['_id']?.toString() ?? '',
        userId: user is Map ? user['_id']?.toString() ?? '' : user?.toString() ?? '',
        userName: user is Map ? user['fullname']?.toString() ?? '' : '',
        userEmail: user is Map ? user['email']?.toString() ?? '' : '',
        shippingAddress: json['shippingAddress'] is Map ? (json['shippingAddress']['street'] ?? '') : '',
        products: (json['products'] as List? ?? [])
            .map((p) => OrderProduct.fromJson(p as Map<String, dynamic>))
            .toList(),
        totalPrice: (json['totalPrice'] as num?)?.toDouble() ?? 0.0,
        paymentId: json['paymentId']?.toString() ?? '',
        paymentStatus: json['paymentStatus']?.toString() ?? 'pending',
        paymentMethod: json['paymentMethod']?.toString() ?? '',
        createdAt: json['createdAt'] != null ? DateTime.tryParse(json['createdAt'].toString()) : null,
        updatedAt: json['updatedAt'] != null ? DateTime.tryParse(json['updatedAt'].toString()) : null,
      );
    } catch (e) {
      debugPrint('Error parsing Order from JSON: $e');
      debugPrint('JSON data: $json');
      rethrow;
    }
  }
}

class OrderProduct {
  final String productId;
  final String productTitle;
  final List<dynamic> productImages;
  final int quantity;
  final double price;

  OrderProduct({
    required this.productId,
    required this.productTitle,
    required this.productImages,
    required this.quantity,
    required this.price,
  });

  factory OrderProduct.fromJson(Map<String, dynamic> json) {
    try {
      final product = json['productId'] ?? {};
      return OrderProduct(
        productId: product is Map ? product['_id']?.toString() ?? '' : product?.toString() ?? '',
        productTitle: product is Map ? product['title']?.toString() ?? '' : '',
        productImages: product is Map ? (product['images'] ?? []) : [],
        quantity: (json['quantity'] as num?)?.toInt() ?? 0,
        price: (json['price'] as num?)?.toDouble() ?? 0.0,
      );
    } catch (e) {
      debugPrint('Error parsing OrderProduct from JSON: $e');
      debugPrint('JSON data: $json');
      rethrow;
    }
  }
} 