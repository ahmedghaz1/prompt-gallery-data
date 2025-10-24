import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:google_fonts/google_fonts.dart';

import '../../../../core/constants/app_constants.dart';

class SettingsPage extends ConsumerWidget {
  const SettingsPage({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final theme = Theme.of(context);

    return Scaffold(
      body: CustomScrollView(
        slivers: [
          // App Bar
          SliverAppBar(
            floating: true,
            snap: true,
            backgroundColor: Colors.transparent,
            elevation: 0,
            expandedHeight: 120,
            flexibleSpace: FlexibleSpaceBar(
              background: Container(
                decoration: const BoxDecoration(
                  gradient: LinearGradient(
                    begin: Alignment.topLeft,
                    end: Alignment.bottomRight,
                    colors: [
                      Color(0xFF607D8B),
                      Color(0xFF455A64),
                    ],
                  ),
                ),
                child: SafeArea(
                  child: Padding(
                    padding: const EdgeInsets.all(20),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          'الإعدادات',
                          style: GoogleFonts.cairo(
                            fontSize: 28,
                            color: Colors.white,
                            fontWeight: FontWeight.bold,
                          ),
                        ),
                        Text(
                          'إعدادات التطبيق والتفضيلات',
                          style: GoogleFonts.cairo(
                            fontSize: 16,
                            color: Colors.white.withOpacity(0.9),
                            fontWeight: FontWeight.w400,
                          ),
                        ),
                      ],
                    ),
                  ),
                ),
              ),
            ),
          ),

          // Settings Content
          SliverToBoxAdapter(
            child: Padding(
              padding: const EdgeInsets.all(16),
              child: Column(
                children: [
                  // App Info Section
                  _buildSettingsSection(
                    context: context,
                    title: 'معلومات التطبيق',
                    children: [
                      _buildSettingsTile(
                        context: context,
                        title: 'اسم التطبيق',
                        subtitle: AppConstants.appName,
                        icon: Icons.info_rounded,
                        onTap: () {},
                      ),
                      _buildSettingsTile(
                        context: context,
                        title: 'الإصدار',
                        subtitle: AppConstants.appVersion,
                        icon: Icons.update_rounded,
                        onTap: () {},
                      ),
                      _buildSettingsTile(
                        context: context,
                        title: 'الوصف',
                        subtitle: AppConstants.appDescription,
                        icon: Icons.description_rounded,
                        onTap: () {},
                      ),
                    ],
                  ),

                  const SizedBox(height: 24),

                  // Data Management Section
                  _buildSettingsSection(
                    context: context,
                    title: 'إدارة البيانات',
                    children: [
                      _buildSettingsTile(
                        context: context,
                        title: 'تصدير البيانات',
                        subtitle: 'تصدير جميع البيانات إلى ملف',
                        icon: Icons.file_download_rounded,
                        onTap: () {
                          _showComingSoonDialog(context, 'تصدير البيانات');
                        },
                      ),
                      _buildSettingsTile(
                        context: context,
                        title: 'استيراد البيانات',
                        subtitle: 'استيراد البيانات من ملف',
                        icon: Icons.file_upload_rounded,
                        onTap: () {
                          _showComingSoonDialog(context, 'استيراد البيانات');
                        },
                      ),
                      _buildSettingsTile(
                        context: context,
                        title: 'النسخ الاحتياطي',
                        subtitle: 'إنشاء نسخة احتياطية من البيانات',
                        icon: Icons.backup_rounded,
                        onTap: () {
                          _showComingSoonDialog(context, 'النسخ الاحتياطي');
                        },
                      ),
                      _buildSettingsTile(
                        context: context,
                        title: 'مسح جميع البيانات',
                        subtitle: 'حذف جميع البيانات نهائياً',
                        icon: Icons.delete_forever_rounded,
                        iconColor: Colors.red,
                        onTap: () {
                          _showClearDataDialog(context);
                        },
                      ),
                    ],
                  ),

                  const SizedBox(height: 24),

                  // App Settings Section
                  _buildSettingsSection(
                    context: context,
                    title: 'إعدادات التطبيق',
                    children: [
                      _buildSettingsTile(
                        context: context,
                        title: 'المظهر',
                        subtitle: 'تغيير مظهر التطبيق',
                        icon: Icons.palette_rounded,
                        onTap: () {
                          _showComingSoonDialog(context, 'إعدادات المظهر');
                        },
                      ),
                      _buildSettingsTile(
                        context: context,
                        title: 'اللغة',
                        subtitle: 'العربية',
                        icon: Icons.language_rounded,
                        onTap: () {
                          _showComingSoonDialog(context, 'إعدادات اللغة');
                        },
                      ),
                      _buildSettingsTile(
                        context: context,
                        title: 'الإشعارات',
                        subtitle: 'إعدادات الإشعارات والتنبيهات',
                        icon: Icons.notifications_rounded,
                        onTap: () {
                          _showComingSoonDialog(context, 'إعدادات الإشعارات');
                        },
                      ),
                    ],
                  ),

                  const SizedBox(height: 24),

                  // Support Section
                  _buildSettingsSection(
                    context: context,
                    title: 'الدعم والمساعدة',
                    children: [
                      _buildSettingsTile(
                        context: context,
                        title: 'المساعدة',
                        subtitle: 'دليل الاستخدام والأسئلة الشائعة',
                        icon: Icons.help_rounded,
                        onTap: () {
                          _showComingSoonDialog(context, 'المساعدة');
                        },
                      ),
                      _buildSettingsTile(
                        context: context,
                        title: 'اتصل بنا',
                        subtitle: 'تواصل مع فريق الدعم',
                        icon: Icons.contact_support_rounded,
                        onTap: () {
                          _showComingSoonDialog(context, 'اتصل بنا');
                        },
                      ),
                      _buildSettingsTile(
                        context: context,
                        title: 'تقييم التطبيق',
                        subtitle: 'قيم التطبيق في المتجر',
                        icon: Icons.star_rounded,
                        onTap: () {
                          _showComingSoonDialog(context, 'تقييم التطبيق');
                        },
                      ),
                    ],
                  ),

                  const SizedBox(height: 100), // Bottom padding
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildSettingsSection({
    required BuildContext context,
    required String title,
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
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Padding(
            padding: const EdgeInsets.all(20),
            child: Text(
              title,
              style: GoogleFonts.cairo(
                fontSize: 18,
                fontWeight: FontWeight.bold,
                color: theme.colorScheme.onSurface,
              ),
            ),
          ),
          ...children,
        ],
      ),
    );
  }

  Widget _buildSettingsTile({
    required BuildContext context,
    required String title,
    required String subtitle,
    required IconData icon,
    required VoidCallback onTap,
    Color? iconColor,
  }) {
    final theme = Theme.of(context);

    return Material(
      color: Colors.transparent,
      child: InkWell(
        onTap: onTap,
        child: Padding(
          padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 16),
          child: Row(
            children: [
              Container(
                padding: const EdgeInsets.all(8),
                decoration: BoxDecoration(
                  color: (iconColor ?? theme.primaryColor).withOpacity(0.1),
                  borderRadius: BorderRadius.circular(8),
                ),
                child: Icon(
                  icon,
                  color: iconColor ?? theme.primaryColor,
                  size: 20,
                ),
              ),
              const SizedBox(width: 16),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      title,
                      style: GoogleFonts.cairo(
                        fontSize: 16,
                        fontWeight: FontWeight.w600,
                        color: theme.colorScheme.onSurface,
                      ),
                    ),
                    const SizedBox(height: 4),
                    Text(
                      subtitle,
                      style: GoogleFonts.cairo(
                        fontSize: 12,
                        color: theme.colorScheme.onSurface.withOpacity(0.6),
                      ),
                    ),
                  ],
                ),
              ),
              Icon(
                Icons.chevron_right_rounded,
                color: theme.colorScheme.onSurface.withOpacity(0.4),
              ),
            ],
          ),
        ),
      ),
    );
  }

  void _showComingSoonDialog(BuildContext context, String feature) {
    showDialog(
      context: context,
      builder: (context) => AlertDialog(
        title: Text(
          'قريباً',
          style: GoogleFonts.cairo(fontWeight: FontWeight.bold),
        ),
        content: Text(
          'ميزة $feature ستكون متاحة في التحديث القادم.',
          style: GoogleFonts.cairo(),
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.of(context).pop(),
            child: const Text('حسناً'),
          ),
        ],
      ),
    );
  }

  void _showClearDataDialog(BuildContext context) {
    showDialog(
      context: context,
      builder: (context) => AlertDialog(
        title: Text(
          'تحذير',
          style: GoogleFonts.cairo(
            fontWeight: FontWeight.bold,
            color: Colors.red,
          ),
        ),
        content: Text(
          'هل أنت متأكد من حذف جميع البيانات؟ لا يمكن التراجع عن هذا الإجراء.',
          style: GoogleFonts.cairo(),
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.of(context).pop(),
            child: const Text('إلغاء'),
          ),
          ElevatedButton(
            onPressed: () {
              Navigator.of(context).pop();
              // TODO: Implement clear data functionality
              ScaffoldMessenger.of(context).showSnackBar(
                const SnackBar(
                  content: Text('ميزة مسح البيانات قريباً'),
                ),
              );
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