import 'package:json_annotation/json_annotation.dart';
import 'package:equatable/equatable.dart';
import 'package:hive/hive.dart';

part 'supplier.g.dart';

@HiveType(typeId: 4)
@JsonSerializable()
class Supplier extends Equatable {
  @HiveField(0)
  final String id;
  
  @HiveField(1)
  final String name;
  
  @HiveField(2)
  final String contactPerson;
  
  @HiveField(3)
  final String email;
  
  @HiveField(4)
  final String phone;
  
  @HiveField(5)
  final String? alternatePhone;
  
  @HiveField(6)
  final String? website;
  
  @HiveField(7)
  final String? address;
  
  @HiveField(8)
  final String? city;
  
  @HiveField(9)
  final String? state;
  
  @HiveField(10)
  final String? country;
  
  @HiveField(11)
  final String? postalCode;
  
  @HiveField(12)
  final String? taxId;
  
  @HiveField(13)
  final String? licenseNumber;
  
  @HiveField(14)
  final String? notes;
  
  @HiveField(15)
  final List<String> categories;
  
  @HiveField(16)
  final List<String> tags;
  
  @HiveField(17)
  final bool isActive;
  
  @HiveField(18)
  final bool isPreferred;
  
  @HiveField(19)
  final String? logo;
  
  @HiveField(20)
  final DateTime createdAt;
  
  @HiveField(21)
  final DateTime updatedAt;
  
  @HiveField(22)
  final String createdBy;
  
  @HiveField(23)
  final String updatedBy;
  
  @HiveField(24)
  final Map<String, dynamic> customFields;
  
  @HiveField(25)
  final double totalPurchases;
  
  @HiveField(26)
  final int totalOrders;
  
  @HiveField(27)
  final DateTime? lastOrderDate;
  
  @HiveField(28)
  final String? paymentTerms;
  
  @HiveField(29)
  final int? creditLimit;
  
  @HiveField(30)
  final String? currency;
  
  @HiveField(31)
  final String? language;
  
  @HiveField(32)
  final List<String> communicationMethods;
  
  @HiveField(33)
  final bool allowMarketing;
  
  @HiveField(34)
  final String? socialMedia;
  
  @HiveField(35)
  final String? bankAccount;
  
  @HiveField(36)
  final String? bankName;
  
  @HiveField(37)
  final String? swiftCode;
  
  @HiveField(38)
  final String? iban;
  
  @HiveField(39)
  final String status;

  const Supplier({
    required this.id,
    required this.name,
    this.contactPerson = '',
    this.email = '',
    this.phone = '',
    this.alternatePhone,
    this.website,
    this.address,
    this.city,
    this.state,
    this.country,
    this.postalCode,
    this.taxId,
    this.licenseNumber,
    this.notes,
    this.categories = const [],
    this.tags = const [],
    this.isActive = true,
    this.isPreferred = false,
    this.logo,
    required this.createdAt,
    required this.updatedAt,
    this.createdBy = '',
    this.updatedBy = '',
    this.customFields = const {},
    this.totalPurchases = 0.0,
    this.totalOrders = 0,
    this.lastOrderDate,
    this.paymentTerms,
    this.creditLimit,
    this.currency = 'IQD',
    this.language = 'ar',
    this.communicationMethods = const [],
    this.allowMarketing = false,
    this.socialMedia,
    this.bankAccount,
    this.bankName,
    this.swiftCode,
    this.iban,
    this.status = 'نشط',
  });

  factory Supplier.fromJson(Map<String, dynamic> json) => _$SupplierFromJson(json);
  Map<String, dynamic> toJson() => _$SupplierToJson(this);

  Supplier copyWith({
    String? id,
    String? name,
    String? contactPerson,
    String? email,
    String? phone,
    String? alternatePhone,
    String? website,
    String? address,
    String? city,
    String? state,
    String? country,
    String? postalCode,
    String? taxId,
    String? licenseNumber,
    String? notes,
    List<String>? categories,
    List<String>? tags,
    bool? isActive,
    bool? isPreferred,
    String? logo,
    DateTime? createdAt,
    DateTime? updatedAt,
    String? createdBy,
    String? updatedBy,
    Map<String, dynamic>? customFields,
    double? totalPurchases,
    int? totalOrders,
    DateTime? lastOrderDate,
    String? paymentTerms,
    int? creditLimit,
    String? currency,
    String? language,
    List<String>? communicationMethods,
    bool? allowMarketing,
    String? socialMedia,
    String? bankAccount,
    String? bankName,
    String? swiftCode,
    String? iban,
    String? status,
  }) {
    return Supplier(
      id: id ?? this.id,
      name: name ?? this.name,
      contactPerson: contactPerson ?? this.contactPerson,
      email: email ?? this.email,
      phone: phone ?? this.phone,
      alternatePhone: alternatePhone ?? this.alternatePhone,
      website: website ?? this.website,
      address: address ?? this.address,
      city: city ?? this.city,
      state: state ?? this.state,
      country: country ?? this.country,
      postalCode: postalCode ?? this.postalCode,
      taxId: taxId ?? this.taxId,
      licenseNumber: licenseNumber ?? this.licenseNumber,
      notes: notes ?? this.notes,
      categories: categories ?? this.categories,
      tags: tags ?? this.tags,
      isActive: isActive ?? this.isActive,
      isPreferred: isPreferred ?? this.isPreferred,
      logo: logo ?? this.logo,
      createdAt: createdAt ?? this.createdAt,
      updatedAt: updatedAt ?? this.updatedAt,
      createdBy: createdBy ?? this.createdBy,
      updatedBy: updatedBy ?? this.updatedBy,
      customFields: customFields ?? this.customFields,
      totalPurchases: totalPurchases ?? this.totalPurchases,
      totalOrders: totalOrders ?? this.totalOrders,
      lastOrderDate: lastOrderDate ?? this.lastOrderDate,
      paymentTerms: paymentTerms ?? this.paymentTerms,
      creditLimit: creditLimit ?? this.creditLimit,
      currency: currency ?? this.currency,
      language: language ?? this.language,
      communicationMethods: communicationMethods ?? this.communicationMethods,
      allowMarketing: allowMarketing ?? this.allowMarketing,
      socialMedia: socialMedia ?? this.socialMedia,
      bankAccount: bankAccount ?? this.bankAccount,
      bankName: bankName ?? this.bankName,
      swiftCode: swiftCode ?? this.swiftCode,
      iban: iban ?? this.iban,
      status: status ?? this.status,
    );
  }

  // Helper methods
  String get displayName => name;
  String get initials => name.isNotEmpty ? name[0].toUpperCase() : 'S';
  String get fullAddress {
    final parts = [address, city, state, country].where((part) => part != null && part.isNotEmpty);
    return parts.join(', ');
  }
  String get primaryContact => phone.isNotEmpty ? phone : email;
  bool get hasCompleteProfile => name.isNotEmpty && (phone.isNotEmpty || email.isNotEmpty);
  double get averageOrderValue => totalOrders > 0 ? totalPurchases / totalOrders : 0.0;
  String get supplierTier {
    if (totalPurchases >= 100000) return 'مميز';
    if (totalPurchases >= 50000) return 'ذهبي';
    if (totalPurchases >= 10000) return 'فضي';
    return 'برونزي';
  }
  bool get hasBankDetails => bankAccount != null && bankAccount!.isNotEmpty;
  String get bankDetailsDisplay {
    if (bankAccount == null || bankAccount!.isEmpty) return 'غير محدد';
    return '$bankName - $bankAccount';
  }

  @override
  List<Object?> get props => [
    id,
    name,
    contactPerson,
    email,
    phone,
    alternatePhone,
    website,
    address,
    city,
    state,
    country,
    postalCode,
    taxId,
    licenseNumber,
    notes,
    categories,
    tags,
    isActive,
    isPreferred,
    logo,
    createdAt,
    updatedAt,
    createdBy,
    updatedBy,
    customFields,
    totalPurchases,
    totalOrders,
    lastOrderDate,
    paymentTerms,
    creditLimit,
    currency,
    language,
    communicationMethods,
    allowMarketing,
    socialMedia,
    bankAccount,
    bankName,
    swiftCode,
    iban,
    status,
  ];
}