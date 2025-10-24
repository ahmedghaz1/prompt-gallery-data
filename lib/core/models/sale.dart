import 'package:json_annotation/json_annotation.dart';
import 'package:equatable/equatable.dart';
import 'package:hive/hive.dart';

part 'sale.g.dart';

@HiveType(typeId: 2)
@JsonSerializable()
class Sale extends Equatable {
  @HiveField(0)
  final String id;
  
  @HiveField(1)
  final String customerId;
  
  @HiveField(2)
  final String customerName;
  
  @HiveField(3)
  final List<SaleItem> items;
  
  @HiveField(4)
  final double subtotal;
  
  @HiveField(5)
  final double discountAmount;
  
  @HiveField(6)
  final double discountPercentage;
  
  @HiveField(7)
  final double taxAmount;
  
  @HiveField(8)
  final double taxPercentage;
  
  @HiveField(9)
  final double totalAmount;
  
  @HiveField(10)
  final double paidAmount;
  
  @HiveField(11)
  final double remainingAmount;
  
  @HiveField(12)
  final String paymentMethod;
  
  @HiveField(13)
  final String paymentStatus;
  
  @HiveField(14)
  final String orderStatus;
  
  @HiveField(15)
  final DateTime saleDate;
  
  @HiveField(16)
  final DateTime? deliveryDate;
  
  @HiveField(17)
  final String? deliveryAddress;
  
  @HiveField(18)
  final String? notes;
  
  @HiveField(19)
  final String? invoiceNumber;
  
  @HiveField(20)
  final String? referenceNumber;
  
  @HiveField(21)
  final String? salespersonId;
  
  @HiveField(22)
  final String? salespersonName;
  
  @HiveField(23)
  final DateTime createdAt;
  
  @HiveField(24)
  final DateTime updatedAt;
  
  @HiveField(25)
  final String createdBy;
  
  @HiveField(26)
  final String updatedBy;
  
  @HiveField(27)
  final Map<String, dynamic> customFields;
  
  @HiveField(28)
  final String? shippingMethod;
  
  @HiveField(29)
  final double? shippingCost;
  
  @HiveField(30)
  final String? trackingNumber;
  
  @HiveField(31)
  final List<String> attachments;
  
  @HiveField(32)
  final String? couponCode;
  
  @HiveField(33)
  final double? couponDiscount;
  
  @HiveField(34)
  final String? source;
  
  @HiveField(35)
  final String? channel;
  
  @HiveField(36)
  final bool isRefunded;
  
  @HiveField(37)
  final double? refundAmount;
  
  @HiveField(38)
  final DateTime? refundDate;
  
  @HiveField(39)
  final String? refundReason;

  const Sale({
    required this.id,
    required this.customerId,
    required this.customerName,
    this.items = const [],
    this.subtotal = 0.0,
    this.discountAmount = 0.0,
    this.discountPercentage = 0.0,
    this.taxAmount = 0.0,
    this.taxPercentage = 0.0,
    this.totalAmount = 0.0,
    this.paidAmount = 0.0,
    this.remainingAmount = 0.0,
    this.paymentMethod = 'نقد',
    this.paymentStatus = 'مدفوع',
    this.orderStatus = 'مكتمل',
    required this.saleDate,
    this.deliveryDate,
    this.deliveryAddress,
    this.notes,
    this.invoiceNumber,
    this.referenceNumber,
    this.salespersonId,
    this.salespersonName,
    required this.createdAt,
    required this.updatedAt,
    this.createdBy = '',
    this.updatedBy = '',
    this.customFields = const {},
    this.shippingMethod,
    this.shippingCost,
    this.trackingNumber,
    this.attachments = const [],
    this.couponCode,
    this.couponDiscount,
    this.source = 'متجر',
    this.channel = 'مباشر',
    this.isRefunded = false,
    this.refundAmount,
    this.refundDate,
    this.refundReason,
  });

  factory Sale.fromJson(Map<String, dynamic> json) => _$SaleFromJson(json);
  Map<String, dynamic> toJson() => _$SaleToJson(this);

  Sale copyWith({
    String? id,
    String? customerId,
    String? customerName,
    List<SaleItem>? items,
    double? subtotal,
    double? discountAmount,
    double? discountPercentage,
    double? taxAmount,
    double? taxPercentage,
    double? totalAmount,
    double? paidAmount,
    double? remainingAmount,
    String? paymentMethod,
    String? paymentStatus,
    String? orderStatus,
    DateTime? saleDate,
    DateTime? deliveryDate,
    String? deliveryAddress,
    String? notes,
    String? invoiceNumber,
    String? referenceNumber,
    String? salespersonId,
    String? salespersonName,
    DateTime? createdAt,
    DateTime? updatedAt,
    String? createdBy,
    String? updatedBy,
    Map<String, dynamic>? customFields,
    String? shippingMethod,
    double? shippingCost,
    String? trackingNumber,
    List<String>? attachments,
    String? couponCode,
    double? couponDiscount,
    String? source,
    String? channel,
    bool? isRefunded,
    double? refundAmount,
    DateTime? refundDate,
    String? refundReason,
  }) {
    return Sale(
      id: id ?? this.id,
      customerId: customerId ?? this.customerId,
      customerName: customerName ?? this.customerName,
      items: items ?? this.items,
      subtotal: subtotal ?? this.subtotal,
      discountAmount: discountAmount ?? this.discountAmount,
      discountPercentage: discountPercentage ?? this.discountPercentage,
      taxAmount: taxAmount ?? this.taxAmount,
      taxPercentage: taxPercentage ?? this.taxPercentage,
      totalAmount: totalAmount ?? this.totalAmount,
      paidAmount: paidAmount ?? this.paidAmount,
      remainingAmount: remainingAmount ?? this.remainingAmount,
      paymentMethod: paymentMethod ?? this.paymentMethod,
      paymentStatus: paymentStatus ?? this.paymentStatus,
      orderStatus: orderStatus ?? this.orderStatus,
      saleDate: saleDate ?? this.saleDate,
      deliveryDate: deliveryDate ?? this.deliveryDate,
      deliveryAddress: deliveryAddress ?? this.deliveryAddress,
      notes: notes ?? this.notes,
      invoiceNumber: invoiceNumber ?? this.invoiceNumber,
      referenceNumber: referenceNumber ?? this.referenceNumber,
      salespersonId: salespersonId ?? this.salespersonId,
      salespersonName: salespersonName ?? this.salespersonName,
      createdAt: createdAt ?? this.createdAt,
      updatedAt: updatedAt ?? this.updatedAt,
      createdBy: createdBy ?? this.createdBy,
      updatedBy: updatedBy ?? this.updatedBy,
      customFields: customFields ?? this.customFields,
      shippingMethod: shippingMethod ?? this.shippingMethod,
      shippingCost: shippingCost ?? this.shippingCost,
      trackingNumber: trackingNumber ?? this.trackingNumber,
      attachments: attachments ?? this.attachments,
      couponCode: couponCode ?? this.couponCode,
      couponDiscount: couponDiscount ?? this.couponDiscount,
      source: source ?? this.source,
      channel: channel ?? this.channel,
      isRefunded: isRefunded ?? this.isRefunded,
      refundAmount: refundAmount ?? this.refundAmount,
      refundDate: refundDate ?? this.refundDate,
      refundReason: refundReason ?? this.refundReason,
    );
  }

  // Helper methods
  int get totalItems => items.fold(0, (sum, item) => sum + item.quantity);
  double get totalDiscount => discountAmount + (couponDiscount ?? 0);
  double get finalTotal => totalAmount - totalDiscount;
  bool get isFullyPaid => remainingAmount <= 0;
  bool get isPartiallyPaid => paidAmount > 0 && remainingAmount > 0;
  bool get isUnpaid => paidAmount == 0;
  String get statusDisplay {
    if (isRefunded) return 'مسترد';
    if (orderStatus == 'ملغي') return 'ملغي';
    if (orderStatus == 'معلق') return 'معلق';
    if (orderStatus == 'قيد التنفيذ') return 'قيد التنفيذ';
    if (orderStatus == 'مكتمل') return 'مكتمل';
    return orderStatus;
  }
  String get paymentStatusDisplay {
    if (isFullyPaid) return 'مدفوع بالكامل';
    if (isPartiallyPaid) return 'مدفوع جزئياً';
    return 'غير مدفوع';
  }

  @override
  List<Object?> get props => [
    id,
    customerId,
    customerName,
    items,
    subtotal,
    discountAmount,
    discountPercentage,
    taxAmount,
    taxPercentage,
    totalAmount,
    paidAmount,
    remainingAmount,
    paymentMethod,
    paymentStatus,
    orderStatus,
    saleDate,
    deliveryDate,
    deliveryAddress,
    notes,
    invoiceNumber,
    referenceNumber,
    salespersonId,
    salespersonName,
    createdAt,
    updatedAt,
    createdBy,
    updatedBy,
    customFields,
    shippingMethod,
    shippingCost,
    trackingNumber,
    attachments,
    couponCode,
    couponDiscount,
    source,
    channel,
    isRefunded,
    refundAmount,
    refundDate,
    refundReason,
  ];
}

@HiveType(typeId: 3)
@JsonSerializable()
class SaleItem extends Equatable {
  @HiveField(0)
  final String productId;
  
  @HiveField(1)
  final String productName;
  
  @HiveField(2)
  final String productSku;
  
  @HiveField(3)
  final int quantity;
  
  @HiveField(4)
  final double unitPrice;
  
  @HiveField(5)
  final double discountAmount;
  
  @HiveField(6)
  final double discountPercentage;
  
  @HiveField(7)
  final double taxAmount;
  
  @HiveField(8)
  final double taxPercentage;
  
  @HiveField(9)
  final double totalPrice;
  
  @HiveField(10)
  final String? notes;
  
  @HiveField(11)
  final Map<String, dynamic> customFields;

  const SaleItem({
    required this.productId,
    required this.productName,
    this.productSku = '',
    required this.quantity,
    required this.unitPrice,
    this.discountAmount = 0.0,
    this.discountPercentage = 0.0,
    this.taxAmount = 0.0,
    this.taxPercentage = 0.0,
    this.totalPrice = 0.0,
    this.notes,
    this.customFields = const {},
  });

  factory SaleItem.fromJson(Map<String, dynamic> json) => _$SaleItemFromJson(json);
  Map<String, dynamic> toJson() => _$SaleItemToJson(this);

  SaleItem copyWith({
    String? productId,
    String? productName,
    String? productSku,
    int? quantity,
    double? unitPrice,
    double? discountAmount,
    double? discountPercentage,
    double? taxAmount,
    double? taxPercentage,
    double? totalPrice,
    String? notes,
    Map<String, dynamic>? customFields,
  }) {
    return SaleItem(
      productId: productId ?? this.productId,
      productName: productName ?? this.productName,
      productSku: productSku ?? this.productSku,
      quantity: quantity ?? this.quantity,
      unitPrice: unitPrice ?? this.unitPrice,
      discountAmount: discountAmount ?? this.discountAmount,
      discountPercentage: discountPercentage ?? this.discountPercentage,
      taxAmount: taxAmount ?? this.taxAmount,
      taxPercentage: taxPercentage ?? this.taxPercentage,
      totalPrice: totalPrice ?? this.totalPrice,
      notes: notes ?? this.notes,
      customFields: customFields ?? this.customFields,
    );
  }

  // Helper methods
  double get finalUnitPrice => unitPrice - discountAmount;
  double get lineTotal => finalUnitPrice * quantity;
  double get totalDiscount => discountAmount * quantity;
  double get totalTax => taxAmount * quantity;

  @override
  List<Object?> get props => [
    productId,
    productName,
    productSku,
    quantity,
    unitPrice,
    discountAmount,
    discountPercentage,
    taxAmount,
    taxPercentage,
    totalPrice,
    notes,
    customFields,
  ];
}