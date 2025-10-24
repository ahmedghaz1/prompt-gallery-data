import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:flutter_animate/flutter_animate.dart';

import '../../../../core/models/product.dart';
import '../../../../core/providers/products_provider.dart';
import '../../../../core/providers/categories_provider.dart';
import '../../../../core/constants/app_constants.dart';

class AddEditProductPage extends ConsumerStatefulWidget {
  final Product? product;

  const AddEditProductPage({
    super.key,
    this.product,
  });

  @override
  ConsumerState<AddEditProductPage> createState() => _AddEditProductPageState();
}

class _AddEditProductPageState extends ConsumerState<AddEditProductPage> {
  final _formKey = GlobalKey<FormState>();
  final _nameController = TextEditingController();
  final _descriptionController = TextEditingController();
  final _priceController = TextEditingController();
  final _costPriceController = TextEditingController();
  final _quantityController = TextEditingController();
  final _barcodeController = TextEditingController();
  final _minStockController = TextEditingController();
  final _supplierController = TextEditingController();
  final _locationController = TextEditingController();

  String? _selectedCategoryId;
  String? _selectedUnit;
  DateTime? _expiryDate;
  bool _isLoading = false;

  final List<String> _units = [
    'قطعة',
    'كيلو',
    'لتر',
    'متر',
    'علبة',
    'كرتون',
    'حبة',
    'زجاجة',
  ];

  @override
  void initState() {
    super.initState();
    if (widget.product != null) {
      _initializeFields();
    }
  }

  void _initializeFields() {
    final product = widget.product!;
    _nameController.text = product.name;
    _descriptionController.text = product.description;
    _priceController.text = product.price.toString();
    _costPriceController.text = product.costPrice?.toString() ?? '';
    _quantityController.text = product.quantity.toString();
    _barcodeController.text = product.barcode ?? '';
    _minStockController.text = product.minStockLevel?.toString() ?? '';
    _supplierController.text = product.supplier ?? '';
    _locationController.text = product.location ?? '';
    _selectedCategoryId = product.categoryId;
    _selectedUnit = product.unit;
    _expiryDate = product.expiryDate;
  }

  @override
  void dispose() {
    _nameController.dispose();
    _descriptionController.dispose();
    _priceController.dispose();
    _costPriceController.dispose();
    _quantityController.dispose();
    _barcodeController.dispose();
    _minStockController.dispose();
    _supplierController.dispose();
    _locationController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final categoriesState = ref.watch(categoriesProvider);
    final theme = Theme.of(context);
    final isEditing = widget.product != null;

    return Scaffold(
      body: CustomScrollView(
        slivers: [
          // App Bar
          SliverAppBar(
            pinned: true,
            backgroundColor: theme.primaryColor,
            foregroundColor: Colors.white,
            title: Text(
              isEditing ? 'تعديل المنتج' : 'إضافة منتج جديد',
              style: GoogleFonts.cairo(
                fontSize: 20,
                fontWeight: FontWeight.bold,
              ),
            ),
            actions: [
              if (isEditing)
                IconButton(
                  onPressed: _showDeleteDialog,
                  icon: const Icon(Icons.delete_rounded),
                ),
            ],
          ),

          // Form Content
          SliverToBoxAdapter(
            child: Padding(
              padding: const EdgeInsets.all(16),
              child: Form(
                key: _formKey,
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.stretch,
                  children: [
                    // Basic Information Section
                    _buildSectionCard(
                      title: 'المعلومات الأساسية',
                      icon: Icons.info_rounded,
                      children: [
                        _buildTextField(
                          controller: _nameController,
                          label: 'اسم المنتج',
                          hint: 'أدخل اسم المنتج',
                          icon: Icons.inventory_2_rounded,
                          validator: (value) {
                            if (value == null || value.trim().isEmpty) {
                              return 'يرجى إدخال اسم المنتج';
                            }
                            if (value.length > AppConstants.maxProductNameLength) {
                              return 'اسم المنتج طويل جداً';
                            }
                            return null;
                          },
                        ),
                        const SizedBox(height: 16),
                        _buildTextField(
                          controller: _descriptionController,
                          label: 'الوصف',
                          hint: 'أدخل وصف المنتج',
                          icon: Icons.description_rounded,
                          maxLines: 3,
                          validator: (value) {
                            if (value != null && value.length > AppConstants.maxDescriptionLength) {
                              return 'الوصف طويل جداً';
                            }
                            return null;
                          },
                        ),
                        const SizedBox(height: 16),
                        _buildCategoryDropdown(categoriesState.categories),
                      ],
                    ),

                    const SizedBox(height: 20),

                    // Pricing Section
                    _buildSectionCard(
                      title: 'التسعير والكمية',
                      icon: Icons.monetization_on_rounded,
                      children: [
                        Row(
                          children: [
                            Expanded(
                              child: _buildTextField(
                                controller: _priceController,
                                label: 'سعر البيع',
                                hint: '0.00',
                                icon: Icons.sell_rounded,
                                keyboardType: TextInputType.number,
                                validator: (value) {
                                  if (value == null || value.trim().isEmpty) {
                                    return 'يرجى إدخال السعر';
                                  }
                                  final price = double.tryParse(value);
                                  if (price == null || price < 0) {
                                    return 'سعر غير صحيح';
                                  }
                                  return null;
                                },
                              ),
                            ),
                            const SizedBox(width: 12),
                            Expanded(
                              child: _buildTextField(
                                controller: _costPriceController,
                                label: 'سعر التكلفة',
                                hint: '0.00',
                                icon: Icons.shopping_cart_rounded,
                                keyboardType: TextInputType.number,
                                validator: (value) {
                                  if (value != null && value.isNotEmpty) {
                                    final price = double.tryParse(value);
                                    if (price == null || price < 0) {
                                      return 'سعر غير صحيح';
                                    }
                                  }
                                  return null;
                                },
                              ),
                            ),
                          ],
                        ),
                        const SizedBox(height: 16),
                        Row(
                          children: [
                            Expanded(
                              child: _buildTextField(
                                controller: _quantityController,
                                label: 'الكمية',
                                hint: '0',
                                icon: Icons.numbers_rounded,
                                keyboardType: TextInputType.number,
                                validator: (value) {
                                  if (value == null || value.trim().isEmpty) {
                                    return 'يرجى إدخال الكمية';
                                  }
                                  final quantity = int.tryParse(value);
                                  if (quantity == null || quantity < 0) {
                                    return 'كمية غير صحيحة';
                                  }
                                  return null;
                                },
                              ),
                            ),
                            const SizedBox(width: 12),
                            Expanded(
                              child: _buildUnitDropdown(),
                            ),
                          ],
                        ),
                      ],
                    ),

                    const SizedBox(height: 20),

                    // Additional Information Section
                    _buildSectionCard(
                      title: 'معلومات إضافية',
                      icon: Icons.more_horiz_rounded,
                      children: [
                        _buildTextField(
                          controller: _barcodeController,
                          label: 'الباركود',
                          hint: 'أدخل رقم الباركود',
                          icon: Icons.qr_code_rounded,
                        ),
                        const SizedBox(height: 16),
                        Row(
                          children: [
                            Expanded(
                              child: _buildTextField(
                                controller: _minStockController,
                                label: 'الحد الأدنى للمخزون',
                                hint: '10',
                                icon: Icons.warning_rounded,
                                keyboardType: TextInputType.number,
                              ),
                            ),
                            const SizedBox(width: 12),
                            Expanded(
                              child: _buildExpiryDateField(),
                            ),
                          ],
                        ),
                        const SizedBox(height: 16),
                        Row(
                          children: [
                            Expanded(
                              child: _buildTextField(
                                controller: _supplierController,
                                label: 'المورد',
                                hint: 'اسم المورد',
                                icon: Icons.business_rounded,
                              ),
                            ),
                            const SizedBox(width: 12),
                            Expanded(
                              child: _buildTextField(
                                controller: _locationController,
                                label: 'الموقع',
                                hint: 'موقع التخزين',
                                icon: Icons.location_on_rounded,
                              ),
                            ),
                          ],
                        ),
                      ],
                    ),

                    const SizedBox(height: 32),

                    // Save Button
                    ElevatedButton(
                      onPressed: _isLoading ? null : _saveProduct,
                      style: ElevatedButton.styleFrom(
                        padding: const EdgeInsets.symmetric(vertical: 16),
                        shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(12),
                        ),
                      ),
                      child: _isLoading
                          ? const SizedBox(
                              height: 20,
                              width: 20,
                              child: CircularProgressIndicator(
                                strokeWidth: 2,
                                valueColor: AlwaysStoppedAnimation<Color>(Colors.white),
                              ),
                            )
                          : Text(
                              isEditing ? 'حفظ التغييرات' : 'إضافة المنتج',
                              style: GoogleFonts.cairo(
                                fontSize: 16,
                                fontWeight: FontWeight.bold,
                              ),
                            ),
                    ),

                    const SizedBox(height: 100), // Bottom padding
                  ],
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildSectionCard({
    required String title,
    required IconData icon,
    required List<Widget> children,
  }) {
    final theme = Theme.of(context);

    return Container(
      decoration: BoxDecoration(
        color: theme.cardColor,
        borderRadius: BorderRadius.circular(16),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withOpacity(0.05),
            blurRadius: 10,
            offset: const Offset(0, 4),
          ),
        ],
      ),
      child: Padding(
        padding: const EdgeInsets.all(20),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              children: [
                Container(
                  padding: const EdgeInsets.all(8),
                  decoration: BoxDecoration(
                    color: theme.primaryColor.withOpacity(0.1),
                    borderRadius: BorderRadius.circular(8),
                  ),
                  child: Icon(
                    icon,
                    color: theme.primaryColor,
                    size: 20,
                  ),
                ),
                const SizedBox(width: 12),
                Text(
                  title,
                  style: GoogleFonts.cairo(
                    fontSize: 16,
                    fontWeight: FontWeight.bold,
                    color: theme.colorScheme.onSurface,
                  ),
                ),
              ],
            ),
            const SizedBox(height: 20),
            ...children,
          ],
        ),
      ),
    ).animate().fadeIn(duration: 600.ms).slideY(begin: 0.1);
  }

  Widget _buildTextField({
    required TextEditingController controller,
    required String label,
    required String hint,
    required IconData icon,
    int maxLines = 1,
    TextInputType? keyboardType,
    String? Function(String?)? validator,
  }) {
    return TextFormField(
      controller: controller,
      decoration: InputDecoration(
        labelText: label,
        hintText: hint,
        prefixIcon: Icon(icon),
      ),
      maxLines: maxLines,
      keyboardType: keyboardType,
      validator: validator,
    );
  }

  Widget _buildCategoryDropdown(List categories) {
    final theme = Theme.of(context);

    return DropdownButtonFormField<String>(
      value: _selectedCategoryId,
      decoration: const InputDecoration(
        labelText: 'التصنيف',
        prefixIcon: Icon(Icons.category_rounded),
      ),
      items: categories.map<DropdownMenuItem<String>>((category) {
        return DropdownMenuItem<String>(
          value: category.id,
          child: Row(
            children: [
              Container(
                width: 12,
                height: 12,
                decoration: BoxDecoration(
                  color: Color(category.color),
                  shape: BoxShape.circle,
                ),
              ),
              const SizedBox(width: 8),
              Text(category.name),
            ],
          ),
        );
      }).toList(),
      onChanged: (value) {
        setState(() {
          _selectedCategoryId = value;
        });
      },
      validator: (value) {
        if (value == null || value.isEmpty) {
          return 'يرجى اختيار التصنيف';
        }
        return null;
      },
    );
  }

  Widget _buildUnitDropdown() {
    return DropdownButtonFormField<String>(
      value: _selectedUnit,
      decoration: const InputDecoration(
        labelText: 'الوحدة',
        prefixIcon: Icon(Icons.straighten_rounded),
      ),
      items: _units.map<DropdownMenuItem<String>>((unit) {
        return DropdownMenuItem<String>(
          value: unit,
          child: Text(unit),
        );
      }).toList(),
      onChanged: (value) {
        setState(() {
          _selectedUnit = value;
        });
      },
    );
  }

  Widget _buildExpiryDateField() {
    return TextFormField(
      readOnly: true,
      decoration: InputDecoration(
        labelText: 'تاريخ الانتهاء',
        hintText: _expiryDate != null
            ? '${_expiryDate!.day}/${_expiryDate!.month}/${_expiryDate!.year}'
            : 'اختياري',
        prefixIcon: const Icon(Icons.calendar_today_rounded),
        suffixIcon: _expiryDate != null
            ? IconButton(
                onPressed: () {
                  setState(() {
                    _expiryDate = null;
                  });
                },
                icon: const Icon(Icons.clear_rounded),
              )
            : null,
      ),
      onTap: _selectExpiryDate,
    );
  }

  Future<void> _selectExpiryDate() async {
    final date = await showDatePicker(
      context: context,
      initialDate: _expiryDate ?? DateTime.now().add(const Duration(days: 365)),
      firstDate: DateTime.now(),
      lastDate: DateTime.now().add(const Duration(days: 3650)),
    );

    if (date != null) {
      setState(() {
        _expiryDate = date;
      });
    }
  }

  Future<void> _saveProduct() async {
    if (!_formKey.currentState!.validate()) {
      return;
    }

    setState(() {
      _isLoading = true;
    });

    try {
      final product = Product(
        id: widget.product?.id,
        name: _nameController.text.trim(),
        description: _descriptionController.text.trim(),
        price: double.parse(_priceController.text),
        quantity: int.parse(_quantityController.text),
        categoryId: _selectedCategoryId!,
        barcode: _barcodeController.text.trim().isEmpty 
            ? null 
            : _barcodeController.text.trim(),
        costPrice: _costPriceController.text.trim().isEmpty 
            ? null 
            : double.parse(_costPriceController.text),
        unit: _selectedUnit,
        minStockLevel: _minStockController.text.trim().isEmpty 
            ? null 
            : int.parse(_minStockController.text),
        supplier: _supplierController.text.trim().isEmpty 
            ? null 
            : _supplierController.text.trim(),
        location: _locationController.text.trim().isEmpty 
            ? null 
            : _locationController.text.trim(),
        expiryDate: _expiryDate,
        createdAt: widget.product?.createdAt,
      );

      if (widget.product != null) {
        await ref.read(productsProvider.notifier).updateProduct(product);
      } else {
        await ref.read(productsProvider.notifier).addProduct(product);
      }

      if (mounted) {
        Navigator.of(context).pop();
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(
            content: Text(
              widget.product != null 
                  ? AppConstants.updateSuccess 
                  : AppConstants.saveSuccess,
            ),
            backgroundColor: Colors.green,
          ),
        );
      }
    } catch (e) {
      if (mounted) {
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(
            content: Text('خطأ في الحفظ: $e'),
            backgroundColor: Colors.red,
          ),
        );
      }
    } finally {
      if (mounted) {
        setState(() {
          _isLoading = false;
        });
      }
    }
  }

  void _showDeleteDialog() {
    showDialog(
      context: context,
      builder: (context) => AlertDialog(
        title: Text(
          'حذف المنتج',
          style: GoogleFonts.cairo(fontWeight: FontWeight.bold),
        ),
        content: Text(
          'هل أنت متأكد من حذف هذا المنتج؟ لا يمكن التراجع عن هذا الإجراء.',
          style: GoogleFonts.cairo(),
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.of(context).pop(),
            child: const Text('إلغاء'),
          ),
          ElevatedButton(
            onPressed: () async {
              Navigator.of(context).pop();
              await ref.read(productsProvider.notifier).deleteProduct(widget.product!.id);
              if (mounted) {
                Navigator.of(context).pop();
                ScaffoldMessenger.of(context).showSnackBar(
                  const SnackBar(
                    content: Text(AppConstants.deleteSuccess),
                    backgroundColor: Colors.green,
                  ),
                );
              }
            },
            style: ElevatedButton.styleFrom(
              backgroundColor: Colors.red,
              foregroundColor: Colors.white,
            ),
            child: const Text('حذف'),
          ),
        ],
      ),
    );
  }
}