import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:flutter_animate/flutter_animate.dart';

import '../../../products/presentation/pages/add_edit_product_page.dart';
import '../../../categories/presentation/pages/add_edit_category_page.dart';

class QuickActionsGrid extends StatelessWidget {
  const QuickActionsGrid({super.key});

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          'الإجراءات السريعة',
          style: GoogleFonts.cairo(
            fontSize: 20,
            fontWeight: FontWeight.bold,
          ),
        ),
        const SizedBox(height: 16),
        GridView.count(
          shrinkWrap: true,
          physics: const NeverScrollableScrollPhysics(),
          crossAxisCount: 3,
          crossAxisSpacing: 12,
          mainAxisSpacing: 12,
          childAspectRatio: 1.0,
          children: [
            _buildActionCard(
              context: context,
              title: 'إضافة منتج',
              icon: Icons.add_box_rounded,
              color: const Color(0xFF2196F3),
              onTap: () {
                Navigator.of(context).push(
                  MaterialPageRoute(
                    builder: (context) => const AddEditProductPage(),
                  ),
                );
              },
            ).animate().fadeIn(duration: 600.ms).scale(begin: const Offset(0.8, 0.8)),
            
            _buildActionCard(
              context: context,
              title: 'إضافة تصنيف',
              icon: Icons.category_rounded,
              color: const Color(0xFF9C27B0),
              onTap: () {
                Navigator.of(context).push(
                  MaterialPageRoute(
                    builder: (context) => const AddEditCategoryPage(),
                  ),
                );
              },
            ).animate().fadeIn(duration: 600.ms, delay: 100.ms).scale(begin: const Offset(0.8, 0.8)),
            
            _buildActionCard(
              context: context,
              title: 'مسح الباركود',
              icon: Icons.qr_code_scanner_rounded,
              color: const Color(0xFF4CAF50),
              onTap: () {
                // TODO: Implement barcode scanner
                ScaffoldMessenger.of(context).showSnackBar(
                  const SnackBar(
                    content: Text('ميزة مسح الباركود قريباً'),
                  ),
                );
              },
            ).animate().fadeIn(duration: 600.ms, delay: 200.ms).scale(begin: const Offset(0.8, 0.8)),
            
            _buildActionCard(
              context: context,
              title: 'تصدير البيانات',
              icon: Icons.file_download_rounded,
              color: const Color(0xFFFF9800),
              onTap: () {
                // TODO: Implement data export
                ScaffoldMessenger.of(context).showSnackBar(
                  const SnackBar(
                    content: Text('ميزة تصدير البيانات قريباً'),
                  ),
                );
              },
            ).animate().fadeIn(duration: 600.ms, delay: 300.ms).scale(begin: const Offset(0.8, 0.8)),
            
            _buildActionCard(
              context: context,
              title: 'التقارير',
              icon: Icons.assessment_rounded,
              color: const Color(0xFFF44336),
              onTap: () {
                // TODO: Navigate to reports page
                ScaffoldMessenger.of(context).showSnackBar(
                  const SnackBar(
                    content: Text('صفحة التقارير قريباً'),
                  ),
                );
              },
            ).animate().fadeIn(duration: 600.ms, delay: 400.ms).scale(begin: const Offset(0.8, 0.8)),
            
            _buildActionCard(
              context: context,
              title: 'النسخ الاحتياطي',
              icon: Icons.backup_rounded,
              color: const Color(0xFF607D8B),
              onTap: () {
                // TODO: Implement backup
                ScaffoldMessenger.of(context).showSnackBar(
                  const SnackBar(
                    content: Text('ميزة النسخ الاحتياطي قريباً'),
                  ),
                );
              },
            ).animate().fadeIn(duration: 600.ms, delay: 500.ms).scale(begin: const Offset(0.8, 0.8)),
          ],
        ),
      ],
    );
  }

  Widget _buildActionCard({
    required BuildContext context,
    required String title,
    required IconData icon,
    required Color color,
    required VoidCallback onTap,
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
      child: Material(
        color: Colors.transparent,
        child: InkWell(
          borderRadius: BorderRadius.circular(16),
          onTap: onTap,
          child: Padding(
            padding: const EdgeInsets.all(16),
            child: Column(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                Container(
                  padding: const EdgeInsets.all(12),
                  decoration: BoxDecoration(
                    color: color.withOpacity(0.1),
                    borderRadius: BorderRadius.circular(12),
                  ),
                  child: Icon(
                    icon,
                    color: color,
                    size: 24,
                  ),
                ),
                const SizedBox(height: 8),
                Text(
                  title,
                  style: GoogleFonts.cairo(
                    fontSize: 12,
                    fontWeight: FontWeight.w600,
                    color: theme.colorScheme.onSurface,
                  ),
                  textAlign: TextAlign.center,
                  maxLines: 2,
                  overflow: TextOverflow.ellipsis,
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}