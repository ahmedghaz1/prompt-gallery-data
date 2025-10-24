import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_animate/flutter_animate.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:fl_chart/fl_chart.dart';

import '../../../../core/providers/products_provider.dart';
import '../../../../core/providers/categories_provider.dart';
import '../../../../core/constants/app_constants.dart';
import '../widgets/stats_card.dart';
import '../widgets/quick_actions_grid.dart';
import '../widgets/recent_products_list.dart';
import '../widgets/chart_widget.dart';

class DashboardPage extends ConsumerWidget {
  const DashboardPage({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final productsState = ref.watch(productsProvider);
    final categoriesState = ref.watch(categoriesProvider);
    final lowStockProducts = ref.watch(lowStockProductsProvider);
    final totalValue = ref.watch(totalProductsValueProvider);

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
                      Color(0xFF2196F3),
                      Color(0xFF1976D2),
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
                          'مرحباً بك',
                          style: GoogleFonts.cairo(
                            fontSize: 16,
                            color: Colors.white.withOpacity(0.9),
                            fontWeight: FontWeight.w400,
                          ),
                        ),
                        const SizedBox(height: 4),
                        Text(
                          'لوحة التحكم',
                          style: GoogleFonts.cairo(
                            fontSize: 28,
                            color: Colors.white,
                            fontWeight: FontWeight.bold,
                          ),
                        ),
                      ],
                    ),
                  ),
                ),
              ),
            ),
          ),

          // Content
          SliverToBoxAdapter(
            child: Padding(
              padding: const EdgeInsets.all(16),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  // Statistics Cards
                  _buildStatsSection(
                    productsState: productsState,
                    categoriesState: categoriesState,
                    lowStockCount: lowStockProducts.length,
                    totalValue: totalValue,
                  ),

                  const SizedBox(height: 24),

                  // Quick Actions
                  const QuickActionsGrid(),

                  const SizedBox(height: 24),

                  // Charts Section
                  _buildChartsSection(context, ref),

                  const SizedBox(height: 24),

                  // Recent Products
                  const RecentProductsList(),

                  const SizedBox(height: 100), // Bottom padding for FAB
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildStatsSection({
    required ProductsState productsState,
    required CategoriesState categoriesState,
    required int lowStockCount,
    required double totalValue,
  }) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          'نظرة عامة',
          style: GoogleFonts.cairo(
            fontSize: 20,
            fontWeight: FontWeight.bold,
          ),
        ),
        const SizedBox(height: 16),
        GridView.count(
          shrinkWrap: true,
          physics: const NeverScrollableScrollPhysics(),
          crossAxisCount: 2,
          crossAxisSpacing: 12,
          mainAxisSpacing: 12,
          childAspectRatio: 1.5,
          children: [
            StatsCard(
              title: 'إجمالي المنتجات',
              value: productsState.products.length.toString(),
              icon: Icons.inventory_2_rounded,
              color: const Color(0xFF2196F3),
              trend: '+12%',
            ).animate().fadeIn(duration: 600.ms).slideX(begin: -0.2),
            
            StatsCard(
              title: 'التصنيفات',
              value: categoriesState.categories.length.toString(),
              icon: Icons.category_rounded,
              color: const Color(0xFF9C27B0),
              trend: '+5%',
            ).animate().fadeIn(duration: 600.ms, delay: 100.ms).slideX(begin: 0.2),
            
            StatsCard(
              title: 'مخزون منخفض',
              value: lowStockCount.toString(),
              icon: Icons.warning_rounded,
              color: const Color(0xFFFF9800),
              trend: '-8%',
              isWarning: lowStockCount > 0,
            ).animate().fadeIn(duration: 600.ms, delay: 200.ms).slideX(begin: -0.2),
            
            StatsCard(
              title: 'القيمة الإجمالية',
              value: '${totalValue.toStringAsFixed(0)} ${AppConstants.currencySymbol}',
              icon: Icons.monetization_on_rounded,
              color: const Color(0xFF4CAF50),
              trend: '+15%',
            ).animate().fadeIn(duration: 600.ms, delay: 300.ms).slideX(begin: 0.2),
          ],
        ),
      ],
    );
  }

  Widget _buildChartsSection(BuildContext context, WidgetRef ref) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          'التحليلات',
          style: GoogleFonts.cairo(
            fontSize: 20,
            fontWeight: FontWeight.bold,
          ),
        ),
        const SizedBox(height: 16),
        const ChartWidget(),
      ],
    ).animate().fadeIn(duration: 800.ms, delay: 400.ms).slideY(begin: 0.1);
  }
}