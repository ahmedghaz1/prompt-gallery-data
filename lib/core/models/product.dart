import 'package:hive/hive.dart';
import 'package:uuid/uuid.dart';

part 'product.g.dart';

@HiveType(typeId: 0)
class Product extends HiveObject {
  @HiveField(0)
  String id;

  @HiveField(1)
  String name;

  @HiveField(2)
  String description;

  @HiveField(3)
  double price;

  @HiveField(4)
  int quantity;

  @HiveField(5)
  String categoryId;

  @HiveField(6)
  String? barcode;

  @HiveField(7)
  String? imagePath;

  @HiveField(8)
  DateTime createdAt;

  @HiveField(9)
  DateTime updatedAt;

  @HiveField(10)
  double? costPrice;

  @HiveField(11)
  double? weight;

  @HiveField(12)
  String? unit;

  @HiveField(13)
  int? minStockLevel;

  @HiveField(14)
  bool isActive;

  @HiveField(15)
  List<String>? tags;

  @HiveField(16)
  String? supplier;

  @HiveField(17)
  DateTime? expiryDate;

  @HiveField(18)
  String? location;

  @HiveField(19)
  Map<String, dynamic>? customFields;

  Product({
    String? id,
    required this.name,
    required this.description,
    required this.price,
    required this.quantity,
    required this.categoryId,
    this.barcode,
    this.imagePath,
    DateTime? createdAt,
    DateTime? updatedAt,
    this.costPrice,
    this.weight,
    this.unit,
    this.minStockLevel,
    this.isActive = true,
    this.tags,
    this.supplier,
    this.expiryDate,
    this.location,
    this.customFields,
  })  : id = id ?? const Uuid().v4(),
        createdAt = createdAt ?? DateTime.now(),
        updatedAt = updatedAt ?? DateTime.now();

  // Computed properties
  double get profitMargin {
    if (costPrice == null || costPrice == 0) return 0;
    return ((price - costPrice!) / costPrice!) * 100;
  }

  double get totalValue => price * quantity;

  bool get isLowStock {
    if (minStockLevel == null) return quantity <= 10;
    return quantity <= minStockLevel!;
  }

  bool get isExpired {
    if (expiryDate == null) return false;
    return DateTime.now().isAfter(expiryDate!);
  }

  bool get isExpiringSoon {
    if (expiryDate == null) return false;
    final daysUntilExpiry = expiryDate!.difference(DateTime.now()).inDays;
    return daysUntilExpiry <= 30 && daysUntilExpiry > 0;
  }

  // Methods
  Product copyWith({
    String? id,
    String? name,
    String? description,
    double? price,
    int? quantity,
    String? categoryId,
    String? barcode,
    String? imagePath,
    DateTime? createdAt,
    DateTime? updatedAt,
    double? costPrice,
    double? weight,
    String? unit,
    int? minStockLevel,
    bool? isActive,
    List<String>? tags,
    String? supplier,
    DateTime? expiryDate,
    String? location,
    Map<String, dynamic>? customFields,
  }) {
    return Product(
      id: id ?? this.id,
      name: name ?? this.name,
      description: description ?? this.description,
      price: price ?? this.price,
      quantity: quantity ?? this.quantity,
      categoryId: categoryId ?? this.categoryId,
      barcode: barcode ?? this.barcode,
      imagePath: imagePath ?? this.imagePath,
      createdAt: createdAt ?? this.createdAt,
      updatedAt: updatedAt ?? DateTime.now(),
      costPrice: costPrice ?? this.costPrice,
      weight: weight ?? this.weight,
      unit: unit ?? this.unit,
      minStockLevel: minStockLevel ?? this.minStockLevel,
      isActive: isActive ?? this.isActive,
      tags: tags ?? this.tags,
      supplier: supplier ?? this.supplier,
      expiryDate: expiryDate ?? this.expiryDate,
      location: location ?? this.location,
      customFields: customFields ?? this.customFields,
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'name': name,
      'description': description,
      'price': price,
      'quantity': quantity,
      'categoryId': categoryId,
      'barcode': barcode,
      'imagePath': imagePath,
      'createdAt': createdAt.toIso8601String(),
      'updatedAt': updatedAt.toIso8601String(),
      'costPrice': costPrice,
      'weight': weight,
      'unit': unit,
      'minStockLevel': minStockLevel,
      'isActive': isActive,
      'tags': tags,
      'supplier': supplier,
      'expiryDate': expiryDate?.toIso8601String(),
      'location': location,
      'customFields': customFields,
    };
  }

  factory Product.fromJson(Map<String, dynamic> json) {
    return Product(
      id: json['id'],
      name: json['name'],
      description: json['description'],
      price: (json['price'] as num).toDouble(),
      quantity: json['quantity'],
      categoryId: json['categoryId'],
      barcode: json['barcode'],
      imagePath: json['imagePath'],
      createdAt: DateTime.parse(json['createdAt']),
      updatedAt: DateTime.parse(json['updatedAt']),
      costPrice: json['costPrice']?.toDouble(),
      weight: json['weight']?.toDouble(),
      unit: json['unit'],
      minStockLevel: json['minStockLevel'],
      isActive: json['isActive'] ?? true,
      tags: json['tags']?.cast<String>(),
      supplier: json['supplier'],
      expiryDate: json['expiryDate'] != null 
          ? DateTime.parse(json['expiryDate']) 
          : null,
      location: json['location'],
      customFields: json['customFields']?.cast<String, dynamic>(),
    );
  }

  @override
  String toString() {
    return 'Product(id: $id, name: $name, price: $price, quantity: $quantity)';
  }

  @override
  bool operator ==(Object other) {
    if (identical(this, other)) return true;
    return other is Product && other.id == id;
  }

  @override
  int get hashCode => id.hashCode;
}