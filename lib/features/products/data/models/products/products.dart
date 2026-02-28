import 'category.dart';

class Products {
  int? id;
  String? title;
  String? slug;
  int? price;
  String? description;
  Category? category;
  List<dynamic>? images;
  DateTime? creationAt;
  DateTime? updatedAt;

  Products({
    this.id,
    this.title,
    this.slug,
    this.price,
    this.description,
    this.category,
    this.images,
    this.creationAt,
    this.updatedAt,
  });

  factory Products.fromJson(Map<String, dynamic> json) => Products(
    id: json['id'] as int?,
    title: json['title'] as String?,
    slug: json['slug'] as String?,
    price: json['price'] as int?,
    description: json['description'] as String?,
    category: json['category'] == null
        ? null
        : Category.fromJson(json['category'] as Map<String, dynamic>),
    images: json['images'] as List<dynamic>?,
    creationAt: json['creationAt'] == null
        ? null
        : DateTime.parse(json['creationAt'] as String),
    updatedAt: json['updatedAt'] == null
        ? null
        : DateTime.parse(json['updatedAt'] as String),
  );

  Map<String, dynamic> toJson() => {
    'id': id,
    'title': title,
    'slug': slug,
    'price': price,
    'description': description,
    'category': category?.toJson(),
    'images': images,
    'creationAt': creationAt?.toIso8601String(),
    'updatedAt': updatedAt?.toIso8601String(),
  };
}
