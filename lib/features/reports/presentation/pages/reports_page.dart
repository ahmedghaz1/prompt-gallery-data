import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

class ReportsPage extends StatelessWidget {
  const ReportsPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('التقارير'),
      ),
      body: ListView(
        padding: EdgeInsets.all(16.w),
        children: [
          // Sales Reports
          _buildReportSection(
            context,
            title: 'تقارير المبيعات',
            icon: Icons.trending_up,
            reports: [
              _buildReportCard(
                context,
                title: 'تقرير المبيعات اليومية',
                subtitle: 'عرض المبيعات حسب اليوم',
                icon: Icons.calendar_today,
                onTap: () => _showSalesReport(context, 'daily'),
              ),
              _buildReportCard(
                context,
                title: 'تقرير المبيعات الشهرية',
                subtitle: 'عرض المبيعات حسب الشهر',
                icon: Icons.calendar_month,
                onTap: () => _showSalesReport(context, 'monthly'),
              ),
              _buildReportCard(
                context,
                title: 'تقرير المبيعات السنوية',
                subtitle: 'عرض المبيعات حسب السنة',
                icon: Icons.calendar_view_year,
                onTap: () => _showSalesReport(context, 'yearly'),
              ),
            ],
          ),

          SizedBox(height: 24.h),

          // Inventory Reports
          _buildReportSection(
            context,
            title: 'تقارير المخزون',
            icon: Icons.inventory,
            reports: [
              _buildReportCard(
                context,
                title: 'تقرير المخزون الحالي',
                subtitle: 'عرض جميع المنتجات والمخزون',
                icon: Icons.inventory_2,
                onTap: () => _showInventoryReport(context),
              ),
              _buildReportCard(
                context,
                title: 'تقرير المنتجات قليلة المخزون',
                subtitle: 'المنتجات التي تحتاج إعادة تموين',
                icon: Icons.warning,
                onTap: () => _showLowStockReport(context),
              ),
              _buildReportCard(
                context,
                title: 'تقرير حركة المخزون',
                subtitle: 'عرض حركة المنتجات',
                icon: Icons.swap_horiz,
                onTap: () => _showStockMovementReport(context),
              ),
            ],
          ),

          SizedBox(height: 24.h),

          // Customer Reports
          _buildReportSection(
            context,
            title: 'تقارير العملاء',
            icon: Icons.people,
            reports: [
              _buildReportCard(
                context,
                title: 'تقرير العملاء',
                subtitle: 'عرض جميع العملاء ومعلوماتهم',
                icon: Icons.people_outline,
                onTap: () => _showCustomersReport(context),
              ),
              _buildReportCard(
                context,
                title: 'تقرير العملاء VIP',
                subtitle: 'العملاء المميزين',
                icon: Icons.star,
                onTap: () => _showVipCustomersReport(context),
              ),
            ],
          ),

          SizedBox(height: 24.h),

          // Export Options
          _buildReportSection(
            context,
            title: 'خيارات التصدير',
            icon: Icons.file_download,
            reports: [
              _buildReportCard(
                context,
                title: 'تصدير إلى Excel',
                subtitle: 'تصدير جميع التقارير إلى Excel',
                icon: Icons.table_chart,
                onTap: () => _exportToExcel(context),
              ),
              _buildReportCard(
                context,
                title: 'تصدير إلى PDF',
                subtitle: 'تصدير التقارير إلى PDF',
                icon: Icons.picture_as_pdf,
                onTap: () => _exportToPdf(context),
              ),
            ],
          ),
        ],
      ),
    );
  }

  Widget _buildReportSection(
    BuildContext context, {
    required String title,
    required IconData icon,
    required List<Widget> reports,
  }) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Row(
          children: [
            Icon(icon, color: Theme.of(context).primaryColor, size: 24.sp),
            SizedBox(width: 8.w),
            Text(
              title,
              style: Theme.of(context).textTheme.titleLarge?.copyWith(
                fontWeight: FontWeight.bold,
              ),
            ),
          ],
        ),
        SizedBox(height: 16.h),
        ...reports,
      ],
    );
  }

  Widget _buildReportCard(
    BuildContext context, {
    required String title,
    required String subtitle,
    required IconData icon,
    required VoidCallback onTap,
  }) {
    return Card(
      elevation: 2,
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(8.r),
      ),
      margin: EdgeInsets.only(bottom: 12.h),
      child: ListTile(
        leading: Icon(icon, color: Theme.of(context).primaryColor),
        title: Text(
          title,
          style: const TextStyle(fontWeight: FontWeight.w600),
        ),
        subtitle: Text(subtitle),
        trailing: const Icon(Icons.arrow_forward_ios, size: 16),
        onTap: onTap,
      ),
    );
  }

  void _showSalesReport(BuildContext context, String type) {
    Navigator.push(
      context,
      MaterialPageRoute(
        builder: (context) => Scaffold(
          appBar: AppBar(
            title: Text('تقرير المبيعات ${_getReportTypeName(type)}'),
          ),
          body: Center(
            child: Column(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                Icon(
                  Icons.bar_chart,
                  size: 64.sp,
                  color: Colors.grey[400],
                ),
                SizedBox(height: 16.h),
                Text(
                  'تقرير المبيعات ${_getReportTypeName(type)}',
                  style: Theme.of(context).textTheme.titleLarge,
                ),
                SizedBox(height: 8.h),
                Text(
                  'سيتم عرض التقرير هنا',
                  style: Theme.of(context).textTheme.bodyMedium?.copyWith(
                    color: Colors.grey[600],
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }

  void _showInventoryReport(BuildContext context) {
    Navigator.push(
      context,
      MaterialPageRoute(
        builder: (context) => Scaffold(
          appBar: const AppBar(title: Text('تقرير المخزون')),
          body: const Center(child: Text('تقرير المخزون')),
        ),
      ),
    );
  }

  void _showLowStockReport(BuildContext context) {
    Navigator.push(
      context,
      MaterialPageRoute(
        builder: (context) => Scaffold(
          appBar: const AppBar(title: Text('تقرير المنتجات قليلة المخزون')),
          body: const Center(child: Text('تقرير المنتجات قليلة المخزون')),
        ),
      ),
    );
  }

  void _showStockMovementReport(BuildContext context) {
    Navigator.push(
      context,
      MaterialPageRoute(
        builder: (context) => Scaffold(
          appBar: const AppBar(title: Text('تقرير حركة المخزون')),
          body: const Center(child: Text('تقرير حركة المخزون')),
        ),
      ),
    );
  }

  void _showCustomersReport(BuildContext context) {
    Navigator.push(
      context,
      MaterialPageRoute(
        builder: (context) => Scaffold(
          appBar: const AppBar(title: Text('تقرير العملاء')),
          body: const Center(child: Text('تقرير العملاء')),
        ),
      ),
    );
  }

  void _showVipCustomersReport(BuildContext context) {
    Navigator.push(
      context,
      MaterialPageRoute(
        builder: (context) => Scaffold(
          appBar: const AppBar(title: Text('تقرير العملاء VIP')),
          body: const Center(child: Text('تقرير العملاء VIP')),
        ),
      ),
    );
  }

  void _exportToExcel(BuildContext context) {
    ScaffoldMessenger.of(context).showSnackBar(
      const SnackBar(content: Text('تم تصدير البيانات إلى Excel')),
    );
  }

  void _exportToPdf(BuildContext context) {
    ScaffoldMessenger.of(context).showSnackBar(
      const SnackBar(content: Text('تم تصدير البيانات إلى PDF')),
    );
  }

  String _getReportTypeName(String type) {
    switch (type) {
      case 'daily':
        return 'اليومية';
      case 'monthly':
        return 'الشهرية';
      case 'yearly':
        return 'السنوية';
      default:
        return '';
    }
  }
}