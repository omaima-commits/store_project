class Category {
  final int categoryId;
  final String name;
  final String? image;
  final int productCount;

  Category({
    required this.categoryId,
    required this.name,
    this.image,
    this.productCount = 0,
  });

  factory Category.fromJson(Map<String, dynamic> json) {
    return Category(
      categoryId: json['categoryId'] ?? 0,
      name: json['name'] ?? '',
      image: json['image'], // Field might be missing in current API
      productCount: (json['products'] as List?)?.length ?? 0,
    );
  }
}

class Product {
  final int productId;
  final int categoryId;
  final String name;
  final String? description;
  final double price;
  final String? status;
  final String? image;
  final double rating;
  final int reviewCount;
  final int? discount;

  Product({
    required this.productId,
    required this.categoryId,
    required this.name,
    this.description,
    required this.price,
    this.status,
    this.image,
    this.rating = 0.0,
    this.reviewCount = 0,
    this.discount,
  });

  factory Product.fromJson(Map<String, dynamic> json) {
    return Product(
      productId: json['productId'] ?? 0,
      categoryId: json['categoryId'] ?? 0,
      name: json['name'] ?? '',
      description: json['description'],
      price: (json['price'] as num?)?.toDouble() ?? 0.0,
      status: json['status'],
      image: json['image'], // Field might be missing in current API
      rating: (json['rating'] as num?)?.toDouble() ?? 4.5, // Default rating for UI
      reviewCount: json['reviewCount'] ?? 10, // Default reviews for UI
      discount: json['discount'],
    );
  }
}
