import 'package:equatable/equatable.dart';
import 'package:hive/hive.dart';

part 'customer.g.dart';

@HiveType(typeId: 7)
class Customer extends Equatable {
  @HiveField(0)
  final String id;
  
  @HiveField(1)
  final String name;
  
  @HiveField(2)
  final String phone;
  
  @HiveField(3)
  final String? email;
  
  @HiveField(4)
  final String? address;
  
  @HiveField(5)
  final String? city;
  
  @HiveField(6)
  final String? country;
  
  @HiveField(7)
  final String? notes;
  
  @HiveField(8)
  final String? imageUrl;
  
  @HiveField(9)
  final bool isActive;
  
  @HiveField(10)
  final DateTime createdAt;
  
  @HiveField(11)
  final DateTime updatedAt;
  
  @HiveField(12)
  final DateTime? lastOrderDate;
  
  @HiveField(13)
  final int totalOrders;
  
  @HiveField(14)
  final double totalSpent;
  
  @HiveField(15)
  final double creditLimit;
  
  @HiveField(16)
  final double currentBalance;
  
  @HiveField(17)
  final String? companyName;
  
  @HiveField(18)
  final String? taxNumber;
  
  @HiveField(19)
  final String? contactPerson;
  
  @HiveField(20)
  final Map<String, dynamic>? attributes;
  
  @HiveField(21)
  final List<String> tags;
  
  @HiveField(22)
  final String? preferredPaymentMethod;
  
  @HiveField(23)
  final String? preferredShippingMethod;

  const Customer({
    required this.id,
    required this.name,
    required this.phone,
    this.email,
    this.address,
    this.city,
    this.country,
    this.notes,
    this.imageUrl,
    this.isActive = true,
    required this.createdAt,
    required this.updatedAt,
    this.lastOrderDate,
    this.totalOrders = 0,
    this.totalSpent = 0.0,
    this.creditLimit = 0.0,
    this.currentBalance = 0.0,
    this.companyName,
    this.taxNumber,
    this.contactPerson,
    this.attributes,
    this.tags = const [],
    this.preferredPaymentMethod,
    this.preferredShippingMethod,
  });

  Customer copyWith({
    String? id,
    String? name,
    String? phone,
    String? email,
    String? address,
    String? city,
    String? country,
    String? notes,
    String? imageUrl,
    bool? isActive,
    DateTime? createdAt,
    DateTime? updatedAt,
    DateTime? lastOrderDate,
    int? totalOrders,
    double? totalSpent,
    double? creditLimit,
    double? currentBalance,
    String? companyName,
    String? taxNumber,
    String? contactPerson,
    Map<String, dynamic>? attributes,
    List<String>? tags,
    String? preferredPaymentMethod,
    String? preferredShippingMethod,
  }) {
    return Customer(
      id: id ?? this.id,
      name: name ?? this.name,
      phone: phone ?? this.phone,
      email: email ?? this.email,
      address: address ?? this.address,
      city: city ?? this.city,
      country: country ?? this.country,
      notes: notes ?? this.notes,
      imageUrl: imageUrl ?? this.imageUrl,
      isActive: isActive ?? this.isActive,
      createdAt: createdAt ?? this.createdAt,
      updatedAt: updatedAt ?? this.updatedAt,
      lastOrderDate: lastOrderDate ?? this.lastOrderDate,
      totalOrders: totalOrders ?? this.totalOrders,
      totalSpent: totalSpent ?? this.totalSpent,
      creditLimit: creditLimit ?? this.creditLimit,
      currentBalance: currentBalance ?? this.currentBalance,
      companyName: companyName ?? this.companyName,
      taxNumber: taxNumber ?? this.taxNumber,
      contactPerson: contactPerson ?? this.contactPerson,
      attributes: attributes ?? this.attributes,
      tags: tags ?? this.tags,
      preferredPaymentMethod: preferredPaymentMethod ?? this.preferredPaymentMethod,
      preferredShippingMethod: preferredShippingMethod ?? this.preferredShippingMethod,
    );
  }

  double get availableCredit => creditLimit - currentBalance;
  bool get hasCredit => availableCredit > 0;
  bool get isVip => totalSpent > 10000; // VIP threshold
  String get displayName => companyName?.isNotEmpty == true ? '$name ($companyName)' : name;
  String get fullAddress {
    final parts = <String>[];
    if (address?.isNotEmpty == true) parts.add(address!);
    if (city?.isNotEmpty == true) parts.add(city!);
    if (country?.isNotEmpty == true) parts.add(country!);
    return parts.join(', ');
  }

  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'name': name,
      'phone': phone,
      'email': email,
      'address': address,
      'city': city,
      'country': country,
      'notes': notes,
      'imageUrl': imageUrl,
      'isActive': isActive,
      'createdAt': createdAt.toIso8601String(),
      'updatedAt': updatedAt.toIso8601String(),
      'lastOrderDate': lastOrderDate?.toIso8601String(),
      'totalOrders': totalOrders,
      'totalSpent': totalSpent,
      'creditLimit': creditLimit,
      'currentBalance': currentBalance,
      'companyName': companyName,
      'taxNumber': taxNumber,
      'contactPerson': contactPerson,
      'attributes': attributes,
      'tags': tags,
      'preferredPaymentMethod': preferredPaymentMethod,
      'preferredShippingMethod': preferredShippingMethod,
    };
  }

  factory Customer.fromJson(Map<String, dynamic> json) {
    return Customer(
      id: json['id'] as String,
      name: json['name'] as String,
      phone: json['phone'] as String,
      email: json['email'] as String?,
      address: json['address'] as String?,
      city: json['city'] as String?,
      country: json['country'] as String?,
      notes: json['notes'] as String?,
      imageUrl: json['imageUrl'] as String?,
      isActive: json['isActive'] as bool? ?? true,
      createdAt: DateTime.parse(json['createdAt'] as String),
      updatedAt: DateTime.parse(json['updatedAt'] as String),
      lastOrderDate: json['lastOrderDate'] != null 
          ? DateTime.parse(json['lastOrderDate'] as String) 
          : null,
      totalOrders: json['totalOrders'] as int? ?? 0,
      totalSpent: (json['totalSpent'] as num?)?.toDouble() ?? 0.0,
      creditLimit: (json['creditLimit'] as num?)?.toDouble() ?? 0.0,
      currentBalance: (json['currentBalance'] as num?)?.toDouble() ?? 0.0,
      companyName: json['companyName'] as String?,
      taxNumber: json['taxNumber'] as String?,
      contactPerson: json['contactPerson'] as String?,
      attributes: json['attributes'] as Map<String, dynamic>?,
      tags: List<String>.from(json['tags'] as List? ?? []),
      preferredPaymentMethod: json['preferredPaymentMethod'] as String?,
      preferredShippingMethod: json['preferredShippingMethod'] as String?,
    );
  }

  @override
  List<Object?> get props => [
    id,
    name,
    phone,
    email,
    address,
    city,
    country,
    notes,
    imageUrl,
    isActive,
    createdAt,
    updatedAt,
    lastOrderDate,
    totalOrders,
    totalSpent,
    creditLimit,
    currentBalance,
    companyName,
    taxNumber,
    contactPerson,
    attributes,
    tags,
    preferredPaymentMethod,
    preferredShippingMethod,
  ];
}