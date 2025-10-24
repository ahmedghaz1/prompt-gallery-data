import 'package:equatable/equatable.dart';
import 'package:hive/hive.dart';

part 'order.g.dart';

@HiveType(typeId: 2)
enum OrderStatus {
  @HiveField(0)
  pending,
  @HiveField(1)
  confirmed,
  @HiveField(2)
  processing,
  @HiveField(3)
  shipped,
  @HiveField(4)
  delivered,
  @HiveField(5)
  cancelled,
  @HiveField(6)
  returned,
}

@HiveType(typeId: 3)
enum PaymentStatus {
  @HiveField(0)
  pending,
  @HiveField(1)
  paid,
  @HiveField(2)
  partiallyPaid,
  @HiveField(3)
  refunded,
  @HiveField(4)
  failed,
}

@HiveType(typeId: 4)
enum PaymentMethod {
  @HiveField(0)
  cash,
  @HiveField(1)
  card,
  @HiveField(2)
  bankTransfer,
  @HiveField(3)
  mobilePayment,
  @HiveField(4)
  check,
}

@HiveType(typeId: 5)
class OrderItem extends Equatable {
  @HiveField(0)
  final String productId;
  
  @HiveField(1)
  final String productName;
  
  @HiveField(2)
  final String productImage;
  
  @HiveField(3)
  final double unitPrice;
  
  @HiveField(4)
  final int quantity;
  
  @HiveField(5)
  final double discountPercentage;
  
  @HiveField(6)
  final double totalPrice;
  
  @HiveField(7)
  final Map<String, dynamic>? attributes;

  const OrderItem({
    required this.productId,
    required this.productName,
    required this.productImage,
    required this.unitPrice,
    required this.quantity,
    this.discountPercentage = 0.0,
    required this.totalPrice,
    this.attributes,
  });

  OrderItem copyWith({
    String? productId,
    String? productName,
    String? productImage,
    double? unitPrice,
    int? quantity,
    double? discountPercentage,
    double? totalPrice,
    Map<String, dynamic>? attributes,
  }) {
    return OrderItem(
      productId: productId ?? this.productId,
      productName: productName ?? this.productName,
      productImage: productImage ?? this.productImage,
      unitPrice: unitPrice ?? this.unitPrice,
      quantity: quantity ?? this.quantity,
      discountPercentage: discountPercentage ?? this.discountPercentage,
      totalPrice: totalPrice ?? this.totalPrice,
      attributes: attributes ?? this.attributes,
    );
  }

  double get discountedUnitPrice => unitPrice * (1 - discountPercentage / 100);
  double get subtotal => discountedUnitPrice * quantity;

  @override
  List<Object?> get props => [
    productId,
    productName,
    productImage,
    unitPrice,
    quantity,
    discountPercentage,
    totalPrice,
    attributes,
  ];
}

@HiveType(typeId: 6)
class Order extends Equatable {
  @HiveField(0)
  final String id;
  
  @HiveField(1)
  final String orderNumber;
  
  @HiveField(2)
  final String customerId;
  
  @HiveField(3)
  final String customerName;
  
  @HiveField(4)
  final String customerPhone;
  
  @HiveField(5)
  final String customerEmail;
  
  @HiveField(6)
  final String? customerAddress;
  
  @HiveField(7)
  final List<OrderItem> items;
  
  @HiveField(8)
  final double subtotal;
  
  @HiveField(9)
  final double taxAmount;
  
  @HiveField(10)
  final double discountAmount;
  
  @HiveField(11)
  final double shippingAmount;
  
  @HiveField(12)
  final double totalAmount;
  
  @HiveField(13)
  final OrderStatus status;
  
  @HiveField(14)
  final PaymentStatus paymentStatus;
  
  @HiveField(15)
  final PaymentMethod paymentMethod;
  
  @HiveField(16)
  final String? notes;
  
  @HiveField(17)
  final String? shippingAddress;
  
  @HiveField(18)
  final String? trackingNumber;
  
  @HiveField(19)
  final DateTime createdAt;
  
  @HiveField(20)
  final DateTime updatedAt;
  
  @HiveField(21)
  final DateTime? shippedAt;
  
  @HiveField(22)
  final DateTime? deliveredAt;
  
  @HiveField(23)
  final String? createdBy;
  
  @HiveField(24)
  final Map<String, dynamic>? metadata;

  const Order({
    required this.id,
    required this.orderNumber,
    required this.customerId,
    required this.customerName,
    required this.customerPhone,
    required this.customerEmail,
    this.customerAddress,
    required this.items,
    required this.subtotal,
    required this.taxAmount,
    required this.discountAmount,
    required this.shippingAmount,
    required this.totalAmount,
    required this.status,
    required this.paymentStatus,
    required this.paymentMethod,
    this.notes,
    this.shippingAddress,
    this.trackingNumber,
    required this.createdAt,
    required this.updatedAt,
    this.shippedAt,
    this.deliveredAt,
    this.createdBy,
    this.metadata,
  });

  Order copyWith({
    String? id,
    String? orderNumber,
    String? customerId,
    String? customerName,
    String? customerPhone,
    String? customerEmail,
    String? customerAddress,
    List<OrderItem>? items,
    double? subtotal,
    double? taxAmount,
    double? discountAmount,
    double? shippingAmount,
    double? totalAmount,
    OrderStatus? status,
    PaymentStatus? paymentStatus,
    PaymentMethod? paymentMethod,
    String? notes,
    String? shippingAddress,
    String? trackingNumber,
    DateTime? createdAt,
    DateTime? updatedAt,
    DateTime? shippedAt,
    DateTime? deliveredAt,
    String? createdBy,
    Map<String, dynamic>? metadata,
  }) {
    return Order(
      id: id ?? this.id,
      orderNumber: orderNumber ?? this.orderNumber,
      customerId: customerId ?? this.customerId,
      customerName: customerName ?? this.customerName,
      customerPhone: customerPhone ?? this.customerPhone,
      customerEmail: customerEmail ?? this.customerEmail,
      customerAddress: customerAddress ?? this.customerAddress,
      items: items ?? this.items,
      subtotal: subtotal ?? this.subtotal,
      taxAmount: taxAmount ?? this.taxAmount,
      discountAmount: discountAmount ?? this.discountAmount,
      shippingAmount: shippingAmount ?? this.shippingAmount,
      totalAmount: totalAmount ?? this.totalAmount,
      status: status ?? this.status,
      paymentStatus: paymentStatus ?? this.paymentStatus,
      paymentMethod: paymentMethod ?? this.paymentMethod,
      notes: notes ?? this.notes,
      shippingAddress: shippingAddress ?? this.shippingAddress,
      trackingNumber: trackingNumber ?? this.trackingNumber,
      createdAt: createdAt ?? this.createdAt,
      updatedAt: updatedAt ?? this.updatedAt,
      shippedAt: shippedAt ?? this.shippedAt,
      deliveredAt: deliveredAt ?? this.deliveredAt,
      createdBy: createdBy ?? this.createdBy,
      metadata: metadata ?? this.metadata,
    );
  }

  int get totalItems => items.fold(0, (sum, item) => sum + item.quantity);
  bool get isPaid => paymentStatus == PaymentStatus.paid;
  bool get isPending => status == OrderStatus.pending;
  bool get isCompleted => status == OrderStatus.delivered;
  bool get isCancelled => status == OrderStatus.cancelled;
  String get statusText => _getStatusText(status);
  String get paymentStatusText => _getPaymentStatusText(paymentStatus);
  String get paymentMethodText => _getPaymentMethodText(paymentMethod);

  String _getStatusText(OrderStatus status) {
    switch (status) {
      case OrderStatus.pending:
        return 'في الانتظار';
      case OrderStatus.confirmed:
        return 'مؤكد';
      case OrderStatus.processing:
        return 'قيد المعالجة';
      case OrderStatus.shipped:
        return 'تم الشحن';
      case OrderStatus.delivered:
        return 'تم التسليم';
      case OrderStatus.cancelled:
        return 'ملغي';
      case OrderStatus.returned:
        return 'مرتجع';
    }
  }

  String _getPaymentStatusText(PaymentStatus status) {
    switch (status) {
      case PaymentStatus.pending:
        return 'في الانتظار';
      case PaymentStatus.paid:
        return 'مدفوع';
      case PaymentStatus.partiallyPaid:
        return 'مدفوع جزئياً';
      case PaymentStatus.refunded:
        return 'مسترد';
      case PaymentStatus.failed:
        return 'فشل';
    }
  }

  String _getPaymentMethodText(PaymentMethod method) {
    switch (method) {
      case PaymentMethod.cash:
        return 'نقداً';
      case PaymentMethod.card:
        return 'بطاقة ائتمان';
      case PaymentMethod.bankTransfer:
        return 'تحويل بنكي';
      case PaymentMethod.mobilePayment:
        return 'دفع إلكتروني';
      case PaymentMethod.check:
        return 'شيك';
    }
  }

  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'orderNumber': orderNumber,
      'customerId': customerId,
      'customerName': customerName,
      'customerPhone': customerPhone,
      'customerEmail': customerEmail,
      'customerAddress': customerAddress,
      'items': items.map((item) => item.toJson()).toList(),
      'subtotal': subtotal,
      'taxAmount': taxAmount,
      'discountAmount': discountAmount,
      'shippingAmount': shippingAmount,
      'totalAmount': totalAmount,
      'status': status.name,
      'paymentStatus': paymentStatus.name,
      'paymentMethod': paymentMethod.name,
      'notes': notes,
      'shippingAddress': shippingAddress,
      'trackingNumber': trackingNumber,
      'createdAt': createdAt.toIso8601String(),
      'updatedAt': updatedAt.toIso8601String(),
      'shippedAt': shippedAt?.toIso8601String(),
      'deliveredAt': deliveredAt?.toIso8601String(),
      'createdBy': createdBy,
      'metadata': metadata,
    };
  }

  factory Order.fromJson(Map<String, dynamic> json) {
    return Order(
      id: json['id'] as String,
      orderNumber: json['orderNumber'] as String,
      customerId: json['customerId'] as String,
      customerName: json['customerName'] as String,
      customerPhone: json['customerPhone'] as String,
      customerEmail: json['customerEmail'] as String,
      customerAddress: json['customerAddress'] as String?,
      items: (json['items'] as List)
          .map((item) => OrderItem.fromJson(item as Map<String, dynamic>))
          .toList(),
      subtotal: (json['subtotal'] as num).toDouble(),
      taxAmount: (json['taxAmount'] as num).toDouble(),
      discountAmount: (json['discountAmount'] as num).toDouble(),
      shippingAmount: (json['shippingAmount'] as num).toDouble(),
      totalAmount: (json['totalAmount'] as num).toDouble(),
      status: OrderStatus.values.firstWhere(
        (e) => e.name == json['status'],
        orElse: () => OrderStatus.pending,
      ),
      paymentStatus: PaymentStatus.values.firstWhere(
        (e) => e.name == json['paymentStatus'],
        orElse: () => PaymentStatus.pending,
      ),
      paymentMethod: PaymentMethod.values.firstWhere(
        (e) => e.name == json['paymentMethod'],
        orElse: () => PaymentMethod.cash,
      ),
      notes: json['notes'] as String?,
      shippingAddress: json['shippingAddress'] as String?,
      trackingNumber: json['trackingNumber'] as String?,
      createdAt: DateTime.parse(json['createdAt'] as String),
      updatedAt: DateTime.parse(json['updatedAt'] as String),
      shippedAt: json['shippedAt'] != null 
          ? DateTime.parse(json['shippedAt'] as String) 
          : null,
      deliveredAt: json['deliveredAt'] != null 
          ? DateTime.parse(json['deliveredAt'] as String) 
          : null,
      createdBy: json['createdBy'] as String?,
      metadata: json['metadata'] as Map<String, dynamic>?,
    );
  }

  @override
  List<Object?> get props => [
    id,
    orderNumber,
    customerId,
    customerName,
    customerPhone,
    customerEmail,
    customerAddress,
    items,
    subtotal,
    taxAmount,
    discountAmount,
    shippingAmount,
    totalAmount,
    status,
    paymentStatus,
    paymentMethod,
    notes,
    shippingAddress,
    trackingNumber,
    createdAt,
    updatedAt,
    shippedAt,
    deliveredAt,
    createdBy,
    metadata,
  ];
}

extension OrderItemExtension on OrderItem {
  Map<String, dynamic> toJson() {
    return {
      'productId': productId,
      'productName': productName,
      'productImage': productImage,
      'unitPrice': unitPrice,
      'quantity': quantity,
      'discountPercentage': discountPercentage,
      'totalPrice': totalPrice,
      'attributes': attributes,
    };
  }

  factory OrderItem.fromJson(Map<String, dynamic> json) {
    return OrderItem(
      productId: json['productId'] as String,
      productName: json['productName'] as String,
      productImage: json['productImage'] as String,
      unitPrice: (json['unitPrice'] as num).toDouble(),
      quantity: json['quantity'] as int,
      discountPercentage: (json['discountPercentage'] as num?)?.toDouble() ?? 0.0,
      totalPrice: (json['totalPrice'] as num).toDouble(),
      attributes: json['attributes'] as Map<String, dynamic>?,
    );
  }
}