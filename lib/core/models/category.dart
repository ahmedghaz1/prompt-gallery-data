import 'package:equatable/equatable.dart';
import 'package:hive/hive.dart';

part 'category.g.dart';

@HiveType(typeId: 1)
class Category extends Equatable {
  @HiveField(0)
  final String id;
  
  @HiveField(1)
  final String name;
  
  @HiveField(2)
  final String description;
  
  @HiveField(3)
  final String? parentId;
  
  @HiveField(4)
  final String? parentName;
  
  @HiveField(5)
  final String? imageUrl;
  
  @HiveField(6)
  final String? iconName;
  
  @HiveField(7)
  final String color;
  
  @HiveField(8)
  final int sortOrder;
  
  @HiveField(9)
  final bool isActive;
  
  @HiveField(10)
  final DateTime createdAt;
  
  @HiveField(11)
  final DateTime updatedAt;
  
  @HiveField(12)
  final List<String> tags;
  
  @HiveField(13)
  final Map<String, dynamic>? attributes;
  
  @HiveField(14)
  final int productCount;

  const Category({
    required this.id,
    required this.name,
    required this.description,
    this.parentId,
    this.parentName,
    this.imageUrl,
    this.iconName,
    required this.color,
    this.sortOrder = 0,
    this.isActive = true,
    required this.createdAt,
    required this.updatedAt,
    this.tags = const [],
    this.attributes,
    this.productCount = 0,
  });

  Category copyWith({
    String? id,
    String? name,
    String? description,
    String? parentId,
    String? parentName,
    String? imageUrl,
    String? iconName,
    String? color,
    int? sortOrder,
    bool? isActive,
    DateTime? createdAt,
    DateTime? updatedAt,
    List<String>? tags,
    Map<String, dynamic>? attributes,
    int? productCount,
  }) {
    return Category(
      id: id ?? this.id,
      name: name ?? this.name,
      description: description ?? this.description,
      parentId: parentId ?? this.parentId,
      parentName: parentName ?? this.parentName,
      imageUrl: imageUrl ?? this.imageUrl,
      iconName: iconName ?? this.iconName,
      color: color ?? this.color,
      sortOrder: sortOrder ?? this.sortOrder,
      isActive: isActive ?? this.isActive,
      createdAt: createdAt ?? this.createdAt,
      updatedAt: updatedAt ?? this.updatedAt,
      tags: tags ?? this.tags,
      attributes: attributes ?? this.attributes,
      productCount: productCount ?? this.productCount,
    );
  }

  bool get isParent => parentId == null;
  bool get isChild => parentId != null;

  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'name': name,
      'description': description,
      'parentId': parentId,
      'parentName': parentName,
      'imageUrl': imageUrl,
      'iconName': iconName,
      'color': color,
      'sortOrder': sortOrder,
      'isActive': isActive,
      'createdAt': createdAt.toIso8601String(),
      'updatedAt': updatedAt.toIso8601String(),
      'tags': tags,
      'attributes': attributes,
      'productCount': productCount,
    };
  }

  factory Category.fromJson(Map<String, dynamic> json) {
    return Category(
      id: json['id'] as String,
      name: json['name'] as String,
      description: json['description'] as String,
      parentId: json['parentId'] as String?,
      parentName: json['parentName'] as String?,
      imageUrl: json['imageUrl'] as String?,
      iconName: json['iconName'] as String?,
      color: json['color'] as String,
      sortOrder: json['sortOrder'] as int? ?? 0,
      isActive: json['isActive'] as bool? ?? true,
      createdAt: DateTime.parse(json['createdAt'] as String),
      updatedAt: DateTime.parse(json['updatedAt'] as String),
      tags: List<String>.from(json['tags'] as List? ?? []),
      attributes: json['attributes'] as Map<String, dynamic>?,
      productCount: json['productCount'] as int? ?? 0,
    );
  }

  @override
  List<Object?> get props => [
    id,
    name,
    description,
    parentId,
    parentName,
    imageUrl,
    iconName,
    color,
    sortOrder,
    isActive,
    createdAt,
    updatedAt,
    tags,
    attributes,
    productCount,
  ];
}