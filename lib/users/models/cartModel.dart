class cartModel {
  bool? success;
  Data? data;

  cartModel({this.success, this.data});

  cartModel.fromJson(Map<String, dynamic> json) {
    success = json['success'];
    data = json['data'] != null ? new Data.fromJson(json['data']) : null;
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = new Map<String, dynamic>();
    data['success'] = this.success;
    if (this.data != null) {
      data['data'] = this.data!.toJson();
    }
    return data;
  }
}

class Data {
  List<Items>? items;
  Pagination? pagination;
  CartSummary? cartSummary;

  Data({this.items, this.pagination, this.cartSummary});

  Data.fromJson(Map<String, dynamic> json) {
    if (json['items'] != null) {
      items = <Items>[];
      json['items'].forEach((v) {
        items!.add(new Items.fromJson(v));
      });
    }
    pagination = json['pagination'] != null
        ? new Pagination.fromJson(json['pagination'])
        : null;
    cartSummary = json['cartSummary'] != null
        ? new CartSummary.fromJson(json['cartSummary'])
        : null;
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = new Map<String, dynamic>();
    if (this.items != null) {
      data['items'] = this.items!.map((v) => v.toJson()).toList();
    }
    if (this.pagination != null) {
      data['pagination'] = this.pagination!.toJson();
    }
    if (this.cartSummary != null) {
      data['cartSummary'] = this.cartSummary!.toJson();
    }
    return data;
  }
}

class Items {
  String? sId;
  ProductId? productId;
  int? quantity;
  String? userId;
  String? createdAt;
  String? updatedAt;
  int? iV;

  Items(
      {this.sId,
      this.productId,
      this.quantity,
      this.userId,
      this.createdAt,
      this.updatedAt,
      this.iV});

  Items.fromJson(Map<String, dynamic> json) {
    sId = json['_id'];
    productId = json['productId'] != null
        ? new ProductId.fromJson(json['productId'])
        : null;
    quantity = json['quantity'];
    userId = json['userId'];
    createdAt = json['createdAt'];
    updatedAt = json['updatedAt'];
    iV = json['__v'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = new Map<String, dynamic>();
    data['_id'] = this.sId;
    if (this.productId != null) {
      data['productId'] = this.productId!.toJson();
    }
    data['quantity'] = this.quantity;
    data['userId'] = this.userId;
    data['createdAt'] = this.createdAt;
    data['updatedAt'] = this.updatedAt;
    data['__v'] = this.iV;
    return data;
  }
}

class ProductId {
  String? sId;
  String? title;
  String? slug;
  double? price;
  int? stock;
  List<Images>? images;

  ProductId(
      {this.sId, this.title, this.slug, this.price, this.stock, this.images});

  ProductId.fromJson(Map<String, dynamic> json) {
    sId = json['_id'];
    title = json['title'];
    slug = json['slug'];
    // Handle both int and double price values
    var priceValue = json['price'];
    if (priceValue is int) {
      price = priceValue.toDouble();
    } else if (priceValue is double) {
      price = priceValue;
    } else {
      price = null;
    }
    stock = json['stock'];
    if (json['images'] != null) {
      images = <Images>[];
      json['images'].forEach((v) {
        images!.add(new Images.fromJson(v));
      });
    }
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = new Map<String, dynamic>();
    data['_id'] = this.sId;
    data['title'] = this.title;
    data['slug'] = this.slug;
    data['price'] = this.price;
    data['stock'] = this.stock;
    if (this.images != null) {
      data['images'] = this.images!.map((v) => v.toJson()).toList();
    }
    return data;
  }
}

class Images {
  String? url;
  List<String>? labels;
  String? sId;

  Images({this.url, this.labels, this.sId});

  Images.fromJson(Map<String, dynamic> json) {
    url = json['url'];
    labels = json['labels'].cast<String>();
    sId = json['_id'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = new Map<String, dynamic>();
    data['url'] = this.url;
    data['labels'] = this.labels;
    data['_id'] = this.sId;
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
    final Map<String, dynamic> data = new Map<String, dynamic>();
    data['total'] = this.total;
    data['page'] = this.page;
    data['pages'] = this.pages;
    return data;
  }
}

class CartSummary {
  Null? nId;
  int? totalItems;
  double? totalValue;

  CartSummary({this.nId, this.totalItems, this.totalValue});

  CartSummary.fromJson(Map<String, dynamic> json) {
    nId = json['_id'];
    totalItems = json['totalItems'];
    var val = json['totalValue'];
    if (val is int) {
      totalValue = val.toDouble();
    } else if (val is double) {
      totalValue = val;
    } else {
      totalValue = 0.0;
    }
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = new Map<String, dynamic>();
    data['_id'] = this.nId;
    data['totalItems'] = this.totalItems;
    data['totalValue'] = this.totalValue;
    return data;
  }
}
