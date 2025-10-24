import 'package:equatable/equatable.dart';
import 'package:hive/hive.dart';

part 'product.g.dart';

@HiveType(typeId: 0)
class Product extends Equatable {
  @HiveField(0)
  final String id;
  
  @HiveField(1)
  final String name;
  
  @HiveField(2)
  final String description;
  
  @HiveField(3)
  final String categoryId;
  
  @HiveField(4)
  final String categoryName;
  
  @HiveField(5)
  final double price;
  
  @HiveField(6)
  final double cost;
  
  @HiveField(7)
  final int stockQuantity;
  
  @HiveField(8)
  final int minStockLevel;
  
  @HiveField(9)
  final String? imageUrl;
  
  @HiveField(10)
  final String? barcode;
  
  @HiveField(11)
  final String? sku;
  
  @HiveField(12)
  final String unit;
  
  @HiveField(13)
  final double weight;
  
  @HiveField(14)
  final String? brand;
  
  @HiveField(15)
  final String? color;
  
  @HiveField(16)
  final String? size;
  
  @HiveField(17)
  final bool isActive;
  
  @HiveField(18)
  final bool isFeatured;
  
  @HiveField(19)
  final DateTime createdAt;
  
  @HiveField(20)
  final DateTime updatedAt;
  
  @HiveField(21)
  final Map<String, dynamic>? attributes;
  
  @HiveField(22)
  final List<String> tags;
  
  @HiveField(23)
  final double rating;
  
  @HiveField(24)
  final int reviewCount;
  
  @HiveField(25)
  final double discountPercentage;
  
  @HiveField(26)
  final DateTime? discountStartDate;
  
  @HiveField(27)
  final DateTime? discountEndDate;

  const Product({
    required this.id,
    required this.name,
    required this.description,
    required this.categoryId,
    required this.categoryName,
    required this.price,
    required this.cost,
    required this.stockQuantity,
    required this.minStockLevel,
    this.imageUrl,
    this.barcode,
    this.sku,
    required this.unit,
    required this.weight,
    this.brand,
    this.color,
    this.size,
    this.isActive = true,
    this.isFeatured = false,
    required this.createdAt,
    required this.updatedAt,
    this.attributes,
    this.tags = const [],
    this.rating = 0.0,
    this.reviewCount = 0,
    this.discountPercentage = 0.0,
    this.discountStartDate,
    this.discountEndDate,
  });

  Product copyWith({
    String? id,
    String? name,
    String? description,
    String? categoryId,
    String? categoryName,
    double? price,
    double? cost,
    int? stockQuantity,
    int? minStockLevel,
    String? imageUrl,
    String? barcode,
    String? sku,
    String? unit,
    double? weight,
    String? brand,
    String? color,
    String? size,
    bool? isActive,
    bool? isFeatured,
    DateTime? createdAt,
    DateTime? updatedAt,
    Map<String, dynamic>? attributes,
    List<String>? tags,
    double? rating,
    int? reviewCount,
    double? discountPercentage,
    DateTime? discountStartDate,
    DateTime? discountEndDate,
  }) {
    return Product(
      id: id ?? this.id,
      name: name ?? this.name,
      description: description ?? this.description,
      categoryId: categoryId ?? this.categoryId,
      categoryName: categoryName ?? this.categoryName,
      price: price ?? this.price,
      cost: cost ?? this.cost,
      stockQuantity: stockQuantity ?? this.stockQuantity,
      minStockLevel: minStockLevel ?? this.minStockLevel,
      imageUrl: imageUrl ?? this.imageUrl,
      barcode: barcode ?? this.barcode,
      sku: sku ?? this.sku,
      unit: unit ?? this.unit,
      weight: weight ?? this.weight,
      brand: brand ?? this.brand,
      color: color ?? this.color,
      size: size ?? this.size,
      isActive: isActive ?? this.isActive,
      isFeatured: isFeatured ?? this.isFeatured,
      createdAt: createdAt ?? this.createdAt,
      updatedAt: updatedAt ?? this.updatedAt,
      attributes: attributes ?? this.attributes,
      tags: tags ?? this.tags,
      rating: rating ?? this.rating,
      reviewCount: reviewCount ?? this.reviewCount,
      discountPercentage: discountPercentage ?? this.discountPercentage,
      discountStartDate: discountStartDate ?? this.discountStartDate,
      discountEndDate: discountEndDate ?? this.discountEndDate,
    );
  }

  double get profit => price - cost;
  double get profitMargin => cost > 0 ? (profit / cost) * 100 : 0;
  double get discountedPrice => discountPercentage > 0 ? price * (1 - discountPercentage / 100) : price;
  bool get isLowStock => stockQuantity <= minStockLevel;
  bool get isOnDiscount => discountPercentage > 0 && 
    (discountStartDate == null || DateTime.now().isAfter(discountStartDate!)) &&
    (discountEndDate == null || DateTime.now().isBefore(discountEndDate!));

  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'name': name,
      'description': description,
      'categoryId': categoryId,
      'categoryName': categoryName,
      'price': price,
      'cost': cost,
      'stockQuantity': stockQuantity,
      'minStockLevel': minStockLevel,
      'imageUrl': imageUrl,
      'barcode': barcode,
      'sku': sku,
      'unit': unit,
      'weight': weight,
      'brand': brand,
      'color': color,
      'size': size,
      'isActive': isActive,
      'isFeatured': isFeatured,
      'createdAt': createdAt.toIso8601String(),
      'updatedAt': updatedAt.toIso8601String(),
      'attributes': attributes,
      'tags': tags,
      'rating': rating,
      'reviewCount': reviewCount,
      'discountPercentage': discountPercentage,
      'discountStartDate': discountStartDate?.toIso8601String(),
      'discountEndDate': discountEndDate?.toIso8601String(),
    };
  }

  factory Product.fromJson(Map<String, dynamic> json) {
    return Product(
      id: json['id'] as String,
      name: json['name'] as String,
      description: json['description'] as String,
      categoryId: json['categoryId'] as String,
      categoryName: json['categoryName'] as String,
      price: (json['price'] as num).toDouble(),
      cost: (json['cost'] as num).toDouble(),
      stockQuantity: json['stockQuantity'] as int,
      minStockLevel: json['minStockLevel'] as int,
      imageUrl: json['imageUrl'] as String?,
      barcode: json['barcode'] as String?,
      sku: json['sku'] as String?,
      unit: json['unit'] as String,
      weight: (json['weight'] as num).toDouble(),
      brand: json['brand'] as String?,
      color: json['color'] as String?,
      size: json['size'] as String?,
      isActive: json['isActive'] as bool? ?? true,
      isFeatured: json['isFeatured'] as bool? ?? false,
      createdAt: DateTime.parse(json['createdAt'] as String),
      updatedAt: DateTime.parse(json['updatedAt'] as String),
      attributes: json['attributes'] as Map<String, dynamic>?,
      tags: List<String>.from(json['tags'] as List? ?? []),
      rating: (json['rating'] as num?)?.toDouble() ?? 0.0,
      reviewCount: json['reviewCount'] as int? ?? 0,
      discountPercentage: (json['discountPercentage'] as num?)?.toDouble() ?? 0.0,
      discountStartDate: json['discountStartDate'] != null 
          ? DateTime.parse(json['discountStartDate'] as String) 
          : null,
      discountEndDate: json['discountEndDate'] != null 
          ? DateTime.parse(json['discountEndDate'] as String) 
          : null,
    );
  }

  @override
  List<Object?> get props => [
    id,
    name,
    description,
    categoryId,
    categoryName,
    price,
    cost,
    stockQuantity,
    minStockLevel,
    imageUrl,
    barcode,
    sku,
    unit,
    weight,
    brand,
    color,
    size,
    isActive,
    isFeatured,
    createdAt,
    updatedAt,
    attributes,
    tags,
    rating,
    reviewCount,
    discountPercentage,
    discountStartDate,
    discountEndDate,
  ];
}