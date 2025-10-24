import 'package:json_annotation/json_annotation.dart';
import 'package:equatable/equatable.dart';
import 'package:hive/hive.dart';

part 'customer.g.dart';

@HiveType(typeId: 1)
@JsonSerializable()
class Customer extends Equatable {
  @HiveField(0)
  final String id;
  
  @HiveField(1)
  final String firstName;
  
  @HiveField(2)
  final String lastName;
  
  @HiveField(3)
  final String email;
  
  @HiveField(4)
  final String phone;
  
  @HiveField(5)
  final String? alternatePhone;
  
  @HiveField(6)
  final String? address;
  
  @HiveField(7)
  final String? city;
  
  @HiveField(8)
  final String? state;
  
  @HiveField(9)
  final String? country;
  
  @HiveField(10)
  final String? postalCode;
  
  @HiveField(11)
  final DateTime? dateOfBirth;
  
  @HiveField(12)
  final String? gender;
  
  @HiveField(13)
  final String? nationality;
  
  @HiveField(14)
  final String? occupation;
  
  @HiveField(15)
  final String? company;
  
  @HiveField(16)
  final String? taxId;
  
  @HiveField(17)
  final String? notes;
  
  @HiveField(18)
  final List<String> tags;
  
  @HiveField(19)
  final bool isActive;
  
  @HiveField(20)
  final bool isVip;
  
  @HiveField(21)
  final String? profileImage;
  
  @HiveField(22)
  final DateTime createdAt;
  
  @HiveField(23)
  final DateTime updatedAt;
  
  @HiveField(24)
  final String createdBy;
  
  @HiveField(25)
  final String updatedBy;
  
  @HiveField(26)
  final Map<String, dynamic> customFields;
  
  @HiveField(27)
  final double totalSpent;
  
  @HiveField(28)
  final int totalOrders;
  
  @HiveField(29)
  final DateTime? lastOrderDate;
  
  @HiveField(30)
  final String? preferredLanguage;
  
  @HiveField(31)
  final String? preferredCurrency;
  
  @HiveField(32)
  final List<String> communicationPreferences;
  
  @HiveField(33)
  final bool allowMarketing;
  
  @HiveField(34)
  final bool allowSms;
  
  @HiveField(35)
  final bool allowEmail;
  
  @HiveField(36)
  final String? emergencyContact;
  
  @HiveField(37)
  final String? emergencyPhone;
  
  @HiveField(38)
  final String? socialMedia;
  
  @HiveField(39)
  final String? website;
  
  @HiveField(40)
  final String status;

  const Customer({
    required this.id,
    required this.firstName,
    required this.lastName,
    this.email = '',
    this.phone = '',
    this.alternatePhone,
    this.address,
    this.city,
    this.state,
    this.country,
    this.postalCode,
    this.dateOfBirth,
    this.gender,
    this.nationality,
    this.occupation,
    this.company,
    this.taxId,
    this.notes,
    this.tags = const [],
    this.isActive = true,
    this.isVip = false,
    this.profileImage,
    required this.createdAt,
    required this.updatedAt,
    this.createdBy = '',
    this.updatedBy = '',
    this.customFields = const {},
    this.totalSpent = 0.0,
    this.totalOrders = 0,
    this.lastOrderDate,
    this.preferredLanguage = 'ar',
    this.preferredCurrency = 'IQD',
    this.communicationPreferences = const [],
    this.allowMarketing = false,
    this.allowSms = true,
    this.allowEmail = true,
    this.emergencyContact,
    this.emergencyPhone,
    this.socialMedia,
    this.website,
    this.status = 'نشط',
  });

  factory Customer.fromJson(Map<String, dynamic> json) => _$CustomerFromJson(json);
  Map<String, dynamic> toJson() => _$CustomerToJson(this);

  Customer copyWith({
    String? id,
    String? firstName,
    String? lastName,
    String? email,
    String? phone,
    String? alternatePhone,
    String? address,
    String? city,
    String? state,
    String? country,
    String? postalCode,
    DateTime? dateOfBirth,
    String? gender,
    String? nationality,
    String? occupation,
    String? company,
    String? taxId,
    String? notes,
    List<String>? tags,
    bool? isActive,
    bool? isVip,
    String? profileImage,
    DateTime? createdAt,
    DateTime? updatedAt,
    String? createdBy,
    String? updatedBy,
    Map<String, dynamic>? customFields,
    double? totalSpent,
    int? totalOrders,
    DateTime? lastOrderDate,
    String? preferredLanguage,
    String? preferredCurrency,
    List<String>? communicationPreferences,
    bool? allowMarketing,
    bool? allowSms,
    bool? allowEmail,
    String? emergencyContact,
    String? emergencyPhone,
    String? socialMedia,
    String? website,
    String? status,
  }) {
    return Customer(
      id: id ?? this.id,
      firstName: firstName ?? this.firstName,
      lastName: lastName ?? this.lastName,
      email: email ?? this.email,
      phone: phone ?? this.phone,
      alternatePhone: alternatePhone ?? this.alternatePhone,
      address: address ?? this.address,
      city: city ?? this.city,
      state: state ?? this.state,
      country: country ?? this.country,
      postalCode: postalCode ?? this.postalCode,
      dateOfBirth: dateOfBirth ?? this.dateOfBirth,
      gender: gender ?? this.gender,
      nationality: nationality ?? this.nationality,
      occupation: occupation ?? this.occupation,
      company: company ?? this.company,
      taxId: taxId ?? this.taxId,
      notes: notes ?? this.notes,
      tags: tags ?? this.tags,
      isActive: isActive ?? this.isActive,
      isVip: isVip ?? this.isVip,
      profileImage: profileImage ?? this.profileImage,
      createdAt: createdAt ?? this.createdAt,
      updatedAt: updatedAt ?? this.updatedAt,
      createdBy: createdBy ?? this.createdBy,
      updatedBy: updatedBy ?? this.updatedBy,
      customFields: customFields ?? this.customFields,
      totalSpent: totalSpent ?? this.totalSpent,
      totalOrders: totalOrders ?? this.totalOrders,
      lastOrderDate: lastOrderDate ?? this.lastOrderDate,
      preferredLanguage: preferredLanguage ?? this.preferredLanguage,
      preferredCurrency: preferredCurrency ?? this.preferredCurrency,
      communicationPreferences: communicationPreferences ?? this.communicationPreferences,
      allowMarketing: allowMarketing ?? this.allowMarketing,
      allowSms: allowSms ?? this.allowSms,
      allowEmail: allowEmail ?? this.allowEmail,
      emergencyContact: emergencyContact ?? this.emergencyContact,
      emergencyPhone: emergencyPhone ?? this.emergencyPhone,
      socialMedia: socialMedia ?? this.socialMedia,
      website: website ?? this.website,
      status: status ?? this.status,
    );
  }

  // Helper methods
  String get fullName => '$firstName $lastName';
  String get displayName => fullName.trim();
  String get initials => '${firstName.isNotEmpty ? firstName[0] : ''}${lastName.isNotEmpty ? lastName[0] : ''}'.toUpperCase();
  String get fullAddress {
    final parts = [address, city, state, country].where((part) => part != null && part.isNotEmpty);
    return parts.join(', ');
  }
  String get primaryContact => phone.isNotEmpty ? phone : email;
  bool get hasCompleteProfile => firstName.isNotEmpty && lastName.isNotEmpty && (phone.isNotEmpty || email.isNotEmpty);
  double get averageOrderValue => totalOrders > 0 ? totalSpent / totalOrders : 0.0;
  String get customerTier {
    if (totalSpent >= 10000) return 'VIP';
    if (totalSpent >= 5000) return 'Gold';
    if (totalSpent >= 1000) return 'Silver';
    return 'Bronze';
  }
  int get age {
    if (dateOfBirth == null) return 0;
    return DateTime.now().difference(dateOfBirth!).inDays ~/ 365;
  }

  @override
  List<Object?> get props => [
    id,
    firstName,
    lastName,
    email,
    phone,
    alternatePhone,
    address,
    city,
    state,
    country,
    postalCode,
    dateOfBirth,
    gender,
    nationality,
    occupation,
    company,
    taxId,
    notes,
    tags,
    isActive,
    isVip,
    profileImage,
    createdAt,
    updatedAt,
    createdBy,
    updatedBy,
    customFields,
    totalSpent,
    totalOrders,
    lastOrderDate,
    preferredLanguage,
    preferredCurrency,
    communicationPreferences,
    allowMarketing,
    allowSms,
    allowEmail,
    emergencyContact,
    emergencyPhone,
    socialMedia,
    website,
    status,
  ];
}