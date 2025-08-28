class productModel {
  String? sId;
  String? title;
  String? slug;
  String? description;
  double? price;
  CategoryId? categoryId;
  int? stock;
  List<Images>? images;
  int? averageRating;
  int? numReviews;
  bool? active;
  String? createdAt;
  String? updatedAt;
  int? iV;

  productModel({
    this.sId,
    this.title,
    this.slug,
    this.description,
    this.price,
    this.categoryId,
    this.stock,
    this.images,
    this.averageRating,
    this.numReviews,
    this.active,
    this.createdAt,
    this.updatedAt,
    this.iV,
  });

  productModel.fromJson(Map<String, dynamic> json) {
    sId = json['_id'];
    title = json['title'];
    slug = json['slug'];
    description = json['description'];

    // Ensure price is handled as double, regardless of whether it's received as int or double
    price = (json['price'] is int) ? (json['price'] as int).toDouble() : json['price'];

    // Handle categoryId and images, ensuring they are non-null before calling their respective toJson methods
    categoryId = json['categoryId'] != null ? CategoryId.fromJson(json['categoryId']) : null;
    stock = json['stock'];

    // Check if images are not null and convert them to a List<Images>
    if (json['images'] != null) {
      images = <Images>[];
      json['images'].forEach((v) {
        images!.add(Images.fromJson(v));
      });
    }

    averageRating = json['averageRating'];
    numReviews = json['numReviews'];
    active = json['active'];
    createdAt = json['createdAt'];
    updatedAt = json['updatedAt'];
    iV = json['__v'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = Map<String, dynamic>();
    data['_id'] = this.sId;
    data['title'] = this.title;
    data['slug'] = this.slug;
    data['description'] = this.description;
    data['price'] = this.price;
    
    // Ensure categoryId is serialized if non-null
    if (this.categoryId != null) {
      data['categoryId'] = this.categoryId!.toJson();
    }

    data['stock'] = this.stock;

    // If images are available, serialize each item in the list
    if (this.images != null) {
      data['images'] = this.images!.map((v) => v.toJson()).toList();
    }

    data['averageRating'] = this.averageRating;
    data['numReviews'] = this.numReviews;
    data['active'] = this.active;
    data['createdAt'] = this.createdAt;
    data['updatedAt'] = this.updatedAt;
    data['__v'] = this.iV;

    return data;
  }
}

class CategoryId {
  String? sId;
  String? name;
  String? slug;

  CategoryId({this.sId, this.name, this.slug});

  CategoryId.fromJson(Map<String, dynamic> json) {
    sId = json['_id'];
    name = json['name'];
    slug = json['slug'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = Map<String, dynamic>();
    data['_id'] = this.sId;
    data['name'] = this.name;
    data['slug'] = this.slug;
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
    labels = List<String>.from(json['labels']);
    sId = json['_id'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = Map<String, dynamic>();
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
    final Map<String, dynamic> data = Map<String, dynamic>();
    data['total'] = this.total;
    data['page'] = this.page;
    data['pages'] = this.pages;
    return data;
  }
}
