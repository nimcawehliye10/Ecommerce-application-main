class AdminOrderModel {
  String? id;
  String? userId;
  String? shippingAddress;
  List<OrderProduct>? products;
  double? totalPrice;
  String? paymentId;
  String? paymentStatus;
  String? paymentMethod;
  String? createdAt;
  String? updatedAt;

  AdminOrderModel({
    this.id,
    this.userId,
    this.shippingAddress,
    this.products,
    this.totalPrice,
    this.paymentId,
    this.paymentStatus,
    this.paymentMethod,
    this.createdAt,
    this.updatedAt,
  });

  factory AdminOrderModel.fromJson(Map<String, dynamic> json) {
    return AdminOrderModel(
      id: json['_id'],
      userId: json['userId'],
      shippingAddress: json['shippingAddress'],
      products: json['products'] != null
          ? List<OrderProduct>.from(
              (json['products'] as List).map((x) => OrderProduct.fromJson(x)))
          : [],
      totalPrice: (json['totalPrice'] is int)
          ? (json['totalPrice'] as int).toDouble()
          : json['totalPrice'],
      paymentId: json['paymentId'],
      paymentStatus: json['paymentStatus'],
      paymentMethod: json['paymentMethod'],
      createdAt: json['createdAt'],
      updatedAt: json['updatedAt'],
    );
  }
}

class OrderProduct {
  String? productId;
  int? quantity;
  double? price;

  OrderProduct({this.productId, this.quantity, this.price});

  factory OrderProduct.fromJson(Map<String, dynamic> json) {
    return OrderProduct(
      productId: json['productId'],
      quantity: json['quantity'],
      price: (json['price'] is int)
          ? (json['price'] as int).toDouble()
          : json['price'],
    );
  }
} 