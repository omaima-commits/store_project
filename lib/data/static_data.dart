import '../models/models.dart';

class StaticData {
  static List<Category> categories = [
    Category(
      categoryId: 1,
      name: 'إلكترونيات',
      image: 'assets/images/1.png',
      productCount: 156,
    ),
    Category(
      categoryId: 2,
      name: 'ساعات ذكية',
      image: 'assets/images/2.png',
      productCount: 89,
    ),
    Category(
      categoryId: 3,
      name: 'بقالة',
      image: 'assets/images/3.png',
      productCount: 423,
    ),
    Category(
      categoryId: 4,
      name: 'خضار وفواكه',
      image: 'assets/images/4.png',
      productCount: 287,
    ),
    Category(
      categoryId: 5,
      name: 'أحذية',
      image: 'assets/images/5.png',
      productCount: 234,
    ),
    Category(
      categoryId: 6,
      name: 'كاميرات',
      image: 'assets/images/6.png',
      productCount: 67,
    ),
    Category(
      categoryId: 7,
      name: 'سماعات',
      image: 'assets/images/7.png',
      productCount: 145,
    ),
    Category(
      categoryId: 8,
      name: 'ملابس',
      image: 'assets/images/8.png',
      productCount: 312,
    ),
    Category(
      categoryId: 9,
      name: 'منزل وديكور',
      image: 'assets/images/9.png',
      productCount: 198,
    ),
    Category(
      categoryId: 10,
      name: 'حواسيب محمولة',
      image: 'assets/images/10.png',
      productCount: 78,
    ),
  ];

  static List<Product> products = [
    Product(
      productId: 1,
      name: 'هاتف ذكي برو',
      categoryId: 1,
      //categoryName: 'إلكترونيات',
      price: 899700,
      //oldPrice: 1049700,
      rating: 4.8,
      reviewCount: 342,
      image: 'assets/images/11.png',
      description: 'هاتف ذكي متطور مع شاشة رائعة وكاميرا احترافية.',
      discount: 15,
    ),
    Product(
      productId: 2,
      name: 'تابلت محمول',
      categoryId: 1,
      //categoryName: 'إلكترونيات',
      price: 449700,
      rating: 4.5,
      reviewCount: 156,
      image: 'assets/images/12.png',
      description: 'تابلت مثالي للدراسة والعمل مع قلم ذكي.',
    ),
    Product(
      productId: 3,
      name: 'شاحن لاسلكي',
      categoryId: 1,
      //categoryName: 'إلكترونيات',
      price: 44700,
      rating: 4.3,
      reviewCount: 89,
      image: 'assets/images/13.png',
      description: 'شاحن لاسلكي سريع متوافق مع جميع الأجهزة.',
      discount: 25,
    ),
    // Add more products for other categories if needed
  ];
}
