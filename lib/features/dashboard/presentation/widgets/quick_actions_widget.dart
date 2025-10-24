import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:go_router/go_router.dart';

class QuickActionsWidget extends StatelessWidget {
  const QuickActionsWidget({super.key});

  @override
  Widget build(BuildContext context) {
    return Card(
      elevation: 4,
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(12.r),
      ),
      child: Padding(
        padding: EdgeInsets.all(16.w),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              'إجراءات سريعة',
              style: Theme.of(context).textTheme.titleLarge?.copyWith(
                fontWeight: FontWeight.bold,
              ),
            ),

            SizedBox(height: 16.h),

            // Actions Grid
            GridView.count(
              shrinkWrap: true,
              physics: const NeverScrollableScrollPhysics(),
              crossAxisCount: 4,
              crossAxisSpacing: 12.w,
              mainAxisSpacing: 12.h,
              childAspectRatio: 1,
              children: [
                _buildActionItem(
                  context,
                  Icons.add,
                  'إضافة منتج',
                  Colors.blue,
                  () => context.go('/products/add'),
                ),
                _buildActionItem(
                  context,
                  Icons.shopping_cart,
                  'طلب جديد',
                  Colors.green,
                  () => context.go('/orders/add'),
                ),
                _buildActionItem(
                  context,
                  Icons.person_add,
                  'عميل جديد',
                  Colors.orange,
                  () => context.go('/customers/add'),
                ),
                _buildActionItem(
                  context,
                  Icons.category,
                  'فئة جديدة',
                  Colors.purple,
                  () => context.go('/categories/add'),
                ),
                _buildActionItem(
                  context,
                  Icons.inventory,
                  'جرد المخزون',
                  Colors.red,
                  () => context.go('/products'),
                ),
                _buildActionItem(
                  context,
                  Icons.analytics,
                  'التقارير',
                  Colors.teal,
                  () => context.go('/reports'),
                ),
                _buildActionItem(
                  context,
                  Icons.print,
                  'طباعة',
                  Colors.indigo,
                  () => _showPrintOptions(context),
                ),
                _buildActionItem(
                  context,
                  Icons.settings,
                  'الإعدادات',
                  Colors.grey,
                  () => context.go('/settings'),
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildActionItem(
    BuildContext context,
    IconData icon,
    String label,
    Color color,
    VoidCallback onTap,
  ) {
    return InkWell(
      onTap: onTap,
      borderRadius: BorderRadius.circular(8.r),
      child: Container(
        decoration: BoxDecoration(
          color: color.withOpacity(0.1),
          borderRadius: BorderRadius.circular(8.r),
          border: Border.all(
            color: color.withOpacity(0.2),
          ),
        ),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Icon(
              icon,
              color: color,
              size: 24.sp,
            ),
            SizedBox(height: 8.h),
            Text(
              label,
              style: Theme.of(context).textTheme.bodySmall?.copyWith(
                color: color,
                fontWeight: FontWeight.w600,
              ),
              textAlign: TextAlign.center,
              maxLines: 2,
              overflow: TextOverflow.ellipsis,
            ),
          ],
        ),
      ),
    );
  }

  void _showPrintOptions(BuildContext context) {
    showModalBottomSheet(
      context: context,
      builder: (context) => Container(
        padding: EdgeInsets.all(20.w),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            Text(
              'خيارات الطباعة',
              style: Theme.of(context).textTheme.titleLarge?.copyWith(
                fontWeight: FontWeight.bold,
              ),
            ),
            SizedBox(height: 20.h),
            ListTile(
              leading: const Icon(Icons.inventory),
              title: const Text('تقرير المخزون'),
              onTap: () {
                Navigator.pop(context);
                // Implement print inventory report
              },
            ),
            ListTile(
              leading: const Icon(Icons.shopping_cart),
              title: const Text('تقرير المبيعات'),
              onTap: () {
                Navigator.pop(context);
                // Implement print sales report
              },
            ),
            ListTile(
              leading: const Icon(Icons.people),
              title: const Text('تقرير العملاء'),
              onTap: () {
                Navigator.pop(context);
                // Implement print customers report
              },
            ),
          ],
        ),
      ),
    );
  }
}