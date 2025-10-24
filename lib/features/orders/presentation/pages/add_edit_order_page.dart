import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:go_router/go_router.dart';

import '../cubit/orders_cubit.dart';
import '../../../../core/models/order.dart';

class AddEditOrderPage extends StatefulWidget {
  final String? orderId;

  const AddEditOrderPage({super.key, this.orderId});

  @override
  State<AddEditOrderPage> createState() => _AddEditOrderPageState();
}

class _AddEditOrderPageState extends State<AddEditOrderPage> {
  final _formKey = GlobalKey<FormState>();
  final _customerNameController = TextEditingController();
  final _customerPhoneController = TextEditingController();
  final _customerEmailController = TextEditingController();
  final _customerAddressController = TextEditingController();
  final _notesController = TextEditingController();

  OrderStatus _selectedStatus = OrderStatus.pending;
  PaymentStatus _selectedPaymentStatus = PaymentStatus.pending;
  PaymentMethod _selectedPaymentMethod = PaymentMethod.cash;
  bool _isLoading = false;

  @override
  void initState() {
    super.initState();
    if (widget.orderId != null) {
      _loadOrder();
    }
  }

  void _loadOrder() {
    // Load order data if editing
    // This would typically fetch from the cubit
  }

  @override
  void dispose() {
    _customerNameController.dispose();
    _customerPhoneController.dispose();
    _customerEmailController.dispose();
    _customerAddressController.dispose();
    _notesController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text(widget.orderId != null ? 'تعديل الطلب' : 'إنشاء طلب جديد'),
      ),
      body: Form(
        key: _formKey,
        child: SingleChildScrollView(
          padding: EdgeInsets.all(16.w),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              // Customer Information
              _buildSectionHeader('معلومات العميل'),
              _buildTextField(
                controller: _customerNameController,
                label: 'اسم العميل',
                hint: 'أدخل اسم العميل',
                validator: (value) {
                  if (value == null || value.isEmpty) {
                    return 'يرجى إدخال اسم العميل';
                  }
                  return null;
                },
              ),
              _buildTextField(
                controller: _customerPhoneController,
                label: 'رقم الهاتف',
                hint: 'أدخل رقم الهاتف',
                keyboardType: TextInputType.phone,
                validator: (value) {
                  if (value == null || value.isEmpty) {
                    return 'يرجى إدخال رقم الهاتف';
                  }
                  return null;
                },
              ),
              _buildTextField(
                controller: _customerEmailController,
                label: 'البريد الإلكتروني',
                hint: 'أدخل البريد الإلكتروني',
                keyboardType: TextInputType.emailAddress,
              ),
              _buildTextField(
                controller: _customerAddressController,
                label: 'العنوان',
                hint: 'أدخل عنوان العميل',
                maxLines: 2,
              ),

              SizedBox(height: 24.h),

              // Order Status
              _buildSectionHeader('حالة الطلب'),
              _buildDropdownField(
                label: 'حالة الطلب',
                value: _selectedStatus,
                items: OrderStatus.values,
                onChanged: (value) => setState(() => _selectedStatus = value!),
                itemBuilder: (status) => Text(_getStatusText(status)),
              ),
              _buildDropdownField(
                label: 'حالة الدفع',
                value: _selectedPaymentStatus,
                items: PaymentStatus.values,
                onChanged: (value) => setState(() => _selectedPaymentStatus = value!),
                itemBuilder: (status) => Text(_getPaymentStatusText(status)),
              ),
              _buildDropdownField(
                label: 'طريقة الدفع',
                value: _selectedPaymentMethod,
                items: PaymentMethod.values,
                onChanged: (value) => setState(() => _selectedPaymentMethod = value!),
                itemBuilder: (method) => Text(_getPaymentMethodText(method)),
              ),

              SizedBox(height: 24.h),

              // Order Items
              _buildSectionHeader('عناصر الطلب'),
              _buildOrderItemsSection(),

              SizedBox(height: 24.h),

              // Order Summary
              _buildSectionHeader('ملخص الطلب'),
              _buildOrderSummary(),

              SizedBox(height: 24.h),

              // Notes
              _buildSectionHeader('ملاحظات'),
              _buildTextField(
                controller: _notesController,
                label: 'ملاحظات إضافية',
                hint: 'أدخل أي ملاحظات إضافية',
                maxLines: 3,
              ),

              SizedBox(height: 40.h),

              // Save Button
              SizedBox(
                width: double.infinity,
                height: 50.h,
                child: ElevatedButton(
                  onPressed: _isLoading ? null : _saveOrder,
                  style: ElevatedButton.styleFrom(
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(12.r),
                    ),
                  ),
                  child: _isLoading
                      ? SizedBox(
                          width: 20.w,
                          height: 20.w,
                          child: CircularProgressIndicator(
                            color: Colors.white,
                            strokeWidth: 2,
                          ),
                        )
                      : Text(
                          widget.orderId != null ? 'تحديث الطلب' : 'حفظ الطلب',
                          style: TextStyle(
                            fontSize: 16.sp,
                            fontWeight: FontWeight.w600,
                          ),
                        ),
                ),
              ),

              SizedBox(height: 20.h),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildSectionHeader(String title) {
    return Padding(
      padding: EdgeInsets.only(bottom: 16.h),
      child: Text(
        title,
        style: Theme.of(context).textTheme.titleLarge?.copyWith(
          fontWeight: FontWeight.bold,
          color: Theme.of(context).primaryColor,
        ),
      ),
    );
  }

  Widget _buildTextField({
    required TextEditingController controller,
    required String label,
    String? hint,
    int maxLines = 1,
    TextInputType? keyboardType,
    String? Function(String?)? validator,
  }) {
    return Padding(
      padding: EdgeInsets.only(bottom: 16.h),
      child: TextFormField(
        controller: controller,
        decoration: InputDecoration(
          labelText: label,
          hintText: hint,
          border: OutlineInputBorder(
            borderRadius: BorderRadius.circular(8.r),
          ),
        ),
        maxLines: maxLines,
        keyboardType: keyboardType,
        validator: validator,
      ),
    );
  }

  Widget _buildDropdownField<T>({
    required String label,
    required T value,
    required List<T> items,
    required ValueChanged<T?> onChanged,
    required Widget Function(T) itemBuilder,
  }) {
    return Padding(
      padding: EdgeInsets.only(bottom: 16.h),
      child: DropdownButtonFormField<T>(
        value: value,
        decoration: InputDecoration(
          labelText: label,
          border: OutlineInputBorder(
            borderRadius: BorderRadius.circular(8.r),
          ),
        ),
        items: items.map((item) {
          return DropdownMenuItem(
            value: item,
            child: itemBuilder(item),
          );
        }).toList(),
        onChanged: onChanged,
      ),
    );
  }

  Widget _buildOrderItemsSection() {
    return Container(
      padding: EdgeInsets.all(16.w),
      decoration: BoxDecoration(
        color: Colors.grey[50],
        borderRadius: BorderRadius.circular(8.r),
        border: Border.all(color: Colors.grey[200]!),
      ),
      child: Column(
        children: [
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Text(
                'عناصر الطلب',
                style: Theme.of(context).textTheme.titleMedium?.copyWith(
                  fontWeight: FontWeight.w600,
                ),
              ),
              TextButton.icon(
                onPressed: _addOrderItem,
                icon: const Icon(Icons.add),
                label: const Text('إضافة عنصر'),
              ),
            ],
          ),
          SizedBox(height: 16.h),
          // Mock order items
          _buildOrderItem('لابتوب ديل', '1,500,000 د.ع', '1'),
          _buildOrderItem('ماوس لاسلكي', '50,000 د.ع', '2'),
          _buildOrderItem('حقيبة لابتوب', '75,000 د.ع', '1'),
        ],
      ),
    );
  }

  Widget _buildOrderItem(String name, String price, String quantity) {
    return Container(
      margin: EdgeInsets.only(bottom: 8.h),
      padding: EdgeInsets.all(12.w),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(8.r),
        border: Border.all(color: Colors.grey[200]!),
      ),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Expanded(
            child: Text(
              name,
              style: Theme.of(context).textTheme.bodyMedium?.copyWith(
                fontWeight: FontWeight.w600,
              ),
            ),
          ),
          Text(
            'x$quantity',
            style: Theme.of(context).textTheme.bodyMedium?.copyWith(
              color: Colors.grey[600],
            ),
          ),
          SizedBox(width: 16.w),
          Text(
            price,
            style: Theme.of(context).textTheme.bodyMedium?.copyWith(
              fontWeight: FontWeight.w600,
              color: Theme.of(context).primaryColor,
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildOrderSummary() {
    return Container(
      padding: EdgeInsets.all(16.w),
      decoration: BoxDecoration(
        color: Colors.grey[50],
        borderRadius: BorderRadius.circular(8.r),
        border: Border.all(color: Colors.grey[200]!),
      ),
      child: Column(
        children: [
          _buildSummaryRow('المجموع الفرعي', '1,700,000 د.ع'),
          _buildSummaryRow('الضريبة', '0 د.ع'),
          _buildSummaryRow('الخصم', '0 د.ع'),
          _buildSummaryRow('الشحن', '0 د.ع'),
          const Divider(),
          _buildSummaryRow(
            'المجموع الكلي',
            '1,700,000 د.ع',
            isTotal: true,
          ),
        ],
      ),
    );
  }

  Widget _buildSummaryRow(String label, String value, {bool isTotal = false}) {
    return Padding(
      padding: EdgeInsets.only(bottom: 8.h),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Text(
            label,
            style: Theme.of(context).textTheme.bodyMedium?.copyWith(
              fontWeight: isTotal ? FontWeight.bold : FontWeight.normal,
              color: isTotal ? Theme.of(context).primaryColor : null,
            ),
          ),
          Text(
            value,
            style: Theme.of(context).textTheme.bodyMedium?.copyWith(
              fontWeight: isTotal ? FontWeight.bold : FontWeight.w600,
              color: isTotal ? Theme.of(context).primaryColor : null,
            ),
          ),
        ],
      ),
    );
  }

  void _addOrderItem() {
    // Implement add order item logic
    ScaffoldMessenger.of(context).showSnackBar(
      const SnackBar(content: Text('سيتم إضافة عنصر جديد')),
    );
  }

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

  void _saveOrder() async {
    if (_formKey.currentState!.validate()) {
      setState(() {
        _isLoading = true;
      });

      // Create mock order items
      final orderItems = [
        OrderItem(
          productId: '1',
          productName: 'لابتوب ديل',
          productImage: '',
          unitPrice: 1500000.0,
          quantity: 1,
          totalPrice: 1500000.0,
        ),
        OrderItem(
          productId: '2',
          productName: 'ماوس لاسلكي',
          productImage: '',
          unitPrice: 50000.0,
          quantity: 2,
          totalPrice: 100000.0,
        ),
        OrderItem(
          productId: '3',
          productName: 'حقيبة لابتوب',
          productImage: '',
          unitPrice: 75000.0,
          quantity: 1,
          totalPrice: 75000.0,
        ),
      ];

      final order = Order(
        id: widget.orderId ?? DateTime.now().millisecondsSinceEpoch.toString(),
        orderNumber: 'ORD-${DateTime.now().millisecondsSinceEpoch}',
        customerId: '1',
        customerName: _customerNameController.text,
        customerPhone: _customerPhoneController.text,
        customerEmail: _customerEmailController.text,
        customerAddress: _customerAddressController.text,
        items: orderItems,
        subtotal: 1675000.0,
        taxAmount: 0.0,
        discountAmount: 0.0,
        shippingAmount: 0.0,
        totalAmount: 1675000.0,
        status: _selectedStatus,
        paymentStatus: _selectedPaymentStatus,
        paymentMethod: _selectedPaymentMethod,
        notes: _notesController.text,
        createdAt: DateTime.now(),
        updatedAt: DateTime.now(),
      );

      if (widget.orderId != null) {
        context.read<OrdersCubit>().updateOrder(order);
      } else {
        context.read<OrdersCubit>().addOrder(order);
      }

      setState(() {
        _isLoading = false;
      });

      if (mounted) {
        context.pop();
      }
    }
  }
}