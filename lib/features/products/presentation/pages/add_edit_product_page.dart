import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:go_router/go_router.dart';

import '../cubit/products_cubit.dart';
import '../../../../core/models/product.dart';

class AddEditProductPage extends StatefulWidget {
  final String? productId;

  const AddEditProductPage({super.key, this.productId});

  @override
  State<AddEditProductPage> createState() => _AddEditProductPageState();
}

class _AddEditProductPageState extends State<AddEditProductPage> {
  final _formKey = GlobalKey<FormState>();
  final _nameController = TextEditingController();
  final _descriptionController = TextEditingController();
  final _priceController = TextEditingController();
  final _costController = TextEditingController();
  final _stockController = TextEditingController();
  final _minStockController = TextEditingController();
  final _barcodeController = TextEditingController();
  final _skuController = TextEditingController();
  final _weightController = TextEditingController();
  final _brandController = TextEditingController();
  final _colorController = TextEditingController();
  final _sizeController = TextEditingController();

  String _selectedCategory = 'إلكترونيات';
  String _selectedUnit = 'قطعة';
  bool _isActive = true;
  bool _isFeatured = false;
  bool _isLoading = false;

  @override
  void initState() {
    super.initState();
    if (widget.productId != null) {
      _loadProduct();
    }
  }

  void _loadProduct() {
    // Load product data if editing
    // This would typically fetch from the cubit
  }

  @override
  void dispose() {
    _nameController.dispose();
    _descriptionController.dispose();
    _priceController.dispose();
    _costController.dispose();
    _stockController.dispose();
    _minStockController.dispose();
    _barcodeController.dispose();
    _skuController.dispose();
    _weightController.dispose();
    _brandController.dispose();
    _colorController.dispose();
    _sizeController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text(widget.productId != null ? 'تعديل المنتج' : 'إضافة منتج جديد'),
        actions: [
          if (widget.productId != null)
            IconButton(
              onPressed: _deleteProduct,
              icon: const Icon(Icons.delete),
            ),
        ],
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
                label: 'اسم المنتج',
                hint: 'أدخل اسم المنتج',
                validator: (value) {
                  if (value == null || value.isEmpty) {
                    return 'يرجى إدخال اسم المنتج';
                  }
                  return null;
                },
              ),
              _buildTextField(
                controller: _descriptionController,
                label: 'وصف المنتج',
                hint: 'أدخل وصف المنتج',
                maxLines: 3,
              ),
              _buildDropdownField(
                label: 'الفئة',
                value: _selectedCategory,
                items: ['إلكترونيات', 'ملابس', 'أطعمة', 'أدوات منزلية', 'كتب', 'أخرى'],
                onChanged: (value) => setState(() => _selectedCategory = value!),
              ),

              SizedBox(height: 24.h),

              // Pricing Information
              _buildSectionHeader('معلومات التسعير'),
              Row(
                children: [
                  Expanded(
                    child: _buildTextField(
                      controller: _priceController,
                      label: 'سعر البيع',
                      hint: '0.0',
                      keyboardType: TextInputType.number,
                      validator: (value) {
                        if (value == null || value.isEmpty) {
                          return 'يرجى إدخال سعر البيع';
                        }
                        if (double.tryParse(value) == null) {
                          return 'يرجى إدخال رقم صحيح';
                        }
                        return null;
                      },
                    ),
                  ),
                  SizedBox(width: 16.w),
                  Expanded(
                    child: _buildTextField(
                      controller: _costController,
                      label: 'سعر التكلفة',
                      hint: '0.0',
                      keyboardType: TextInputType.number,
                      validator: (value) {
                        if (value == null || value.isEmpty) {
                          return 'يرجى إدخال سعر التكلفة';
                        }
                        if (double.tryParse(value) == null) {
                          return 'يرجى إدخال رقم صحيح';
                        }
                        return null;
                      },
                    ),
                  ),
                ],
              ),

              SizedBox(height: 24.h),

              // Inventory Information
              _buildSectionHeader('معلومات المخزون'),
              Row(
                children: [
                  Expanded(
                    child: _buildTextField(
                      controller: _stockController,
                      label: 'الكمية المتاحة',
                      hint: '0',
                      keyboardType: TextInputType.number,
                      validator: (value) {
                        if (value == null || value.isEmpty) {
                          return 'يرجى إدخال الكمية';
                        }
                        if (int.tryParse(value) == null) {
                          return 'يرجى إدخال رقم صحيح';
                        }
                        return null;
                      },
                    ),
                  ),
                  SizedBox(width: 16.w),
                  Expanded(
                    child: _buildTextField(
                      controller: _minStockController,
                      label: 'الحد الأدنى',
                      hint: '0',
                      keyboardType: TextInputType.number,
                      validator: (value) {
                        if (value == null || value.isEmpty) {
                          return 'يرجى إدخال الحد الأدنى';
                        }
                        if (int.tryParse(value) == null) {
                          return 'يرجى إدخال رقم صحيح';
                        }
                        return null;
                      },
                    ),
                  ),
                ],
              ),
              _buildDropdownField(
                label: 'الوحدة',
                value: _selectedUnit,
                items: ['قطعة', 'كيلو', 'لتر', 'متر', 'صندوق', 'أخرى'],
                onChanged: (value) => setState(() => _selectedUnit = value!),
              ),

              SizedBox(height: 24.h),

              // Additional Information
              _buildSectionHeader('معلومات إضافية'),
              _buildTextField(
                controller: _barcodeController,
                label: 'الباركود',
                hint: 'أدخل الباركود',
              ),
              _buildTextField(
                controller: _skuController,
                label: 'رمز المنتج (SKU)',
                hint: 'أدخل رمز المنتج',
              ),
              _buildTextField(
                controller: _weightController,
                label: 'الوزن',
                hint: '0.0',
                keyboardType: TextInputType.number,
              ),
              _buildTextField(
                controller: _brandController,
                label: 'العلامة التجارية',
                hint: 'أدخل العلامة التجارية',
              ),
              _buildTextField(
                controller: _colorController,
                label: 'اللون',
                hint: 'أدخل اللون',
              ),
              _buildTextField(
                controller: _sizeController,
                label: 'الحجم',
                hint: 'أدخل الحجم',
              ),

              SizedBox(height: 24.h),

              // Status Options
              _buildSectionHeader('خيارات الحالة'),
              SwitchListTile(
                title: const Text('نشط'),
                subtitle: const Text('المنتج متاح للبيع'),
                value: _isActive,
                onChanged: (value) => setState(() => _isActive = value),
              ),
              SwitchListTile(
                title: const Text('مميز'),
                subtitle: const Text('عرض المنتج في الصفحة الرئيسية'),
                value: _isFeatured,
                onChanged: (value) => setState(() => _isFeatured = value),
              ),

              SizedBox(height: 40.h),

              // Save Button
              SizedBox(
                width: double.infinity,
                height: 50.h,
                child: ElevatedButton(
                  onPressed: _isLoading ? null : _saveProduct,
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
                          widget.productId != null ? 'تحديث المنتج' : 'حفظ المنتج',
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

  Widget _buildDropdownField({
    required String label,
    required String value,
    required List<String> items,
    required ValueChanged<String?> onChanged,
  }) {
    return Padding(
      padding: EdgeInsets.only(bottom: 16.h),
      child: DropdownButtonFormField<String>(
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
            child: Text(item),
          );
        }).toList(),
        onChanged: onChanged,
      ),
    );
  }

  void _saveProduct() async {
    if (_formKey.currentState!.validate()) {
      setState(() {
        _isLoading = true;
      });

      final product = Product(
        id: widget.productId ?? DateTime.now().millisecondsSinceEpoch.toString(),
        name: _nameController.text,
        description: _descriptionController.text,
        categoryId: _selectedCategory,
        categoryName: _selectedCategory,
        price: double.parse(_priceController.text),
        cost: double.parse(_costController.text),
        stockQuantity: int.parse(_stockController.text),
        minStockLevel: int.parse(_minStockController.text),
        barcode: _barcodeController.text.isNotEmpty ? _barcodeController.text : null,
        sku: _skuController.text.isNotEmpty ? _skuController.text : null,
        unit: _selectedUnit,
        weight: double.tryParse(_weightController.text) ?? 0.0,
        brand: _brandController.text.isNotEmpty ? _brandController.text : null,
        color: _colorController.text.isNotEmpty ? _colorController.text : null,
        size: _sizeController.text.isNotEmpty ? _sizeController.text : null,
        isActive: _isActive,
        isFeatured: _isFeatured,
        createdAt: DateTime.now(),
        updatedAt: DateTime.now(),
      );

      if (widget.productId != null) {
        context.read<ProductsCubit>().updateProduct(product);
      } else {
        context.read<ProductsCubit>().addProduct(product);
      }

      setState(() {
        _isLoading = false;
      });

      if (mounted) {
        context.pop();
      }
    }
  }

  void _deleteProduct() {
    showDialog(
      context: context,
      builder: (context) => AlertDialog(
        title: const Text('تأكيد الحذف'),
        content: const Text('هل أنت متأكد من حذف هذا المنتج؟'),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(context),
            child: const Text('إلغاء'),
          ),
          ElevatedButton(
            onPressed: () {
              Navigator.pop(context);
              context.read<ProductsCubit>().deleteProduct(widget.productId!);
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