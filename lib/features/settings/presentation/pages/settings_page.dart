import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

class SettingsPage extends StatelessWidget {
  const SettingsPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('الإعدادات'),
      ),
      body: ListView(
        padding: EdgeInsets.all(16.w),
        children: [
          // General Settings
          _buildSectionHeader(context, 'عام'),
          _buildSettingsTile(
            context,
            icon: Icons.palette,
            title: 'المظهر',
            subtitle: 'تغيير موضوع التطبيق',
            onTap: () => _showThemeDialog(context),
          ),
          _buildSettingsTile(
            context,
            icon: Icons.language,
            title: 'اللغة',
            subtitle: 'العربية',
            onTap: () {},
          ),
          _buildSettingsTile(
            context,
            icon: Icons.currency_exchange,
            title: 'العملة',
            subtitle: 'دينار عراقي (د.ع)',
            onTap: () {},
          ),

          SizedBox(height: 24.h),

          // Data Settings
          _buildSectionHeader(context, 'البيانات'),
          _buildSettingsTile(
            context,
            icon: Icons.backup,
            title: 'النسخ الاحتياطي',
            subtitle: 'إنشاء نسخة احتياطية من البيانات',
            onTap: () => _showBackupDialog(context),
          ),
          _buildSettingsTile(
            context,
            icon: Icons.restore,
            title: 'استعادة البيانات',
            subtitle: 'استعادة من نسخة احتياطية',
            onTap: () => _showRestoreDialog(context),
          ),
          _buildSettingsTile(
            context,
            icon: Icons.file_download,
            title: 'تصدير البيانات',
            subtitle: 'تصدير إلى Excel أو PDF',
            onTap: () => _showExportDialog(context),
          ),

          SizedBox(height: 24.h),

          // App Settings
          _buildSectionHeader(context, 'التطبيق'),
          _buildSettingsTile(
            context,
            icon: Icons.info,
            title: 'حول التطبيق',
            subtitle: 'إصدار 1.0.0',
            onTap: () => _showAboutDialog(context),
          ),
          _buildSettingsTile(
            context,
            icon: Icons.help,
            title: 'المساعدة والدعم',
            subtitle: 'دليل الاستخدام والمساعدة',
            onTap: () {},
          ),
          _buildSettingsTile(
            context,
            icon: Icons.privacy_tip,
            title: 'سياسة الخصوصية',
            subtitle: 'قراءة سياسة الخصوصية',
            onTap: () {},
          ),

          SizedBox(height: 24.h),

          // Danger Zone
          _buildSectionHeader(context, 'منطقة الخطر'),
          _buildSettingsTile(
            context,
            icon: Icons.delete_forever,
            title: 'حذف جميع البيانات',
            subtitle: 'هذا الإجراء لا يمكن التراجع عنه',
            onTap: () => _showDeleteAllDataDialog(context),
            textColor: Colors.red,
          ),
        ],
      ),
    );
  }

  Widget _buildSectionHeader(BuildContext context, String title) {
    return Padding(
      padding: EdgeInsets.only(bottom: 8.h, top: 16.h),
      child: Text(
        title,
        style: Theme.of(context).textTheme.titleMedium?.copyWith(
          color: Theme.of(context).primaryColor,
          fontWeight: FontWeight.bold,
        ),
      ),
    );
  }

  Widget _buildSettingsTile(
    BuildContext context, {
    required IconData icon,
    required String title,
    required String subtitle,
    required VoidCallback onTap,
    Color? textColor,
  }) {
    return Card(
      elevation: 2,
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(8.r),
      ),
      child: ListTile(
        leading: Icon(icon, color: textColor ?? Theme.of(context).primaryColor),
        title: Text(
          title,
          style: TextStyle(
            color: textColor ?? Theme.of(context).textTheme.titleMedium?.color,
            fontWeight: FontWeight.w600,
          ),
        ),
        subtitle: Text(subtitle),
        trailing: const Icon(Icons.arrow_forward_ios, size: 16),
        onTap: onTap,
      ),
    );
  }

  void _showThemeDialog(BuildContext context) {
    showDialog(
      context: context,
      builder: (context) => AlertDialog(
        title: const Text('اختيار المظهر'),
        content: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            ListTile(
              leading: const Icon(Icons.light_mode),
              title: const Text('فاتح'),
              onTap: () => Navigator.pop(context),
            ),
            ListTile(
              leading: const Icon(Icons.dark_mode),
              title: const Text('داكن'),
              onTap: () => Navigator.pop(context),
            ),
            ListTile(
              leading: const Icon(Icons.auto_mode),
              title: const Text('تلقائي'),
              onTap: () => Navigator.pop(context),
            ),
          ],
        ),
      ),
    );
  }

  void _showBackupDialog(BuildContext context) {
    showDialog(
      context: context,
      builder: (context) => AlertDialog(
        title: const Text('النسخ الاحتياطي'),
        content: const Text('هل تريد إنشاء نسخة احتياطية من جميع البيانات؟'),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(context),
            child: const Text('إلغاء'),
          ),
          ElevatedButton(
            onPressed: () {
              Navigator.pop(context);
              // Implement backup logic
              ScaffoldMessenger.of(context).showSnackBar(
                const SnackBar(content: Text('تم إنشاء النسخة الاحتياطية بنجاح')),
              );
            },
            child: const Text('إنشاء'),
          ),
        ],
      ),
    );
  }

  void _showRestoreDialog(BuildContext context) {
    showDialog(
      context: context,
      builder: (context) => AlertDialog(
        title: const Text('استعادة البيانات'),
        content: const Text('هل تريد استعادة البيانات من النسخة الاحتياطية؟'),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(context),
            child: const Text('إلغاء'),
          ),
          ElevatedButton(
            onPressed: () {
              Navigator.pop(context);
              // Implement restore logic
              ScaffoldMessenger.of(context).showSnackBar(
                const SnackBar(content: Text('تم استعادة البيانات بنجاح')),
              );
            },
            child: const Text('استعادة'),
          ),
        ],
      ),
    );
  }

  void _showExportDialog(BuildContext context) {
    showModalBottomSheet(
      context: context,
      builder: (context) => Container(
        padding: EdgeInsets.all(20.w),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            Text(
              'تصدير البيانات',
              style: Theme.of(context).textTheme.titleLarge?.copyWith(
                fontWeight: FontWeight.bold,
              ),
            ),
            SizedBox(height: 20.h),
            ListTile(
              leading: const Icon(Icons.table_chart),
              title: const Text('تصدير إلى Excel'),
              onTap: () {
                Navigator.pop(context);
                // Implement Excel export
              },
            ),
            ListTile(
              leading: const Icon(Icons.picture_as_pdf),
              title: const Text('تصدير إلى PDF'),
              onTap: () {
                Navigator.pop(context);
                // Implement PDF export
              },
            ),
          ],
        ),
      ),
    );
  }

  void _showAboutDialog(BuildContext context) {
    showAboutDialog(
      context: context,
      applicationName: 'إدارة المنتجات الذكية',
      applicationVersion: '1.0.0',
      applicationIcon: Icon(
        Icons.inventory_2,
        size: 48.sp,
        color: Theme.of(context).primaryColor,
      ),
      children: [
        const Text('تطبيق إدارة المنتجات المتقدم والمتكامل'),
        const Text('تم تطويره باستخدام Flutter و Dart'),
      ],
    );
  }

  void _showDeleteAllDataDialog(BuildContext context) {
    showDialog(
      context: context,
      builder: (context) => AlertDialog(
        title: const Text('حذف جميع البيانات'),
        content: const Text(
          'هل أنت متأكد من حذف جميع البيانات؟\nهذا الإجراء لا يمكن التراجع عنه!',
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(context),
            child: const Text('إلغاء'),
          ),
          ElevatedButton(
            onPressed: () {
              Navigator.pop(context);
              // Implement delete all data logic
              ScaffoldMessenger.of(context).showSnackBar(
                const SnackBar(content: Text('تم حذف جميع البيانات')),
              );
            },
            style: ElevatedButton.styleFrom(backgroundColor: Colors.red),
            child: const Text('حذف'),
          ),
        ],
      ),
    );
  }
}