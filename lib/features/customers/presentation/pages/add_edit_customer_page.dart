import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:go_router/go_router.dart';

import '../cubit/customers_cubit.dart';
import '../../../../core/models/customer.dart';

class AddEditCustomerPage extends StatefulWidget {
  final String? customerId;

  const AddEditCustomerPage({super.key, this.customerId});

  @override
  State<AddEditCustomerPage> createState() => _AddEditCustomerPageState();
}

class _AddEditCustomerPageState extends State<AddEditCustomerPage> {
  final _formKey = GlobalKey<FormState>();
  final _nameController = TextEditingController();
  final _phoneController = TextEditingController();
  final _emailController = TextEditingController();
  final _addressController = TextEditingController();
  final _cityController = TextEditingController();
  final _countryController = TextEditingController();
  final _notesController = TextEditingController();
  final _companyNameController = TextEditingController();
  final _taxNumberController = TextEditingController();
  final _contactPersonController = TextEditingController();
  final _creditLimitController = TextEditingController();

  bool _isActive = true;
  bool _isLoading = false;

  @override
  void initState() {
    super.initState();
    if (widget.customerId != null) {
      _loadCustomer();
    }
  }

  void _loadCustomer() {
    // Load customer data if editing
    // This would typically fetch from the cubit
  }

  @override
  void dispose() {
    _nameController.dispose();
    _phoneController.dispose();
    _emailController.dispose();
    _addressController.dispose();
    _cityController.dispose();
    _countryController.dispose();
    _notesController.dispose();
    _companyNameController.dispose();
    _taxNumberController.dispose();
    _contactPersonController.dispose();
    _creditLimitController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text(widget.customerId != null ? 'تعديل العميل' : 'إضافة عميل جديد'),
      ),
      body: Form(
        key: _formKey,
        child: SingleChildScrollView(
          padding: EdgeInsets.all(16.w),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              // Basic Information
              _buildSectionHeader('المعلومات الأساسية'),
              _buildTextField(
                controller: _nameController,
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
                controller: _phoneController,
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
                controller: _emailController,
                label: 'البريد الإلكتروني',
                hint: 'أدخل البريد الإلكتروني',
                keyboardType: TextInputType.emailAddress,
              ),

              SizedBox(height: 24.h),

              // Address Information
              _buildSectionHeader('معلومات العنوان'),
              _buildTextField(
                controller: _addressController,
                label: 'العنوان',
                hint: 'أدخل العنوان',
                maxLines: 2,
              ),
              Row(
                children: [
                  Expanded(
                    child: _buildTextField(
                      controller: _cityController,
                      label: 'المدينة',
                      hint: 'أدخل المدينة',
                    ),
                  ),
                  SizedBox(width: 16.w),
                  Expanded(
                    child: _buildTextField(
                      controller: _countryController,
                      label: 'البلد',
                      hint: 'أدخل البلد',
                    ),
                  ),
                ],
              ),

              SizedBox(height: 24.h),

              // Company Information
              _buildSectionHeader('معلومات الشركة'),
              _buildTextField(
                controller: _companyNameController,
                label: 'اسم الشركة',
                hint: 'أدخل اسم الشركة',
              ),
              _buildTextField(
                controller: _taxNumberController,
                label: 'رقم الضريبة',
                hint: 'أدخل رقم الضريبة',
              ),
              _buildTextField(
                controller: _contactPersonController,
                label: 'الشخص المسؤول',
                hint: 'أدخل اسم الشخص المسؤول',
              ),

              SizedBox(height: 24.h),

              // Financial Information
              _buildSectionHeader('المعلومات المالية'),
              _buildTextField(
                controller: _creditLimitController,
                label: 'حد الائتمان',
                hint: '0.0',
                keyboardType: TextInputType.number,
              ),

              SizedBox(height: 24.h),

              // Additional Information
              _buildSectionHeader('معلومات إضافية'),
              _buildTextField(
                controller: _notesController,
                label: 'ملاحظات',
                hint: 'أدخل أي ملاحظات إضافية',
                maxLines: 3,
              ),

              SizedBox(height: 24.h),

              // Status
              _buildSectionHeader('الحالة'),
              SwitchListTile(
                title: const Text('نشط'),
                subtitle: const Text('العميل نشط ويمكن التعامل معه'),
                value: _isActive,
                onChanged: (value) => setState(() => _isActive = value),
              ),

              SizedBox(height: 40.h),

              // Save Button
              SizedBox(
                width: double.infinity,
                height: 50.h,
                child: ElevatedButton(
                  onPressed: _isLoading ? null : _saveCustomer,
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
                          widget.customerId != null ? 'تحديث العميل' : 'حفظ العميل',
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

  void _saveCustomer() async {
    if (_formKey.currentState!.validate()) {
      setState(() {
        _isLoading = true;
      });

      final customer = Customer(
        id: widget.customerId ?? DateTime.now().millisecondsSinceEpoch.toString(),
        name: _nameController.text,
        phone: _phoneController.text,
        email: _emailController.text.isNotEmpty ? _emailController.text : null,
        address: _addressController.text.isNotEmpty ? _addressController.text : null,
        city: _cityController.text.isNotEmpty ? _cityController.text : null,
        country: _countryController.text.isNotEmpty ? _countryController.text : null,
        notes: _notesController.text.isNotEmpty ? _notesController.text : null,
        companyName: _companyNameController.text.isNotEmpty ? _companyNameController.text : null,
        taxNumber: _taxNumberController.text.isNotEmpty ? _taxNumberController.text : null,
        contactPerson: _contactPersonController.text.isNotEmpty ? _contactPersonController.text : null,
        creditLimit: double.tryParse(_creditLimitController.text) ?? 0.0,
        isActive: _isActive,
        createdAt: DateTime.now(),
        updatedAt: DateTime.now(),
      );

      if (widget.customerId != null) {
        context.read<CustomersCubit>().updateCustomer(customer);
      } else {
        context.read<CustomersCubit>().addCustomer(customer);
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