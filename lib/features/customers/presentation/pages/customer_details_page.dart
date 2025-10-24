import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:go_router/go_router.dart';

import '../cubit/customers_cubit.dart';
import '../../../../core/models/customer.dart';

class CustomerDetailsPage extends StatefulWidget {
  final String customerId;

  const CustomerDetailsPage({super.key, required this.customerId});

  @override
  State<CustomerDetailsPage> createState() => _CustomerDetailsPageState();
}

class _CustomerDetailsPageState extends State<CustomerDetailsPage> {
  Customer? customer;
  bool isLoading = true;

  @override
  void initState() {
    super.initState();
    _loadCustomer();
  }

  void _loadCustomer() async {
    try {
      // In a real app, you would fetch the customer by ID
      // For now, we'll create a mock customer
      await Future.delayed(const Duration(milliseconds: 500));
      
      setState(() {
        customer = Customer(
          id: widget.customerId,
          name: 'أحمد محمد',
          phone: '07901234567',
          email: 'ahmed@example.com',
          address: 'بغداد، الكرادة، شارع الرشيد',
          city: 'بغداد',
          country: 'العراق',
          notes: 'عميل مميز، يفضل التسليم في الصباح',
          companyName: 'شركة التقنية المتقدمة',
          taxNumber: '123456789',
          contactPerson: 'محمد علي',
          creditLimit: 5000000.0,
          currentBalance: 1500000.0,
          totalOrders: 15,
          totalSpent: 25000000.0,
          lastOrderDate: DateTime.now().subtract(const Duration(days: 5)),
          isActive: true,
          createdAt: DateTime.now().subtract(const Duration(days: 365)),
          updatedAt: DateTime.now(),
          preferredPaymentMethod: 'نقداً',
          preferredShippingMethod: 'تسليم سريع',
        );
        isLoading = false;
      });
    } catch (e) {
      setState(() {
        isLoading = false;
      });
    }
  }

  @override
  Widget build(BuildContext context) {
    if (isLoading) {
      return Scaffold(
        appBar: AppBar(title: const Text('تفاصيل العميل')),
        body: const Center(child: CircularProgressIndicator()),
      );
    }

    if (customer == null) {
      return Scaffold(
        appBar: AppBar(title: const Text('تفاصيل العميل')),
        body: Center(
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Icon(Icons.error, size: 64.sp, color: Colors.red),
              SizedBox(height: 16.h),
              Text('لم يتم العثور على العميل'),
              SizedBox(height: 16.h),
              ElevatedButton(
                onPressed: () => context.pop(),
                child: const Text('العودة'),
              ),
            ],
          ),
        ),
      );
    }

    return Scaffold(
      appBar: AppBar(
        title: const Text('تفاصيل العميل'),
        actions: [
          IconButton(
            onPressed: () => context.go('/customers/edit/${customer!.id}'),
            icon: const Icon(Icons.edit),
          ),
          IconButton(
            onPressed: _showDeleteDialog,
            icon: const Icon(Icons.delete),
          ),
        ],
      ),
      body: SingleChildScrollView(
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // Customer Header
            Container(
              padding: EdgeInsets.all(16.w),
              color: Theme.of(context).primaryColor.withOpacity(0.1),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Row(
                    children: [
                      CircleAvatar(
                        radius: 30.r,
                        backgroundColor: Theme.of(context).primaryColor,
                        child: Text(
                          customer!.name[0],
                          style: TextStyle(
                            color: Colors.white,
                            fontSize: 24.sp,
                            fontWeight: FontWeight.bold,
                          ),
                        ),
                      ),
                      SizedBox(width: 16.w),
                      Expanded(
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text(
                              customer!.displayName,
                              style: Theme.of(context).textTheme.headlineMedium?.copyWith(
                                fontWeight: FontWeight.bold,
                              ),
                            ),
                            SizedBox(height: 4.h),
                            Text(
                              customer!.phone,
                              style: Theme.of(context).textTheme.bodyLarge?.copyWith(
                                color: Colors.grey[600],
                              ),
                            ),
                            if (customer!.isVip) ...[
                              SizedBox(height: 8.h),
                              Container(
                                padding: EdgeInsets.symmetric(horizontal: 12.w, vertical: 4.h),
                                decoration: BoxDecoration(
                                  color: Colors.amber.withOpacity(0.1),
                                  borderRadius: BorderRadius.circular(16.r),
                                ),
                                child: Text(
                                  'VIP',
                                  style: TextStyle(
                                    color: Colors.amber[800],
                                    fontWeight: FontWeight.bold,
                                    fontSize: 12.sp,
                                  ),
                                ),
                              ),
                            ],
                          ],
                        ),
                      ),
                    ],
                  ),
                ],
              ),
            ),

            Padding(
              padding: EdgeInsets.all(16.w),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  // Contact Information
                  _buildInfoSection(
                    'معلومات الاتصال',
                    [
                      _buildInfoRow('الهاتف', customer!.phone),
                      if (customer!.email?.isNotEmpty == true)
                        _buildInfoRow('البريد الإلكتروني', customer!.email!),
                      if (customer!.fullAddress.isNotEmpty)
                        _buildInfoRow('العنوان', customer!.fullAddress),
                    ],
                  ),

                  SizedBox(height: 24.h),

                  // Company Information
                  if (customer!.companyName?.isNotEmpty == true) ...[
                    _buildInfoSection(
                      'معلومات الشركة',
                      [
                        _buildInfoRow('اسم الشركة', customer!.companyName!),
                        if (customer!.taxNumber?.isNotEmpty == true)
                          _buildInfoRow('رقم الضريبة', customer!.taxNumber!),
                        if (customer!.contactPerson?.isNotEmpty == true)
                          _buildInfoRow('الشخص المسؤول', customer!.contactPerson!),
                      ],
                    ),
                    SizedBox(height: 24.h),
                  ],

                  // Financial Information
                  _buildInfoSection(
                    'المعلومات المالية',
                    [
                      _buildInfoRow('إجمالي الطلبات', '${customer!.totalOrders} طلب'),
                      _buildInfoRow('إجمالي المشتريات', '${customer!.totalSpent.toStringAsFixed(0)} د.ع'),
                      _buildInfoRow('حد الائتمان', '${customer!.creditLimit.toStringAsFixed(0)} د.ع'),
                      _buildInfoRow('الرصيد الحالي', '${customer!.currentBalance.toStringAsFixed(0)} د.ع'),
                      _buildInfoRow('الائتمان المتاح', '${customer!.availableCredit.toStringAsFixed(0)} د.ع'),
                    ],
                  ),

                  SizedBox(height: 24.h),

                  // Preferences
                  _buildInfoSection(
                    'التفضيلات',
                    [
                      if (customer!.preferredPaymentMethod?.isNotEmpty == true)
                        _buildInfoRow('طريقة الدفع المفضلة', customer!.preferredPaymentMethod!),
                      if (customer!.preferredShippingMethod?.isNotEmpty == true)
                        _buildInfoRow('طريقة الشحن المفضلة', customer!.preferredShippingMethod!),
                    ],
                  ),

                  SizedBox(height: 24.h),

                  // Additional Information
                  _buildInfoSection(
                    'معلومات إضافية',
                    [
                      _buildInfoRow('تاريخ الإنشاء', _formatDate(customer!.createdAt)),
                      _buildInfoRow('آخر تحديث', _formatDate(customer!.updatedAt)),
                      if (customer!.lastOrderDate != null)
                        _buildInfoRow('آخر طلب', _formatDate(customer!.lastOrderDate!)),
                      _buildInfoRow('الحالة', customer!.isActive ? 'نشط' : 'غير نشط'),
                    ],
                  ),

                  if (customer!.notes?.isNotEmpty == true) ...[
                    SizedBox(height: 24.h),
                    _buildInfoSection(
                      'ملاحظات',
                      [
                        _buildInfoRow('', customer!.notes!),
                      ],
                    ),
                  ],

                  SizedBox(height: 40.h),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildInfoSection(String title, List<Widget> children) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          title,
          style: Theme.of(context).textTheme.titleLarge?.copyWith(
            fontWeight: FontWeight.bold,
            color: Theme.of(context).primaryColor,
          ),
        ),
        SizedBox(height: 12.h),
        Container(
          padding: EdgeInsets.all(16.w),
          decoration: BoxDecoration(
            color: Colors.grey[50],
            borderRadius: BorderRadius.circular(8.r),
            border: Border.all(color: Colors.grey[200]!),
          ),
          child: Column(
            children: children,
          ),
        ),
      ],
    );
  }

  Widget _buildInfoRow(String label, String value) {
    return Padding(
      padding: EdgeInsets.only(bottom: 8.h),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          if (label.isNotEmpty) ...[
            SizedBox(
              width: 120.w,
              child: Text(
                label,
                style: Theme.of(context).textTheme.bodyMedium?.copyWith(
                  color: Colors.grey[600],
                ),
              ),
            ),
            SizedBox(width: 16.w),
          ],
          Expanded(
            child: Text(
              value,
              style: Theme.of(context).textTheme.bodyMedium?.copyWith(
                fontWeight: FontWeight.w600,
              ),
            ),
          ),
        ],
      ),
    );
  }

  String _formatDate(DateTime date) {
    return '${date.day}/${date.month}/${date.year}';
  }

  void _showDeleteDialog() {
    showDialog(
      context: context,
      builder: (context) => AlertDialog(
        title: const Text('تأكيد الحذف'),
        content: Text('هل أنت متأكد من حذف العميل "${customer!.name}"؟'),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(context),
            child: const Text('إلغاء'),
          ),
          ElevatedButton(
            onPressed: () {
              Navigator.pop(context);
              context.read<CustomersCubit>().deleteCustomer(customer!.id);
              context.pop();
            },
            style: ElevatedButton.styleFrom(backgroundColor: Colors.red),
            child: const Text('حذف'),
          ),
        ],
      ),
    );
  }
}