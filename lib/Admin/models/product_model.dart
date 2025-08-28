class Category {
  final String id;
  final String name;
  final String slug;
  final String description;

  Category({
    required this.id,
    required this.name,
    required this.slug,
    required this.description,
  });

  factory Category.fromJson(Map<String, dynamic> json) {
    return Category(
      id: json['_id'] ?? '',
      name: json['name'] ?? '',
      slug: json['slug'] ?? '',
      description: json['description'] ?? '',
    );
  }

  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      other is Category && runtimeType == other.runtimeType && id == other.id;

  @override
  int get hashCode => id.hashCode;
}

class Product {
  final String id;
  final String title;
  final String description;
  final double price;
  final int stock;
  final String slug;
  final List<dynamic> images;
  final Category? category;

  Product({
    required this.id,
    required this.title,
    required this.description,
    required this.price,
    required this.stock,
    required this.slug,
    required this.images,
    this.category,
  });

  String get imageUrl => images.isNotEmpty && images[0]['url'] != null ? images[0]['url'] : '';

  factory Product.fromJson(Map<String, dynamic> json) {
    return Product(
      id: json['_id'],
      title: json['title'],
      description: json['description'] ?? '',
      price: (json['price'] as num).toDouble(),
      stock: json['stock'] ?? 0,
      slug: json['slug'],
      images: json['images'] ?? [],
      category: json['categoryId'] != null && json['categoryId'] is Map<String, dynamic>
          ? Category.fromJson(json['categoryId'])
          : null,
    );
  }
}