import 'package:json_annotation/json_annotation.dart';
import 'package:equatable/equatable.dart';
import 'package:hive/hive.dart';

part 'product.g.dart';

@HiveType(typeId: 0)
@JsonSerializable()
class Product extends Equatable {
  @HiveField(0)
  final String id;
  
  @HiveField(1)
  final String name;
  
  @HiveField(2)
  final String description;
  
  @HiveField(3)
  final String category;
  
  @HiveField(4)
  final String subCategory;
  
  @HiveField(5)
  final String brand;
  
  @HiveField(6)
  final String sku;
  
  @HiveField(7)
  final String barcode;
  
  @HiveField(8)
  final double purchasePrice;
  
  @HiveField(9)
  final double sellingPrice;
  
  @HiveField(10)
  final double discountPrice;
  
  @HiveField(11)
  final int stockQuantity;
  
  @HiveField(12)
  final int minStockLevel;
  
  @HiveField(13)
  final int maxStockLevel;
  
  @HiveField(14)
  final String unit;
  
  @HiveField(15)
  final double weight;
  
  @HiveField(16)
  final String weightUnit;
  
  @HiveField(17)
  final List<String> images;
  
  @HiveField(18)
  final List<String> tags;
  
  @HiveField(19)
  final bool isActive;
  
  @HiveField(20)
  final bool isDigital;
  
  @HiveField(21)
  final bool requiresPrescription;
  
  @HiveField(22)
  final String taxCategory;
  
  @HiveField(23)
  final double taxRate;
  
  @HiveField(24)
  final String supplierId;
  
  @HiveField(25)
  final String supplierName;
  
  @HiveField(26)
  final DateTime createdAt;
  
  @HiveField(27)
  final DateTime updatedAt;
  
  @HiveField(28)
  final String createdBy;
  
  @HiveField(29)
  final String updatedBy;
  
  @HiveField(30)
  final Map<String, dynamic> customFields;
  
  @HiveField(31)
  final String notes;
  
  @HiveField(32)
  final double rating;
  
  @HiveField(33)
  final int reviewCount;
  
  @HiveField(34)
  final String warranty;
  
  @HiveField(35)
  final String dimensions;
  
  @HiveField(36)
  final String color;
  
  @HiveField(37)
  final String size;
  
  @HiveField(38)
  final String material;
  
  @HiveField(39)
  final String origin;
  
  @HiveField(40)
  final DateTime expiryDate;
  
  @HiveField(41)
  final String status;

  const Product({
    required this.id,
    required this.name,
    this.description = '',
    this.category = '',
    this.subCategory = '',
    this.brand = '',
    this.sku = '',
    this.barcode = '',
    this.purchasePrice = 0.0,
    this.sellingPrice = 0.0,
    this.discountPrice = 0.0,
    this.stockQuantity = 0,
    this.minStockLevel = 0,
    this.maxStockLevel = 0,
    this.unit = 'قطعة',
    this.weight = 0.0,
    this.weightUnit = 'كيلو',
    this.images = const [],
    this.tags = const [],
    this.isActive = true,
    this.isDigital = false,
    this.requiresPrescription = false,
    this.taxCategory = '',
    this.taxRate = 0.0,
    this.supplierId = '',
    this.supplierName = '',
    required this.createdAt,
    required this.updatedAt,
    this.createdBy = '',
    this.updatedBy = '',
    this.customFields = const {},
    this.notes = '',
    this.rating = 0.0,
    this.reviewCount = 0,
    this.warranty = '',
    this.dimensions = '',
    this.color = '',
    this.size = '',
    this.material = '',
    this.origin = '',
    required this.expiryDate,
    this.status = 'متوفر',
  });

  factory Product.fromJson(Map<String, dynamic> json) => _$ProductFromJson(json);
  Map<String, dynamic> toJson() => _$ProductToJson(this);

  Product copyWith({
    String? id,
    String? name,
    String? description,
    String? category,
    String? subCategory,
    String? brand,
    String? sku,
    String? barcode,
    double? purchasePrice,
    double? sellingPrice,
    double? discountPrice,
    int? stockQuantity,
    int? minStockLevel,
    int? maxStockLevel,
    String? unit,
    double? weight,
    String? weightUnit,
    List<String>? images,
    List<String>? tags,
    bool? isActive,
    bool? isDigital,
    bool? requiresPrescription,
    String? taxCategory,
    double? taxRate,
    String? supplierId,
    String? supplierName,
    DateTime? createdAt,
    DateTime? updatedAt,
    String? createdBy,
    String? updatedBy,
    Map<String, dynamic>? customFields,
    String? notes,
    double? rating,
    int? reviewCount,
    String? warranty,
    String? dimensions,
    String? color,
    String? size,
    String? material,
    String? origin,
    DateTime? expiryDate,
    String? status,
  }) {
    return Product(
      id: id ?? this.id,
      name: name ?? this.name,
      description: description ?? this.description,
      category: category ?? this.category,
      subCategory: subCategory ?? this.subCategory,
      brand: brand ?? this.brand,
      sku: sku ?? this.sku,
      barcode: barcode ?? this.barcode,
      purchasePrice: purchasePrice ?? this.purchasePrice,
      sellingPrice: sellingPrice ?? this.sellingPrice,
      discountPrice: discountPrice ?? this.discountPrice,
      stockQuantity: stockQuantity ?? this.stockQuantity,
      minStockLevel: minStockLevel ?? this.minStockLevel,
      maxStockLevel: maxStockLevel ?? this.maxStockLevel,
      unit: unit ?? this.unit,
      weight: weight ?? this.weight,
      weightUnit: weightUnit ?? this.weightUnit,
      images: images ?? this.images,
      tags: tags ?? this.tags,
      isActive: isActive ?? this.isActive,
      isDigital: isDigital ?? this.isDigital,
      requiresPrescription: requiresPrescription ?? this.requiresPrescription,
      taxCategory: taxCategory ?? this.taxCategory,
      taxRate: taxRate ?? this.taxRate,
      supplierId: supplierId ?? this.supplierId,
      supplierName: supplierName ?? this.supplierName,
      createdAt: createdAt ?? this.createdAt,
      updatedAt: updatedAt ?? this.updatedAt,
      createdBy: createdBy ?? this.createdBy,
      updatedBy: updatedBy ?? this.updatedBy,
      customFields: customFields ?? this.customFields,
      notes: notes ?? this.notes,
      rating: rating ?? this.rating,
      reviewCount: reviewCount ?? this.reviewCount,
      warranty: warranty ?? this.warranty,
      dimensions: dimensions ?? this.dimensions,
      color: color ?? this.color,
      size: size ?? this.size,
      material: material ?? this.material,
      origin: origin ?? this.origin,
      expiryDate: expiryDate ?? this.expiryDate,
      status: status ?? this.status,
    );
  }

  // Helper methods
  double get profitMargin => sellingPrice - purchasePrice;
  double get profitPercentage => purchasePrice > 0 ? (profitMargin / purchasePrice) * 100 : 0;
  double get currentPrice => discountPrice > 0 ? discountPrice : sellingPrice;
  bool get isLowStock => stockQuantity <= minStockLevel;
  bool get isOutOfStock => stockQuantity <= 0;
  bool get isExpired => DateTime.now().isAfter(expiryDate);
  bool get isExpiringSoon => DateTime.now().add(const Duration(days: 30)).isAfter(expiryDate);
  String get stockStatus {
    if (isOutOfStock) return 'نفد المخزون';
    if (isLowStock) return 'مخزون منخفض';
    if (isExpired) return 'منتهي الصلاحية';
    if (isExpiringSoon) return 'ينتهي قريباً';
    return 'متوفر';
  }

  @override
  List<Object?> get props => [
    id,
    name,
    description,
    category,
    subCategory,
    brand,
    sku,
    barcode,
    purchasePrice,
    sellingPrice,
    discountPrice,
    stockQuantity,
    minStockLevel,
    maxStockLevel,
    unit,
    weight,
    weightUnit,
    images,
    tags,
    isActive,
    isDigital,
    requiresPrescription,
    taxCategory,
    taxRate,
    supplierId,
    supplierName,
    createdAt,
    updatedAt,
    createdBy,
    updatedBy,
    customFields,
    notes,
    rating,
    reviewCount,
    warranty,
    dimensions,
    color,
    size,
    material,
    origin,
    expiryDate,
    status,
  ];
}