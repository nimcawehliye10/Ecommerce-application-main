class ProductModelt {
  final String title, slug, description, categoryId;
  final double price;
  final int stock;
  final List<String> images;

  ProductModelt({
    required this.title,
    required this.slug,
    required this.description,
    required this.price,
    required this.categoryId,
    required this.stock,
    required this.images,
  });

  factory ProductModelt.fromJson(Map<String, dynamic> j) {
    return ProductModelt(
      title: j['title'],
      slug: j['slug'],
      description: j['description'] ?? '',
      price: (j['price'] as num).toDouble(),
      categoryId: j['categoryId'] is Map ? j['categoryId']['_id'] : j['categoryId'],
      stock: j['stock'] as int,
      images: (j['images'] as List).map((i) => i['url'] as String).toList(),
    );
  }
}
