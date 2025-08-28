class PaymentTransactionModel {
  final String? id;
  final String? orderId;
  final String? userId;
  final String? userName;
  final String? productId;
  final String? productName;
  final String? productImage;
  final int? quantity;
  final double? price;
  final double? totalAmount;
  final String? status; // 'pending' or 'paid'
  final String? paymentMethod;
  final String? orderDate;
  final String? shippingAddress;
  final String? phoneNumber;

  PaymentTransactionModel({
    this.id,
    this.orderId,
    this.userId,
    this.userName,
    this.productId,
    this.productName,
    this.productImage,
    this.quantity,
    this.price,
    this.totalAmount,
    this.status,
    this.paymentMethod,
    this.orderDate,
    this.shippingAddress,
    this.phoneNumber,
  });

  factory PaymentTransactionModel.fromJson(Map<String, dynamic> json) {
    return PaymentTransactionModel(
      id: json['_id'],
      orderId: json['orderId'],
      userId: json['userId'],
      userName: json['userName'],
      productId: json['productId'],
      productName: json['productName'],
      productImage: json['productImage'],
      quantity: json['quantity'],
      price: json['price']?.toDouble(),
      totalAmount: json['totalAmount']?.toDouble(),
      status: json['status'],
      paymentMethod: json['paymentMethod'],
      orderDate: json['orderDate'],
      shippingAddress: json['shippingAddress'],
      phoneNumber: json['phoneNumber'],
    );
  }

  Map<String, dynamic> toJson() {
    return {
      '_id': id,
      'orderId': orderId,
      'userId': userId,
      'userName': userName,
      'productId': productId,
      'productName': productName,
      'productImage': productImage,
      'quantity': quantity,
      'price': price,
      'totalAmount': totalAmount,
      'status': status,
      'paymentMethod': paymentMethod,
      'orderDate': orderDate,
      'shippingAddress': shippingAddress,
      'phoneNumber': phoneNumber,
    };
  }
}

