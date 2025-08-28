class OrderModel {
  bool? success;
  String? message;
  OrderData? data;

  OrderModel({this.success, this.message, this.data});

  OrderModel.fromJson(Map<String, dynamic> json) {
    success = json['success'];
    message = json['message'];
    data = json['data'] != null ? OrderData.fromJson(json['data']) : null;
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = <String, dynamic>{};
    data['success'] = success;
    data['message'] = message;
    if (this.data != null) {
      data['data'] = this.data!.toJson();
    }
    return data;
  }
}

class OrderData {
  String? id;
  String? userId;
  String? shippingAddress;
  List<OrderProduct>? products;
  double? totalPrice;
  String? paymentId;
  String? paymentStatus;
  String? paymentMethod;
  String? phone;
  String? createdAt;
  String? updatedAt;

  OrderData({
    this.id,
    this.userId,
    this.shippingAddress,
    this.products,
    this.totalPrice,
    this.paymentId,
    this.paymentStatus,
    this.paymentMethod,
    this.phone,
    this.createdAt,
    this.updatedAt,
  });

  OrderData.fromJson(Map<String, dynamic> json) {
    id = json['_id'];
    userId = json['userId'];
    shippingAddress = json['shippingAddress'];
    if (json['products'] != null) {
      products = <OrderProduct>[];
      json['products'].forEach((v) {
        products!.add(OrderProduct.fromJson(v));
      });
    }
    totalPrice = json['totalPrice']?.toDouble();
    paymentId = json['paymentId'];
    paymentStatus = json['paymentStatus'];
    paymentMethod = json['paymentMethod'];
    phone = json['phone'];
    createdAt = json['createdAt'];
    updatedAt = json['updatedAt'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = <String, dynamic>{};
    data['_id'] = id;
    data['userId'] = userId;
    data['shippingAddress'] = shippingAddress;
    if (products != null) {
      data['products'] = products!.map((v) => v.toJson()).toList();
    }
    data['totalPrice'] = totalPrice;
    data['paymentId'] = paymentId;
    data['paymentStatus'] = paymentStatus;
    data['paymentMethod'] = paymentMethod;
    data['phone'] = phone;
    data['createdAt'] = createdAt;
    data['updatedAt'] = updatedAt;
    return data;
  }
}

class OrderProduct {
  String? productId;
  int? quantity;
  double? price;

  OrderProduct({this.productId, this.quantity, this.price});

  OrderProduct.fromJson(Map<String, dynamic> json) {
    productId = json['productId'];
    quantity = json['quantity'];
    price = json['price']?.toDouble();
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = <String, dynamic>{};
    data['productId'] = productId;
    data['quantity'] = quantity;
    data['price'] = price;
    return data;
  }
}

// Model for fetching orders list
class OrdersListModel {
  bool? success;
  OrdersListData? data;

  OrdersListModel({this.success, this.data});

  OrdersListModel.fromJson(Map<String, dynamic> json) {
    success = json['success'];
    data = json['data'] != null ? OrdersListData.fromJson(json['data']) : null;
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = <String, dynamic>{};
    data['success'] = success;
    if (this.data != null) {
      data['data'] = this.data!.toJson();
    }
    return data;
  }
}

class OrdersListData {
  List<OrderDetails>? orders;
  Pagination? pagination;
  Statistics? statistics;

  OrdersListData({this.orders, this.pagination, this.statistics});

  OrdersListData.fromJson(Map<String, dynamic> json) {
    if (json['orders'] != null) {
      orders = <OrderDetails>[];
      json['orders'].forEach((v) {
        orders!.add(OrderDetails.fromJson(v));
      });
    }
    pagination = json['pagination'] != null ? Pagination.fromJson(json['pagination']) : null;
    statistics = json['statistics'] != null ? Statistics.fromJson(json['statistics']) : null;
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = <String, dynamic>{};
    if (orders != null) {
      data['orders'] = orders!.map((v) => v.toJson()).toList();
    }
    if (pagination != null) {
      data['pagination'] = pagination!.toJson();
    }
    if (statistics != null) {
      data['statistics'] = statistics!.toJson();
    }
    return data;
  }
}

class OrderDetails {
  String? id;
  UserInfo? userId;
  List<OrderProductDetails>? products;
  ShippingAddress? shippingAddress;
  double? totalPrice;
  String? paymentId;
  String? paymentStatus;
  String? paymentMethod;
  String? phone;
  String? createdAt;
  String? updatedAt;

  OrderDetails({
    this.id,
    this.userId,
    this.products,
    this.shippingAddress,
    this.totalPrice,
    this.paymentId,
    this.paymentStatus,
    this.paymentMethod,
    this.phone,
    this.createdAt,
    this.updatedAt,
  });

  OrderDetails.fromJson(Map<String, dynamic> json) {
    id = json['_id'];
    userId = json['userId'] != null ? UserInfo.fromJson(json['userId']) : null;
    if (json['products'] != null) {
      products = <OrderProductDetails>[];
      json['products'].forEach((v) {
        products!.add(OrderProductDetails.fromJson(v));
      });
    }
    shippingAddress = json['shippingAddress'] != null ? ShippingAddress.fromJson(json['shippingAddress']) : null;
    totalPrice = json['totalPrice']?.toDouble();
    paymentId = json['paymentId'];
    paymentStatus = json['paymentStatus'];
    paymentMethod = json['paymentMethod'];
    phone = json['phone'];
    createdAt = json['createdAt'];
    updatedAt = json['updatedAt'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = <String, dynamic>{};
    data['_id'] = id;
    if (userId != null) {
      data['userId'] = userId!.toJson();
    }
    if (products != null) {
      data['products'] = products!.map((v) => v.toJson()).toList();
    }
    if (shippingAddress != null) {
      data['shippingAddress'] = shippingAddress!.toJson();
    }
    data['totalPrice'] = totalPrice;
    data['paymentId'] = paymentId;
    data['paymentStatus'] = paymentStatus;
    data['paymentMethod'] = paymentMethod;
    data['phone'] = phone;
    data['createdAt'] = createdAt;
    data['updatedAt'] = updatedAt;
    return data;
  }
}

class UserInfo {
  String? id;
  String? fullname;
  String? email;

  UserInfo({this.id, this.fullname, this.email});

  UserInfo.fromJson(Map<String, dynamic> json) {
    id = json['_id'];
    fullname = json['fullname'];
    email = json['email'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = <String, dynamic>{};
    data['_id'] = id;
    data['fullname'] = fullname;
    data['email'] = email;
    return data;
  }
}

class OrderProductDetails {
  ProductInfo? productId;
  int? quantity;
  double? price;

  OrderProductDetails({this.productId, this.quantity, this.price});

  OrderProductDetails.fromJson(Map<String, dynamic> json) {
    productId = json['productId'] != null ? ProductInfo.fromJson(json['productId']) : null;
    quantity = json['quantity'];
    price = json['price']?.toDouble();
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = <String, dynamic>{};
    if (productId != null) {
      data['productId'] = productId!.toJson();
    }
    data['quantity'] = quantity;
    data['price'] = price;
    return data;
  }
}

class ProductInfo {
  String? id;
  String? title;
  List<ProductImage>? images;

  ProductInfo({this.id, this.title, this.images});

  ProductInfo.fromJson(Map<String, dynamic> json) {
    id = json['_id'];
    title = json['title'];
    if (json['images'] != null) {
      images = <ProductImage>[];
      json['images'].forEach((v) {
        images!.add(ProductImage.fromJson(v));
      });
    }
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = <String, dynamic>{};
    data['_id'] = id;
    data['title'] = title;
    if (images != null) {
      data['images'] = images!.map((v) => v.toJson()).toList();
    }
    return data;
  }
}

class ProductImage {
  String? url;
  List<String>? labels;

  ProductImage({this.url, this.labels});

  ProductImage.fromJson(Map<String, dynamic> json) {
    url = json['url'];
    labels = json['labels']?.cast<String>();
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = <String, dynamic>{};
    data['url'] = url;
    data['labels'] = labels;
    return data;
  }
}

class ShippingAddress {
  String? id;
  String? street;
  String? zipCode;
  String? city;
  String? state;
  String? country;
  bool? isDefault;
  String? createdAt;
  String? updatedAt;

  ShippingAddress({
    this.id,
    this.street,
    this.zipCode,
    this.city,
    this.state,
    this.country,
    this.isDefault,
    this.createdAt,
    this.updatedAt,
  });

  ShippingAddress.fromJson(Map<String, dynamic> json) {
    id = json['_id'];
    street = json['street'];
    zipCode = json['zipCode'];
    city = json['city'];
    state = json['state'];
    country = json['country'];
    isDefault = json['isDefault'];
    createdAt = json['createdAt'];
    updatedAt = json['updatedAt'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = <String, dynamic>{};
    data['_id'] = id;
    data['street'] = street;
    data['zipCode'] = zipCode;
    data['city'] = city;
    data['state'] = state;
    data['country'] = country;
    data['isDefault'] = isDefault;
    data['createdAt'] = createdAt;
    data['updatedAt'] = updatedAt;
    return data;
  }
}

class Pagination {
  int? total;
  int? page;
  int? pages;

  Pagination({this.total, this.page, this.pages});

  Pagination.fromJson(Map<String, dynamic> json) {
    total = json['total'];
    page = json['page'];
    pages = json['pages'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = <String, dynamic>{};
    data['total'] = total;
    data['page'] = page;
    data['pages'] = pages;
    return data;
  }
}

class Statistics {
  int? totalOrders;
  double? totalRevenue;
  double? averageOrderValue;

  Statistics({this.totalOrders, this.totalRevenue, this.averageOrderValue});

  Statistics.fromJson(Map<String, dynamic> json) {
    totalOrders = json['totalOrders'];
    totalRevenue = json['totalRevenue']?.toDouble();
    averageOrderValue = json['averageOrderValue']?.toDouble();
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = <String, dynamic>{};
    data['totalOrders'] = totalOrders;
    data['totalRevenue'] = totalRevenue;
    data['averageOrderValue'] = averageOrderValue;
    return data;
  }
}