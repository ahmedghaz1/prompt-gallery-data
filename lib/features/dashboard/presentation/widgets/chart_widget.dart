import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:fl_chart/fl_chart.dart';
import 'package:flutter_animate/flutter_animate.dart';

import '../../../../core/providers/products_provider.dart';
import '../../../../core/providers/categories_provider.dart';

class ChartWidget extends ConsumerWidget {
  const ChartWidget({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final productsState = ref.watch(productsProvider);
    final categoriesState = ref.watch(categoriesProvider);
    final theme = Theme.of(context);

    if (productsState.products.isEmpty || categoriesState.categories.isEmpty) {
      return Container(
        height: 200,
        decoration: BoxDecoration(
          color: theme.cardColor,
          borderRadius: BorderRadius.circular(16),
        ),
        child: Center(
          child: Text(
            'لا توجد بيانات لعرضها',
            style: GoogleFonts.cairo(
              color: theme.colorScheme.onSurface.withOpacity(0.6),
            ),
          ),
        ),
      );
    }

    // Calculate products per category
    final categoryData = <String, int>{};
    for (final product in productsState.products) {
      final category = categoriesState.categories
          .where((c) => c.id == product.categoryId)
          .firstOrNull;
      if (category != null) {
        categoryData[category.name] = (categoryData[category.name] ?? 0) + 1;
      }
    }

    return Container(
      height: 250,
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
            Text(
              'توزيع المنتجات حسب التصنيف',
              style: GoogleFonts.cairo(
                fontSize: 16,
                fontWeight: FontWeight.w600,
                color: theme.colorScheme.onSurface,
              ),
            ),
            const SizedBox(height: 20),
            Expanded(
              child: Row(
                children: [
                  // Pie Chart
                  Expanded(
                    flex: 2,
                    child: PieChart(
                      PieChartData(
                        sectionsSpace: 2,
                        centerSpaceRadius: 40,
                        sections: _buildPieChartSections(
                          categoryData,
                          categoriesState.categories,
                        ),
                      ),
                    ),
                  ),
                  
                  const SizedBox(width: 20),
                  
                  // Legend
                  Expanded(
                    flex: 1,
                    child: Column(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: _buildLegend(
                        context,
                        categoryData,
                        categoriesState.categories,
                      ),
                    ),
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    )
        .animate()
        .fadeIn(duration: 800.ms)
        .slideY(begin: 0.1, duration: 800.ms);
  }

  List<PieChartSectionData> _buildPieChartSections(
    Map<String, int> categoryData,
    List categories,
  ) {
    final total = categoryData.values.fold(0, (sum, count) => sum + count);
    final colors = [
      const Color(0xFF2196F3),
      const Color(0xFF9C27B0),
      const Color(0xFF4CAF50),
      const Color(0xFFFF9800),
      const Color(0xFFF44336),
      const Color(0xFF607D8B),
    ];

    return categoryData.entries.map((entry) {
      final category = categories
          .where((c) => c.name == entry.key)
          .firstOrNull;
      final colorIndex = categories.indexOf(category) % colors.length;
      final percentage = (entry.value / total * 100);

      return PieChartSectionData(
        color: Color(category?.color ?? colors[colorIndex].value),
        value: entry.value.toDouble(),
        title: '${percentage.toStringAsFixed(1)}%',
        radius: 60,
        titleStyle: GoogleFonts.cairo(
          fontSize: 12,
          fontWeight: FontWeight.bold,
          color: Colors.white,
        ),
      );
    }).toList();
  }

  List<Widget> _buildLegend(
    BuildContext context,
    Map<String, int> categoryData,
    List categories,
  ) {
    final theme = Theme.of(context);
    final colors = [
      const Color(0xFF2196F3),
      const Color(0xFF9C27B0),
      const Color(0xFF4CAF50),
      const Color(0xFFFF9800),
      const Color(0xFFF44336),
      const Color(0xFF607D8B),
    ];

    return categoryData.entries.map((entry) {
      final category = categories
          .where((c) => c.name == entry.key)
          .firstOrNull;
      final colorIndex = categories.indexOf(category) % colors.length;

      return Padding(
        padding: const EdgeInsets.symmetric(vertical: 2),
        child: Row(
          children: [
            Container(
              width: 12,
              height: 12,
              decoration: BoxDecoration(
                color: Color(category?.color ?? colors[colorIndex].value),
                shape: BoxShape.circle,
              ),
            ),
            const SizedBox(width: 8),
            Expanded(
              child: Text(
                '${entry.key} (${entry.value})',
                style: GoogleFonts.cairo(
                  fontSize: 11,
                  color: theme.colorScheme.onSurface.withOpacity(0.8),
                ),
                maxLines: 1,
                overflow: TextOverflow.ellipsis,
              ),
            ),
          ],
        ),
      );
    }).toList();
  }
}