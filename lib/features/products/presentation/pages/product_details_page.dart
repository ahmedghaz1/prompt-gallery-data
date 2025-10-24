import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:go_router/go_router.dart';

import '../cubit/products_cubit.dart';
import '../../../../core/models/product.dart';

class ProductDetailsPage extends StatefulWidget {
  final String productId;

  const ProductDetailsPage({super.key, required this.productId});

  @override
  State<ProductDetailsPage> createState() => _ProductDetailsPageState();
}

class _ProductDetailsPageState extends State<ProductDetailsPage> {
  Product? product;
  bool isLoading = true;

  @override
  void initState() {
    super.initState();
    _loadProduct();
  }

  void _loadProduct() async {
    try {
      // In a real app, you would fetch the product by ID
      // For now, we'll create a mock product
      await Future.delayed(const Duration(milliseconds: 500));
      
      setState(() {
        product = Product(
          id: widget.productId,
          name: 'لابتوب ديل إكس بي إس 13',
          description: 'لابتوب عالي الأداء مناسب للأعمال والاستخدام الشخصي',
          categoryId: 'electronics',
          categoryName: 'إلكترونيات',
          price: 1500000.0,
          cost: 1200000.0,
          stockQuantity: 5,
          minStockLevel: 2,
          imageUrl: null,
          barcode: '1234567890123',
          sku: 'DELL-XPS13-001',
          unit: 'قطعة',
          weight: 1.3,
          brand: 'ديل',
          color: 'فضي',
          size: '13 بوصة',
          isActive: true,
          isFeatured: true,
          createdAt: DateTime.now().subtract(const Duration(days: 30)),
          updatedAt: DateTime.now(),
          rating: 4.5,
          reviewCount: 23,
          discountPercentage: 10.0,
          discountStartDate: DateTime.now().subtract(const Duration(days: 5)),
          discountEndDate: DateTime.now().add(const Duration(days: 25)),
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
        appBar: AppBar(title: const Text('تفاصيل المنتج')),
        body: const Center(child: CircularProgressIndicator()),
      );
    }

    if (product == null) {
      return Scaffold(
        appBar: AppBar(title: const Text('تفاصيل المنتج')),
        body: Center(
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Icon(Icons.error, size: 64.sp, color: Colors.red),
              SizedBox(height: 16.h),
              Text('لم يتم العثور على المنتج'),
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
        title: const Text('تفاصيل المنتج'),
        actions: [
          IconButton(
            onPressed: () => context.go('/products/edit/${product!.id}'),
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
            // Product Image
            Container(
              height: 300.h,
              width: double.infinity,
              color: Colors.grey[200],
              child: product!.imageUrl != null
                  ? Image.network(
                      product!.imageUrl!,
                      fit: BoxFit.cover,
                    )
                  : Icon(
                      Icons.inventory_2,
                      size: 64.sp,
                      color: Colors.grey[400],
                    ),
            ),

            Padding(
              padding: EdgeInsets.all(16.w),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  // Product Name
                  Text(
                    product!.name,
                    style: Theme.of(context).textTheme.headlineMedium?.copyWith(
                      fontWeight: FontWeight.bold,
                    ),
                  ),

                  SizedBox(height: 8.h),

                  // Category
                  Container(
                    padding: EdgeInsets.symmetric(horizontal: 12.w, vertical: 6.h),
                    decoration: BoxDecoration(
                      color: Theme.of(context).primaryColor.withOpacity(0.1),
                      borderRadius: BorderRadius.circular(16.r),
                    ),
                    child: Text(
                      product!.categoryName,
                      style: TextStyle(
                        color: Theme.of(context).primaryColor,
                        fontWeight: FontWeight.w600,
                      ),
                    ),
                  ),

                  SizedBox(height: 16.h),

                  // Description
                  Text(
                    'الوصف',
                    style: Theme.of(context).textTheme.titleLarge?.copyWith(
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                  SizedBox(height: 8.h),
                  Text(
                    product!.description,
                    style: Theme.of(context).textTheme.bodyLarge,
                  ),

                  SizedBox(height: 24.h),

                  // Pricing Information
                  _buildInfoSection(
                    'معلومات التسعير',
                    [
                      _buildInfoRow('سعر البيع', '${product!.price.toStringAsFixed(0)} د.ع'),
                      _buildInfoRow('سعر التكلفة', '${product!.cost.toStringAsFixed(0)} د.ع'),
                      _buildInfoRow('الربح', '${product!.profit.toStringAsFixed(0)} د.ع'),
                      _buildInfoRow('هامش الربح', '${product!.profitMargin.toStringAsFixed(1)}%'),
                      if (product!.isOnDiscount)
                        _buildInfoRow('السعر بعد الخصم', '${product!.discountedPrice.toStringAsFixed(0)} د.ع'),
                    ],
                  ),

                  SizedBox(height: 24.h),

                  // Inventory Information
                  _buildInfoSection(
                    'معلومات المخزون',
                    [
                      _buildInfoRow('الكمية المتاحة', '${product!.stockQuantity} ${product!.unit}'),
                      _buildInfoRow('الحد الأدنى', '${product!.minStockLevel} ${product!.unit}'),
                      _buildInfoRow('حالة المخزون', product!.isLowStock ? 'قليل' : 'متوفر'),
                      _buildInfoRow('الوحدة', product!.unit),
                      _buildInfoRow('الوزن', '${product!.weight} كيلو'),
                    ],
                  ),

                  SizedBox(height: 24.h),

                  // Product Details
                  _buildInfoSection(
                    'تفاصيل المنتج',
                    [
                      if (product!.brand != null)
                        _buildInfoRow('العلامة التجارية', product!.brand!),
                      if (product!.color != null)
                        _buildInfoRow('اللون', product!.color!),
                      if (product!.size != null)
                        _buildInfoRow('الحجم', product!.size!),
                      if (product!.barcode != null)
                        _buildInfoRow('الباركود', product!.barcode!),
                      if (product!.sku != null)
                        _buildInfoRow('رمز المنتج', product!.sku!),
                    ],
                  ),

                  SizedBox(height: 24.h),

                  // Status Information
                  _buildInfoSection(
                    'حالة المنتج',
                    [
                      _buildInfoRow('الحالة', product!.isActive ? 'نشط' : 'غير نشط'),
                      _buildInfoRow('مميز', product!.isFeatured ? 'نعم' : 'لا'),
                      _buildInfoRow('التقييم', '${product!.rating}/5 (${product!.reviewCount} تقييم)'),
                      _buildInfoRow('تاريخ الإنشاء', _formatDate(product!.createdAt)),
                      _buildInfoRow('آخر تحديث', _formatDate(product!.updatedAt)),
                    ],
                  ),

                  if (product!.isOnDiscount) ...[
                    SizedBox(height: 24.h),
                    Container(
                      padding: EdgeInsets.all(16.w),
                      decoration: BoxDecoration(
                        color: Colors.red.withOpacity(0.1),
                        borderRadius: BorderRadius.circular(8.r),
                        border: Border.all(color: Colors.red.withOpacity(0.3)),
                      ),
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(
                            'خصم ${product!.discountPercentage.toStringAsFixed(0)}%',
                            style: Theme.of(context).textTheme.titleMedium?.copyWith(
                              color: Colors.red,
                              fontWeight: FontWeight.bold,
                            ),
                          ),
                          SizedBox(height: 8.h),
                          Text(
                            'من ${_formatDate(product!.discountStartDate!)} إلى ${_formatDate(product!.discountEndDate!)}',
                            style: Theme.of(context).textTheme.bodyMedium?.copyWith(
                              color: Colors.red[700],
                            ),
                          ),
                        ],
                      ),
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
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Text(
            label,
            style: Theme.of(context).textTheme.bodyMedium?.copyWith(
              color: Colors.grey[600],
            ),
          ),
          Text(
            value,
            style: Theme.of(context).textTheme.bodyMedium?.copyWith(
              fontWeight: FontWeight.w600,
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
        content: Text('هل أنت متأكد من حذف المنتج "${product!.name}"؟'),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(context),
            child: const Text('إلغاء'),
          ),
          ElevatedButton(
            onPressed: () {
              Navigator.pop(context);
              context.read<ProductsCubit>().deleteProduct(product!.id);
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