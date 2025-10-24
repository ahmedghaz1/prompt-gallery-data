import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

class ProductFilterBottomSheet extends StatefulWidget {
  final String selectedCategory;
  final String sortBy;
  final bool showLowStockOnly;
  final Function(String category, String sortBy, bool lowStockOnly) onApplyFilters;

  const ProductFilterBottomSheet({
    super.key,
    required this.selectedCategory,
    required this.sortBy,
    required this.showLowStockOnly,
    required this.onApplyFilters,
  });

  @override
  State<ProductFilterBottomSheet> createState() => _ProductFilterBottomSheetState();
}

class _ProductFilterBottomSheetState extends State<ProductFilterBottomSheet> {
  late String selectedCategory;
  late String sortBy;
  late bool showLowStockOnly;

  final List<String> categories = [
    'الكل',
    'إلكترونيات',
    'ملابس',
    'أطعمة',
    'أدوات منزلية',
    'كتب',
    'أخرى',
  ];

  final List<String> sortOptions = [
    'الاسم',
    'السعر',
    'المخزون',
    'تاريخ الإضافة',
    'الأكثر مبيعاً',
  ];

  @override
  void initState() {
    super.initState();
    selectedCategory = widget.selectedCategory;
    sortBy = widget.sortBy;
    showLowStockOnly = widget.showLowStockOnly;
  }

  @override
  Widget build(BuildContext context) {
    return Container(
      height: MediaQuery.of(context).size.height * 0.7,
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.only(
          topLeft: Radius.circular(20.r),
          topRight: Radius.circular(20.r),
        ),
      ),
      child: Column(
        children: [
          // Handle Bar
          Container(
            margin: EdgeInsets.only(top: 12.h),
            width: 40.w,
            height: 4.h,
            decoration: BoxDecoration(
              color: Colors.grey[300],
              borderRadius: BorderRadius.circular(2.r),
            ),
          ),

          // Header
          Padding(
            padding: EdgeInsets.all(20.w),
            child: Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Text(
                  'تصفية المنتجات',
                  style: Theme.of(context).textTheme.headlineSmall?.copyWith(
                    fontWeight: FontWeight.bold,
                  ),
                ),
                TextButton(
                  onPressed: () => Navigator.of(context).pop(),
                  child: const Text('إلغاء'),
                ),
              ],
            ),
          ),

          // Content
          Expanded(
            child: SingleChildScrollView(
              padding: EdgeInsets.symmetric(horizontal: 20.w),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  // Category Filter
                  Text(
                    'الفئة',
                    style: Theme.of(context).textTheme.titleMedium?.copyWith(
                      fontWeight: FontWeight.w600,
                    ),
                  ),
                  SizedBox(height: 12.h),
                  Wrap(
                    spacing: 8.w,
                    runSpacing: 8.h,
                    children: categories.map((category) {
                      final isSelected = selectedCategory == category;
                      return FilterChip(
                        label: Text(category),
                        selected: isSelected,
                        onSelected: (selected) {
                          setState(() {
                            selectedCategory = category;
                          });
                        },
                        selectedColor: Theme.of(context).primaryColor.withOpacity(0.2),
                        checkmarkColor: Theme.of(context).primaryColor,
                      );
                    }).toList(),
                  ),

                  SizedBox(height: 24.h),

                  // Sort By
                  Text(
                    'ترتيب حسب',
                    style: Theme.of(context).textTheme.titleMedium?.copyWith(
                      fontWeight: FontWeight.w600,
                    ),
                  ),
                  SizedBox(height: 12.h),
                  ...sortOptions.map((option) {
                    final isSelected = sortBy == option;
                    return RadioListTile<String>(
                      title: Text(option),
                      value: option,
                      groupValue: sortBy,
                      onChanged: (value) {
                        setState(() {
                          sortBy = value!;
                        });
                      },
                      contentPadding: EdgeInsets.zero,
                    );
                  }).toList(),

                  SizedBox(height: 24.h),

                  // Low Stock Filter
                  SwitchListTile(
                    title: const Text('عرض المنتجات قليلة المخزون فقط'),
                    subtitle: const Text('المنتجات التي تحتاج إعادة تموين'),
                    value: showLowStockOnly,
                    onChanged: (value) {
                      setState(() {
                        showLowStockOnly = value;
                      });
                    },
                    contentPadding: EdgeInsets.zero,
                  ),

                  SizedBox(height: 40.h),
                ],
              ),
            ),
          ),

          // Apply Button
          Padding(
            padding: EdgeInsets.all(20.w),
            child: SizedBox(
              width: double.infinity,
              child: ElevatedButton(
                onPressed: () {
                  widget.onApplyFilters(selectedCategory, sortBy, showLowStockOnly);
                  Navigator.of(context).pop();
                },
                style: ElevatedButton.styleFrom(
                  padding: EdgeInsets.symmetric(vertical: 16.h),
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(12.r),
                  ),
                ),
                child: Text(
                  'تطبيق التصفية',
                  style: TextStyle(
                    fontSize: 16.sp,
                    fontWeight: FontWeight.w600,
                  ),
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }
}